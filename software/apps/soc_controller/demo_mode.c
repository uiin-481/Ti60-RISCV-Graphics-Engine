#include "bsp.h"
#include "uart.h"
#include "clint.h"
#include "vexriscv.h"
#include "bitblt_demo.h"
#include "platform.h"
#include "frame.h"
#include "video_link.h"
#include "controller.h"

#define ASSETS0 0x800000u
#define ASSETS1 0x801000u
#define TEXTURES CONTROLLER_DEMO_TEXTURES
#define PICTURE0 0xb00000u
#define PICTURE1 0xc00000u
#define HUD0 0xe00000u
#define HUD1 0xe80000u
#define TABLES 0x1000000u
#define TABLE_BYTES 0x24000u
#define HEADER_OFFSET 0x11000u
#define REF_OFFSET 0x12000u
#define SOURCE_LIMIT (TABLES+DEMO_PHASES*TABLE_BYTES)
#define LOG_ADDRESS 0xa00000u
_Static_assert((DEMO_MAX_COUNT+1u)*16u<=HEADER_OFFSET,"instances");
_Static_assert(HEADER_OFFSET+DEMO_TILE_COUNT*8u<=REF_OFFSET,"headers");
_Static_assert(REF_OFFSET+DEMO_REF_CAPACITY*4u<=TABLE_BYTES,"references");
_Static_assert((DEMO_TILE_COUNT+2u*(DEMO_MAX_COUNT+1u))*4u<=PLATFORM_CPU_WORKSPACE_BYTES-128u,"scratch and mailbox");
_Static_assert(SOURCE_LIMIT<=0x10000000u,"DDR aperture");
static engine_t e={IO_APB_SLAVE_0_INPUT};
static display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
static platform_t p={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
static frame_t f={IO_APB_SLAVE_0_INPUT+FRAME_APB_OFFSET};
static volatile uint32_t *const status=(volatile uint32_t *)LOG_ADDRESS;
/* Endpoint board checks only: sequence, count, flags, sample goal; ack/done at 4/5.
 * This mailbox does not change the serial protocol or runtime rendering path. */
static volatile uint32_t *const bench=(volatile uint32_t *)(uintptr_t)(PLATFORM_CPU_STACK_ADDRESS-128u);
static frame_slot_t slots[2];
static unsigned slot_phase[2],hud_epoch[2],epoch=1;
static uint32_t refs[DEMO_PHASES],hz,display_hz;
static demo_config_t config,requested,built;
static uint32_t config_revision;
static demo_metrics_t metrics,hud_metrics;
static unsigned have_tables,pending,submitted,retired,change,bench_sequence,bench_goal,bench_done;
static unsigned assets_ready;
static unsigned samples,warmup,repeat_start,render_max,cpu_samples;
static uint64_t render_sum,cpu_sum,first_present,last_present;
static uint32_t last_telemetry,last_hud;

static uint32_t now(void) {return clint_getTimeLow(SYSTEM_CLINT_CTRL);}
static void publish(void) {__asm__ volatile("fence iorw,iorw" ::: "memory");data_cache_invalidate_all();__asm__ volatile("fence iorw,iorw" ::: "memory");}
static uint32_t reg(uintptr_t base,unsigned offset) {return *(volatile uint32_t *)(base+offset);}
static uint32_t us(uint64_t ticks,uint32_t clock) {return (uint32_t)(ticks*1000000u/clock);}
static void fail(unsigned code) {status[15]=code;bsp_printf("BITBLT_ERROR %x\r\n",code);for(;;) __asm__ volatile("nop");}
static void engine_wait(uint32_t token) {
    for(;;) {uint32_t result;int done=engine_poll(e,token,&result);if(done<0 || (done&&result)) fail(21);if(done) return;}
}
static void reset_metrics(void) {
    samples=cpu_samples=0;render_sum=cpu_sum=0;render_max=0;first_present=last_present=0;
    warmup=bench_goal?12:0;repeat_start=reg(d.base,DISPLAY_REG_REPEAT_FRAMES);
    metrics.fps10=metrics.render_us=metrics.render_max_us=metrics.submit_us=metrics.repeats=0;
}
static void read_input(void) {
    controller_poll();
    if(config_revision!=controller.demo_revision) {
        config_revision=controller.demo_revision;requested=controller.demo;
        change=1;bench_goal=bench_done=0;
    }
}
static void build_tables(void) {
    uint32_t start=now();
    engine_asset_t *assets=(engine_asset_t *)(uintptr_t)ASSETS0;
    for(unsigned phase=0;phase<DEMO_PHASES;phase++) {
        uint32_t base=TABLES+phase*TABLE_BYTES;
        engine_instance_t *v=(engine_instance_t *)(uintptr_t)base;
        demo_instances(&config,phase,v);
        if(engine_build_tiles(assets,DEMO_ASSETS,v,config.count+1,DEMO_WIDTH,DEMO_HEIGHT,
            (engine_tile_t *)(uintptr_t)(base+HEADER_OFFSET),DEMO_TILE_COUNT,
            (uint32_t *)(uintptr_t)(base+REF_OFFSET),DEMO_REF_CAPACITY,
            (uint32_t *)(uintptr_t)PLATFORM_LAYOUT_SCRATCH_ADDRESS,(PLATFORM_CPU_WORKSPACE_BYTES-128)/4,
            &refs[phase],0,0,0)) fail(22);
        read_input();
    }
    publish();built=config;have_tables=1;metrics.prepare_us=us((uint32_t)(now()-start),hz);
}
static void hud_begin_epoch(void) {
    /* Both alternating source panels must represent one statistics snapshot.
     * Sampling live metrics separately produces 30 Hz digit flicker. */
    hud_metrics=metrics;epoch++;last_hud=now();
}
static void hud_update(unsigned slot) {
    if(hud_epoch[slot]==epoch) return;
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)(slot?ASSETS1:ASSETS0);
    demo_hud((uint16_t *)(uintptr_t)(slot?HUD1:HUD0),&config,&hud_metrics,0);
    a[DEMO_HUD_ASSET].version++;
    publish();hud_epoch[slot]=epoch;
}
static void record(uint64_t present,uint32_t ticks,uint32_t clock,unsigned address,unsigned phase) {
    controller_presented(CONTROLLER_DEMO);
    retired++;status[2]=retired;status[13]=address;status[14]=phase;
    metrics.errors=reg(d.base,DISPLAY_REG_UNDERFLOW_FRAMES)+reg(d.base,DISPLAY_REG_READ_ERRORS);
    if(metrics.errors) fail(23);
    /* Frames draining before a configuration boundary belong to the old
     * measurement. Never let them complete a newly requested benchmark. */
    if(change) return;
    if(warmup) {
        warmup--;repeat_start=reg(d.base,DISPLAY_REG_REPEAT_FRAMES);cpu_sum=cpu_samples=0;
        return;
    }
    if(bench_done) return;
    uint32_t draw_us=us(ticks,clock);
    bench[18]=ticks;bench[19]=clock;
    render_sum+=draw_us;samples++;if(draw_us>render_max) render_max=draw_us;
    if(!first_present) first_present=present;
    last_present=present;
    metrics.render_us=(uint32_t)(render_sum/samples);metrics.render_max_us=render_max;
    metrics.submit_us=cpu_samples?(uint32_t)(cpu_sum/cpu_samples):0;
    if(samples>1 && last_present>first_present)
        metrics.fps10=(uint32_t)((uint64_t)(samples-1)*display_hz*10u/(last_present-first_present));
    metrics.repeats=reg(d.base,DISPLAY_REG_REPEAT_FRAMES)-repeat_start;
    if(bench_goal && samples>=bench_goal) bench_done=1;
    /* Rolling live window; bounded board measurements keep all their samples. */
    if(!bench_goal && samples>=120) {samples=cpu_samples=0;render_sum=cpu_sum=0;render_max=0;first_present=0;}
}
static void telemetry(void) {
    if(now()-last_telemetry<hz/2u) return;
    last_telemetry=now();
    status[0]=0x424c5431u;status[1]=submitted;status[3]=config.count;status[4]=demo_config_flags(&config);
    status[5]=config.paused?0:metrics.fps10;status[6]=metrics.render_us;status[7]=metrics.render_max_us;
    status[8]=metrics.submit_us;status[9]=metrics.prepare_us;status[10]=metrics.repeats;status[11]=metrics.errors;
    status[12]=controller.demo_serial.accepted;status[16]=controller.demo_serial.rejected;status[17]=SOURCE_LIMIT-TABLES;
    status[18]=change;status[19]=pending;
    /* Vendor BSP supports %d, not %u. At two packets/second the complete
     * status line fits the 128-byte TX FIFO without waiting for UART drain. */
    bsp_printf("BLT %d %d %d %d %d %d %d %d %d %d\r\n",(int)config.count,(int)demo_config_flags(&config),
        (int)(config.paused?0:metrics.fps10),(int)metrics.render_us,(int)metrics.render_max_us,(int)metrics.submit_us,
        (int)metrics.prepare_us,(int)metrics.repeats,(int)metrics.errors,(int)controller.demo_serial.accepted);
}
static void rectangle(unsigned op,const engine_surface_t *target,int x,int y,const engine_surface_t *source,
                      unsigned w,unsigned h,unsigned color,unsigned alpha,unsigned key,uint32_t *token) {
    while(!engine_queue_space(e)) read_input();
    if(engine_rect_submit(e,op,target,x,y,source,0,0,w,h,(uint16_t)color,DEMO_KEY,(uint8_t)alpha,key,token)) fail(24);
}
static void basic_frame(unsigned phase) {
    engine_surface_t target;
    int result=display_acquire_back(d,e,&target);
    if(result==-1) return;
    if(result) fail(25);
    uint32_t start=now();hud_update(0);uint32_t draw_start=now(),token;
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)ASSETS0;
    engine_surface_t sources[5]={{0,0,0,0},{PICTURE0,DEMO_PICTURE_WIDTH,DEMO_PICTURE_HEIGHT,DEMO_PICTURE_WIDTH*2},
        {PICTURE1,DEMO_PICTURE_WIDTH,DEMO_PICTURE_HEIGHT,DEMO_PICTURE_WIDTH*2},
        {a[DEMO_BASIC_ASSET].address,128,128,256},{HUD0,DEMO_WIDTH,DEMO_HUD_HEIGHT,DEMO_WIDTH*2}};
    demo_rect_t commands[DEMO_BASIC_COMMANDS];unsigned count=demo_basic_commands(phase,commands);
    for(unsigned i=0;i<count;i++) {
        const demo_rect_t *c=&commands[i];
        rectangle(c->op,&target,c->x,c->y,c->source?&sources[c->source]:0,
                  c->width,c->height,c->color,c->alpha,c->key,&token);
    }
    cpu_sum+=us((uint32_t)(now()-start),hz);cpu_samples++;
    engine_wait(token);uint32_t draw_ticks=now()-draw_start;
    if(display_publish(d,e,token,(++submitted)&0x7fffffffu)) fail(26);
    display_presentation_t presentation;
    for(;;) {int done=display_poll(d,token,&presentation);if(done<0) fail(27);if(done) break;read_input();}
    record(presentation.presented_time,draw_ticks,hz,target.address,phase);
}
void demo_prepare(void) {
    if(assets_ready) return;
    hz=reg(p.base,PLATFORM_REG_CLOCK_HZ);display_hz=reg(d.base,DISPLAY_REG_CLOCK_HZ);
    if(!hz||!display_hz) fail(2);
    config=requested=controller.demo;config_revision=controller.demo_revision;
    demo_assets((engine_asset_t *)(uintptr_t)ASSETS0,(void *)TEXTURES,TEXTURES,HUD0);
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)ASSETS0,*b=(engine_asset_t *)(uintptr_t)ASSETS1;
    for(unsigned i=0;i<DEMO_ASSETS;i++) b[i]=a[i];
    b[DEMO_HUD_ASSET].address=HUD1;
    demo_picture((uint16_t *)PICTURE0,0);demo_picture((uint16_t *)PICTURE1,1);
    publish();
    if(config.mode) build_tables();
    assets_ready=1;
}
void demo_run(void) {
    for(unsigned i=0;i<32;i++) {status[i]=0;bench[i]=0;}
    slots[0].in_flight=slots[1].in_flight=0;
    pending=submitted=retired=change=bench_sequence=bench_goal=bench_done=0;
    samples=warmup=render_max=cpu_samples=0;render_sum=cpu_sum=first_present=last_present=0;
    epoch=1;hud_epoch[0]=hud_epoch[1]=0;last_telemetry=last_hud=0;
    metrics=(demo_metrics_t){0};hud_metrics=(demo_metrics_t){0};
    status[0]=0x424c5431u;
    if(platform_init(p)) fail(1);
    /* Render ticks and CLINT use the core clock. frame_clock() is a running
     * cycle counter, while frame_result.clock_hz is the pixel clock. */
    hz=reg(p.base,PLATFORM_REG_CLOCK_HZ);display_hz=reg(d.base,DISPLAY_REG_CLOCK_HZ);
    if(!hz||!display_hz) fail(2);
    config=requested=controller.demo;config_revision=controller.demo_revision;
    hud_update(0);hud_update(1);publish();
    if(display_set_height(d,DEMO_HEIGHT)) fail(4);
    if(engine_set_source_window(e,ASSETS0,SOURCE_LIMIT)||engine_cache_configure(e,1,1,1)||
       engine_cache_policy(e,0,0,64)||platform_schedule(p,3,4,2,256)||frame_init(f)) fail(6);
    change=1;unsigned pause_draw=0;
    for(;;) {
        if(pending) {
            unsigned slot=retired&1u;frame_result_t result;
            int done=frame_reclaim(f,&slots[slot],&result);
            if(done<0 || (done&&result.error)) fail(7);
            if(done) {pending--;record(result.presented_time,result.render_ticks,hz,result.address,slot_phase[slot]);}
        }
        read_input();
        if(controller.requested_mode!=CONTROLLER_DEMO) {if(pending) continue;return;}
        if(bench[0]!=bench_sequence) {
            bench_sequence=bench[0];
            if(demo_config_decode(&requested,bench[1],bench[2])) fail(8);
            bench_goal=bench[3];bench_done=0;bench[5]=0;change=1;
        }
        if(change && !pending) {
            config=requested;change=0;
            if(config.mode && (!have_tables || config.count!=built.count || config.size!=built.size || config.concentrated!=built.concentrated)) build_tables();
            reset_metrics();bench_done=0;hud_begin_epoch();pause_draw=config.paused;bench[4]=bench_sequence;
            video_link_configure(d.base,VIDEO_LINK_DEMO,config.count,demo_config_flags(&config),controller_next_epoch());
        }
        if(bench_done && !pending && bench[5]!=bench_sequence) {
            bench[6]=metrics.fps10;bench[7]=metrics.render_us;bench[8]=metrics.render_max_us;
            bench[9]=metrics.submit_us;bench[10]=metrics.repeats;bench[11]=metrics.errors;
            bench[12]=metrics.prepare_us;bench[13]=status[13];bench[14]=samples;bench[15]=status[14];
            bench[16]=hz;bench[17]=display_hz;
            bench[5]=bench_sequence;
        }
        unsigned phase=video_link_read(d.base,VIDEO_LINK_REG_PHASE)&(DEMO_PHASES-1u);
        if(now()-last_hud>=hz/2u) hud_begin_epoch();
        telemetry();
        if(change || bench_done || (config.paused&&!pause_draw)) continue;
        if(config.mode) {
            if(pending==2) continue;
            unsigned slot=submitted&1u;uint32_t start=now();hud_update(slot);
            uint32_t base=TABLES+phase*TABLE_BYTES;
            engine_scene_t scene={{0,DEMO_WIDTH,DEMO_HEIGHT,DEMO_WIDTH*2},slot?ASSETS1:ASSETS0,DEMO_ASSETS,
                base,config.count+1,base+HEADER_OFFSET,base+REF_OFFSET,refs[phase],DEMO_BACKGROUND,1,0};
            int ok=frame_submit(f,&scene,(submitted+1)&0x7fffffffu,&slots[slot]);
            if(ok==-1) continue;
            if(ok) fail(9);
            slot_phase[slot]=phase;submitted++;pending++;pause_draw=0;
            cpu_sum+=us((uint32_t)(now()-start),hz);cpu_samples++;
        } else {basic_frame(phase);pause_draw=0;}
    }
}
