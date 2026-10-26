#include "bsp.h"
#include "uart.h"
#include "clint.h"
#include "vexriscv.h"
#include "bitblt_demo.h"
#include "platform.h"
#include "frame.h"
#include "video_link.h"
#include "controller.h"
#include "rect_list.h"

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
#define SOURCE_LIMIT DEMO_STRESS_LIMIT
#define LOG_ADDRESS 0xa00000u
/* 基础场景的硬件命令表：两槽各 1 MiB（16384 条 × 64 字节），位于压力场景数据之后、
 * Starport 纹理之前。命令写入 DDR 后整帧交给帧调度器，CPU 不再逐条写寄存器。 */
#define WIRE0 0x5400000u
#define WIRE_BYTES 0x100000u
/* 星系主精灵的预计算项，位于命令槽之后，每个 16 字节。 */
#define GALAXY_CACHE (WIRE0+2u*WIRE_BYTES)
/* 山湖圆盘纹理按槽复制：在途帧只读本槽副本，CPU 可同时更新主纹理。 */
#define DISC_SLOT0 0x1410000u
#define DISC_SLOT_BYTES 0x10000u
#define DISC_BYTES (129u*272u)
_Static_assert(ENGINE_LAYOUT_RECT_LIST_MAX*ENGINE_LAYOUT_RECT_LIST_BYTES<=WIRE_BYTES,"rect list slot");
_Static_assert(DEMO_STRESS_LIMIT<=WIRE0 && WIRE0+2u*WIRE_BYTES<=0x6000000u,"rect list slots");
_Static_assert(GALAXY_CACHE+DEMO_MAX_COUNT*sizeof(demo_galaxy_sprite_t)<=0x6000000u,"galaxy cache");
_Static_assert(DISC_BYTES<=DISC_SLOT_BYTES && DEMO_LANDSCAPE_DISC+DISC_BYTES<=DISC_SLOT0 &&
               DISC_SLOT0+2u*DISC_SLOT_BYTES<=SOURCE_LIMIT,"disc copies");
_Static_assert(DEMO_MAX_INSTANCES*16u<=HEADER_OFFSET,"instances");
_Static_assert(DEMO_ASSETS*32u<=ASSETS1-ASSETS0,"asset descriptors");
_Static_assert(DEMO_NIGHT_ADDRESS+DEMO_PICTURE_WIDTH*DEMO_PICTURE_HEIGHT*2u<=HUD0,"night artwork");
_Static_assert(DEMO_EXTRA_ADDRESS+DEMO_EXTRA_BYTES<=TABLES,"scene textures");
_Static_assert(HEADER_OFFSET+DEMO_TILE_COUNT*8u<=REF_OFFSET,"headers");
_Static_assert(REF_OFFSET+DEMO_REF_CAPACITY*4u<=TABLE_BYTES,"references");
_Static_assert((DEMO_TILE_COUNT+2u*DEMO_MAX_INSTANCES)*4u<=PLATFORM_CPU_WORKSPACE_BYTES-128u,"scratch and mailbox");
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
static unsigned slot_phase[2],hud_epoch[2],hud_dirty[2],epoch=1;
static uint32_t basic_token[2],basic_ticks[2],basic_address[2];
static uint32_t refs[2],hz,display_hz;
static demo_config_t config,requested;
static uint32_t config_revision;
static demo_metrics_t metrics,hud_metrics;
static unsigned pending,submitted,retired,change,bench_sequence,bench_goal,bench_done;
static unsigned assets_ready;
static unsigned stress_ready;
static demo_config_t stress_config;
static unsigned samples,warmup,repeat_start,render_max,cpu_samples;
static uint64_t render_sum,cpu_sum,first_present,last_present;
/* rect_list：位流支持整帧命令表；list_frames：在途基础帧来自帧调度器；
 * basic_fallback：本配置命令数超过一帧上限，退回逐条寄存器提交。 */
static unsigned rect_list,list_frames,basic_fallback;
static uint32_t disc_version,disc_copy[2];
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
    metrics.prepare_us=0;
}
static void read_input(void) {
    controller_poll();
    if(config_revision!=controller.demo_revision) {
        config_revision=controller.demo_revision;requested=controller.demo;
        change=1;bench_goal=bench_done=0;
    }
}
static void build_table(unsigned slot,unsigned phase) {
    uint32_t start=now();
    engine_asset_t *assets=(engine_asset_t *)(uintptr_t)ASSETS0;
    uint32_t base=TABLES+slot*TABLE_BYTES;
    engine_instance_t *v=(engine_instance_t *)(uintptr_t)base;
    if(config.test==DEMO_TEST_GALAXY) {
        demo_instances_prepared(&config,phase,v,(const demo_galaxy_sprite_t *)(uintptr_t)GALAXY_CACHE);
    } else demo_instances(&config,phase,v);
    if(engine_build_tiles(assets,DEMO_ASSETS,v,demo_instance_count(&config),DEMO_WIDTH,DEMO_HEIGHT,
        (engine_tile_t *)(uintptr_t)(base+HEADER_OFFSET),DEMO_TILE_COUNT,
        (uint32_t *)(uintptr_t)(base+REF_OFFSET),DEMO_REF_CAPACITY,
        (uint32_t *)(uintptr_t)PLATFORM_LAYOUT_SCRATCH_ADDRESS,(PLATFORM_CPU_WORKSPACE_BYTES-128)/4,
        &refs[slot],0,0,0)) fail(22);
    publish();metrics.prepare_us=us((uint32_t)(now()-start),hz);
}
static void hud_begin_epoch(void) {
    /* Both alternating source panels must represent one statistics snapshot.
     * Sampling live metrics separately produces 30 Hz digit flicker. */
    hud_metrics=metrics;epoch++;last_hud=now();
}
static void hud_update(unsigned slot) {
    if(hud_epoch[slot]==epoch) return;
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)(slot?ASSETS1:ASSETS0);
    uint16_t *pixels=(uint16_t *)(uintptr_t)(slot?HUD1:HUD0);
    if(hud_dirty[slot]) {demo_hud(pixels,&config,&hud_metrics,0);hud_dirty[slot]=0;}
    else demo_hud_metrics(pixels,&config,&hud_metrics);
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
    bsp_printf("BLT %d %d %d %d %d %d %d %d %d %d %d %d\r\n",(int)config.count,(int)demo_config_flags(&config),
        (int)(config.paused?0:metrics.fps10),(int)metrics.render_us,(int)metrics.render_max_us,(int)metrics.submit_us,
        (int)metrics.prepare_us,(int)metrics.repeats,(int)metrics.errors,(int)controller.demo_serial.accepted,
        (int)demo_config_details(&config),(int)demo_config_style(&config));
}
static void rectangle(unsigned op,const engine_surface_t *target,int x,int y,const engine_surface_t *source,
                      unsigned w,unsigned h,unsigned color,unsigned alpha,unsigned key,uint32_t *token) {
    while(!engine_queue_space(e)) read_input();
    if(engine_rect_submit(e,op,target,x,y,source,0,0,w,h,(uint16_t)color,DEMO_KEY,(uint8_t)alpha,key,token)) fail(24);
}
static void basic_frame(unsigned phase) {
    if(pending==2) return;
    engine_surface_t target;
    int result=display_acquire_back(d,e,&target);
    if(result==-1) return;
    if(result) fail(25);
    uint32_t start=now();hud_update(0);uint32_t draw_start=now(),token;
    if(config.test==DEMO_TEST_LANDSCAPE) {
        uint32_t prepare=now();
        if(demo_landscape_update(&config,phase)) publish();
        metrics.prepare_us=us((uint32_t)(now()-prepare),hz);
        draw_start=now();
    }
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)ASSETS0;
    engine_surface_t sources[DEMO_SOURCE_COUNT];
    demo_sources(sources,a,PICTURE0,PICTURE1,DEMO_LANDSCAPE_BASE_NIGHT,HUD0);
    demo_rect_t commands[8];
    for(unsigned first=0;;) {
        unsigned count=demo_test_commands(&config,phase,first,commands,8);
        if(!count) break;
        for(unsigned i=0;i<count;i++) {
            const demo_rect_t *c=&commands[i];
            engine_surface_t view=demo_source_view(c,sources);
            rectangle(c->op,&target,c->x,c->y,c->source?&view:0,
                      c->width,c->height,c->color,c->alpha,c->key,&token);
        }
        first+=count;
    }
    cpu_sum+=us((uint32_t)(now()-start),hz);cpu_samples++;
    engine_wait(token);uint32_t draw_ticks=now()-draw_start;
    unsigned slot=submitted&1u;
    if(display_publish(d,e,token,(++submitted)&0x7fffffffu)) fail(26);
    /* The published surface is immutable; the third existing surface can be
     * drawn while this one waits for vertical blank. Retire in publish order. */
    basic_token[slot]=token;basic_ticks[slot]=draw_ticks;basic_address[slot]=target.address;
    slot_phase[slot]=phase;pending++;
}
/* 基础场景整帧命令表：与 basic_frame 生成相同的有序命令，写入本槽 DDR 命令表后一次提交。
 * 每槽使用自己的 HUD 与圆盘副本，在途帧读取的素材在回收前不被改写。 */
static void basic_list(unsigned phase) {
    if(pending==2 || !(reg(f.base,8)&1u)) return;
    unsigned slot=submitted&1u;
    uint32_t start=now();hud_update(slot);
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)(slot?ASSETS1:ASSETS0);
    engine_surface_t sources[DEMO_SOURCE_COUNT];
    demo_sources(sources,a,PICTURE0,PICTURE1,DEMO_LANDSCAPE_BASE_NIGHT,slot?HUD1:HUD0);
    if(config.test==DEMO_TEST_LANDSCAPE) {
        uint32_t prepare=now();
        if(demo_landscape_update(&config,phase)) disc_version++;
        uint32_t copy=DISC_SLOT0+slot*DISC_SLOT_BYTES;
        if(disc_copy[slot]!=disc_version) {
            const volatile uint32_t *from=(const volatile uint32_t *)(uintptr_t)sources[DEMO_SOURCE_DISC].address;
            volatile uint32_t *to=(volatile uint32_t *)(uintptr_t)copy;
            for(unsigned i=0;i<DISC_BYTES/4u;i++) to[i]=from[i];
            disc_copy[slot]=disc_version;
        }
        sources[DEMO_SOURCE_DISC].address=copy;
        metrics.prepare_us=us((uint32_t)(now()-prepare),hz);
    }
    engine_rect_command_t *wire=(engine_rect_command_t *)(uintptr_t)(WIRE0+slot*WIRE_BYTES);
    demo_rect_t commands[8];
    unsigned n=0;
    for(unsigned first=0;;) {
        unsigned count=demo_test_commands(&config,phase,first,commands,8);
        if(!count) break;
        if(n+count>ENGINE_LAYOUT_RECT_LIST_MAX) {basic_fallback=1;return;}
        for(unsigned i=0;i<count;i++) {
            const demo_rect_t *c=&commands[i];
            engine_rect_command_t r={0};
            r.op=c->op;r.flags=c->key;
            if(c->source) {
                engine_surface_t view=demo_source_view(c,sources);
                r.source=view.address;r.source_stride=view.stride;
                r.source_width=view.width;r.source_height=view.height;
            }
            r.destination_x=c->x;r.destination_y=c->y;r.width=c->width;r.height=c->height;
            r.color=c->color;r.key=DEMO_KEY;r.alpha=c->alpha;
            wire[n++]=r;
        }
        first+=count;
    }
    if(!n) fail(28);
    publish();
    if(frame_submit_rects(f,WIRE0+slot*WIRE_BYTES,n,DEMO_WIDTH,DEMO_HEIGHT,DEMO_WIDTH*2u,
                          (submitted+1u)&0x7fffffffu,&slots[slot])) fail(29);
    slot_phase[slot]=phase;submitted++;pending++;list_frames=1;
    cpu_sum+=us((uint32_t)(now()-start),hz);cpu_samples++;
}
void demo_prepare(void) {
    if(assets_ready) return;
    hz=reg(p.base,PLATFORM_REG_CLOCK_HZ);display_hz=reg(d.base,DISPLAY_REG_CLOCK_HZ);
    if(!hz||!display_hz) fail(2);
    config=requested=controller.demo;config_revision=controller.demo_revision;
    demo_assets((engine_asset_t *)(uintptr_t)ASSETS0,(void *)TEXTURES,TEXTURES,HUD0);
    engine_asset_t *a=(engine_asset_t *)(uintptr_t)ASSETS0,*b=(engine_asset_t *)(uintptr_t)ASSETS1;
    demo_scene_assets(a,(void *)DEMO_EXTRA_ADDRESS,DEMO_EXTRA_ADDRESS);
    for(unsigned i=0;i<DEMO_ASSETS;i++) b[i]=a[i];
    b[DEMO_HUD_ASSET].address=HUD1;
    demo_picture((uint16_t *)PICTURE0,0);demo_picture((uint16_t *)PICTURE1,1);
    demo_picture((uint16_t *)DEMO_NIGHT_ADDRESS,2);
    demo_landscape_prepare((void *)DEMO_LANDSCAPE_BASE_DAY,(void *)DEMO_LANDSCAPE_BASE_NIGHT,
        (void *)DEMO_LANDSCAPE_DISC);
    publish();
    assets_ready=1;
}
void demo_run(void) {
    for(unsigned i=0;i<32;i++) {status[i]=0;bench[i]=0;}
    slots[0].in_flight=slots[1].in_flight=0;
    pending=submitted=retired=change=bench_sequence=bench_goal=bench_done=0;
    samples=warmup=render_max=cpu_samples=0;render_sum=cpu_sum=first_present=last_present=0;
    epoch=1;hud_epoch[0]=hud_epoch[1]=0;last_telemetry=last_hud=0;
    stress_ready=0;
    list_frames=basic_fallback=0;disc_copy[0]=disc_copy[1]=~disc_version;
    hud_dirty[0]=hud_dirty[1]=1;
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
    rect_list=(reg(e.base,ENGINE_REG_CAPS)&ENGINE_CAP_RECT_LIST)!=0;
    if(engine_set_source_window(e,ASSETS0,SOURCE_LIMIT)||engine_cache_configure(e,1,1,1)||
       engine_cache_policy(e,0,0,64)||platform_schedule(p,3,4,2,256)||frame_init(f)) fail(6);
    change=1;unsigned pause_draw=0;
    for(;;) {
        if(pending) {
            unsigned slot=retired&1u;
            if(config.mode || list_frames) {
                frame_result_t result;int done=frame_reclaim(f,&slots[slot],&result);
                if(done<0 || (done&&result.error)) fail(7);
                if(done) {pending--;record(result.presented_time,result.render_ticks,hz,result.address,slot_phase[slot]);}
            } else {
                display_presentation_t result;int done=display_poll(d,basic_token[slot],&result);
                if(done<0) fail(27);
                if(done) {pending--;record(result.presented_time,basic_ticks[slot],hz,basic_address[slot],slot_phase[slot]);}
            }
        }
        read_input();
        if(controller.requested_mode!=CONTROLLER_DEMO) {if(pending) continue;return;}
        if(bench[0]!=bench_sequence) {
            bench_sequence=bench[0];
            if(demo_config_decode(&requested,bench[1],bench[2],bench[20],bench[21])) fail(8);
            bench_goal=bench[3];bench_done=0;bench[5]=0;change=1;
        }
        if(change && !pending) {
            config=requested;change=0;
            basic_fallback=0;
            hud_dirty[0]=hud_dirty[1]=1;
            reset_metrics();bench_done=0;hud_begin_epoch();pause_draw=config.paused;bench[4]=bench_sequence;
            if(config.test==DEMO_TEST_GALAXY) {
                uint32_t start=now();
                demo_galaxy_prepare(&config,(demo_galaxy_sprite_t *)(uintptr_t)GALAXY_CACHE);
                publish();metrics.prepare_us=us((uint32_t)(now()-start),hz);
            }
            if(config.test==DEMO_TEST_STRESS && (!stress_ready || config.count!=stress_config.count ||
                config.size!=stress_config.size || config.alpha!=stress_config.alpha ||
                config.concentrated!=stress_config.concentrated)) {
                uint32_t start=now();
                demo_stress_prepare(&config,(void *)DEMO_STRESS_ADDRESS);
                publish();metrics.prepare_us=us((uint32_t)(now()-start),hz);
                stress_ready=1;stress_config=config;
            }
            video_link_configure(d.base,VIDEO_LINK_DEMO,config.count,demo_config_flags(&config),
                demo_config_details(&config),demo_config_style(&config),controller_next_epoch());
        }
        if(bench_done && !pending && bench[5]!=bench_sequence) {
            bench[6]=metrics.fps10;bench[7]=metrics.render_us;bench[8]=metrics.render_max_us;
            bench[9]=metrics.submit_us;bench[10]=metrics.repeats;bench[11]=metrics.errors;
            bench[12]=metrics.prepare_us;bench[13]=status[13];bench[14]=samples;bench[15]=status[14];
            bench[16]=hz;bench[17]=display_hz;
            bench[5]=bench_sequence;
        }
        unsigned phase=demo_motion_phase(&config,video_link_read(d.base,VIDEO_LINK_REG_PHASE),
            video_link_read(d.base,VIDEO_LINK_REG_SEQUENCE));
        if(now()-last_hud>=hz/2u) hud_begin_epoch();
        telemetry();
        if(change || bench_done || (config.paused&&!pause_draw)) continue;
        if(config.mode) {
            if(pending==2) continue;
            unsigned stress=config.test==DEMO_TEST_STRESS;
            if(stress && !(reg(f.base,8)&1u)) continue;
            unsigned slot=submitted&1u;uint32_t start=now();hud_update(slot);
            if(stress) {
                uint32_t prepare=now();demo_stress_update(&config,phase,(void *)DEMO_STRESS_ADDRESS,slot);
                refs[slot]=demo_stress_bins(&config,phase,(void *)DEMO_STRESS_ADDRESS,slot);
                publish();metrics.prepare_us=us((uint32_t)(now()-prepare),hz);
            } else build_table(slot,phase);
            uint32_t base=stress?DEMO_STRESS_ADDRESS+slot*demo_stress_stride(&config):TABLES+slot*TABLE_BYTES;
            engine_scene_t scene={{0,DEMO_WIDTH,DEMO_HEIGHT,DEMO_WIDTH*2},slot?ASSETS1:ASSETS0,DEMO_ASSETS,
                base,demo_instance_count(&config),base+(stress?demo_stress_headers(&config):HEADER_OFFSET),
                base+(stress?demo_stress_refs(&config):REF_OFFSET),refs[slot],DEMO_BACKGROUND,1,0};
            int ok=frame_submit(f,&scene,(submitted+1)&0x7fffffffu,&slots[slot]);
            if(ok==-1) continue;
            if(ok) fail(9);
            slot_phase[slot]=phase;submitted++;pending++;pause_draw=0;
            cpu_sum+=us((uint32_t)(now()-start),hz);cpu_samples++;
        } else if(rect_list && !basic_fallback) {
            unsigned before=submitted;basic_list(phase);
            if(submitted!=before) pause_draw=0;
        } else {
            /* 退回寄存器提交前，先回收全部命令表帧，两种呈现方式不同时在途。 */
            if(pending && list_frames) continue;
            list_frames=0;basic_frame(phase);pause_draw=0;
        }
    }
}
