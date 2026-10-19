#include "bsp.h"
#include "uart.h"
#include "clint.h"
#include "vexriscv.h"
#include "survivor.h"
#include "frame.h"
#include "video_link.h"
#include "platform.h"
#include "gamepad_serial.h"
#include "controller.h"

#define TEXTURES CONTROLLER_GAME_TEXTURES
#define TABLE_A 0x810000u
#define TABLE_B 0x850000u
#define TILES (((SV_WIDTH+ENGINE_LAYOUT_TILE_SIZE-1u)/ENGINE_LAYOUT_TILE_SIZE)*((SV_HEIGHT+ENGINE_LAYOUT_TILE_SIZE-1u)/ENGINE_LAYOUT_TILE_SIZE))
#define REFERENCES 32768u
#define LOG_ADDRESS 0xa00000u
static sv_game_t survivor;
static frame_slot_t slots[2];
static engine_scene_t scenes[2];
static sv_metrics_t metrics;
static unsigned assets_ready;
_Static_assert(TABLE_B+0x40000u<=TEXTURES,"game tables and textures overlap");
_Static_assert(TEXTURES+SV_TEXTURE_BYTES<=CONTROLLER_DEMO_TEXTURES,"game and demo textures overlap");
_Static_assert(0x1000u+SV_INSTANCES*sizeof(engine_instance_t)<=0x13000u,"instance table");
_Static_assert(0x13000u+TILES*sizeof(engine_tile_t)<=0x14000u,"tile headers");
_Static_assert(0x14000u+REFERENCES*4u<=0x40000u,"tile references");
_Static_assert((TILES+SV_INSTANCES*2u)*4u<=PLATFORM_CPU_WORKSPACE_BYTES,"binning scratch");
/* A small JTAG-readable status block; no per-frame UART output. */
static volatile uint32_t *const status=(volatile uint32_t *)LOG_ADDRESS;
static uint32_t now(void) { return clint_getTimeLow(SYSTEM_CLINT_CTRL); }
uint32_t sv_profile_clock(void) { return now(); }
static void publish(void) { __asm__ volatile("fence iorw,iorw" ::: "memory");data_cache_invalidate_all();__asm__ volatile("fence iorw,iorw" ::: "memory"); }
static void fail(unsigned code) { status[15]=code;bsp_printf("SURVIVOR_ERROR %x\r\n",code);for(;;) __asm__ volatile("nop"); }
/* CPU-local test mailbox, outside the largest binning workspace and stack.
 * Requests are only written by the explicit short benchmark script. */
#define BENCH_BYTES 128u
_Static_assert(SV_WORKSPACE_BYTES<=PLATFORM_CPU_WORKSPACE_BYTES-BENCH_BYTES,"collision/binning shared workspace");
static volatile uint32_t *const bench=(volatile uint32_t *)(uintptr_t)(PLATFORM_CPU_STACK_ADDRESS-BENCH_BYTES);
static uint32_t bench_mode,bench_sequence,bench_steps,bench_pattern,bench_done,bench_samples,bench_scenes,bench_frames,bench_logic_steps;
static uint64_t bench_cost[11],bench_first_present,bench_last_present;
static void bench_reset(uint32_t request) {
    bench_sequence=request;bench_mode=bench[1];bench_steps=bench[4];bench_pattern=bench[5];bench_done=0;
    bench_samples=bench_scenes=bench_frames=bench_logic_steps=0;bench_first_present=bench_last_present=0;
    for(unsigned i=0;i<11;i++) bench_cost[i]=0;
    unsigned restore=bench_mode==2u;
    if(restore || bench_mode==3u) {
        /* Debug snapshots must enter between logic steps. Writing the live
         * game halfway through a step leaves its spatial index inconsistent. */
        volatile uint8_t *target=(volatile uint8_t *)&survivor;
        const volatile uint8_t *source=(const volatile uint8_t *)(uintptr_t)(LOG_ADDRESS+0x1000u);
        for(unsigned i=0;i<sizeof(survivor);i++) target[i]=source[i];
        if(restore) { bench_mode=0;bench[1]=0; }
    } else {
        sv_init(&survivor,20261016u);sv_set_population(&survivor,bench[2]);
    }
    if(bench_mode==1u && bench[3]) for(unsigned i=0,slot=0;i<survivor.target_enemies;i++) if(survivor.enemy[i].alive) {
        sv_enemy_t *a=&survivor.enemy[i];
        unsigned columns=survivor.enemies>1080u ? 57u : 40u;
        unsigned rows=(survivor.enemies+columns-1u)/columns;
        a->x=((int)SV_WIDTH/2-(int)(columns-1u)*11+(int)(slot%columns)*22)*SV_Q;
        a->y=((int)(SV_HEIGHT+96u)/2-(int)(rows-1u)*11+(int)(slot/columns)*22)*SV_Q;slot++;
        a->old_x=a->x;a->old_y=a->y;
    }
    bench[8]=restore ? request : 0;
}
static uint32_t bench_hash(void) {
    const uint8_t *p=(const uint8_t *)&survivor;uint32_t h=2166136261u;
    for(unsigned i=0;i<sizeof(survivor);i++) if(i<4 || i>=8) h=(h^p[i])*16777619u;
    return h;
}
void game_run(void) {
    engine_t e={IO_APB_SLAVE_0_INPUT};display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    platform_t p={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};frame_t f={IO_APB_SLAVE_0_INPUT+FRAME_APB_OFFSET};
    for(unsigned i=0;i<40;i++) status[i]=0;
    slots[0].in_flight=slots[1].in_flight=0;metrics=(sv_metrics_t){0};
    bench_mode=bench_sequence=bench_steps=bench_pattern=bench_done=bench_samples=bench_scenes=bench_frames=bench_logic_steps=0;
    bench_first_present=bench_last_present=0;for(unsigned i=0;i<11;i++) bench_cost[i]=0;
    for(unsigned i=0;i<BENCH_BYTES/4u;i++) bench[i]=0;
    status[0]=0x53565231u;
    if(platform_init(p)) fail(1);
    uint32_t hz=*(volatile uint32_t *)(p.base+PLATFORM_REG_CLOCK_HZ);
    if(!hz) fail(2);
    /* Logic finishes before binning starts; both reuse the CPU-local RAM. */
    sv_use_workspace((void *)(uintptr_t)PLATFORM_LAYOUT_SCRATCH_ADDRESS);
    sv_init(&survivor,20261016u);
    sv_set_population(&survivor,SV_ENEMIES);
    if(!assets_ready) for(unsigned i=0;i<2;i++) {
        uint32_t table=i ? TABLE_B : TABLE_A;
        if(sv_assets_init((engine_asset_t *)(uintptr_t)table,(void *)TEXTURES,TEXTURES,SV_TEXTURE_BYTES)<0) fail(3);
        scenes[i]=(engine_scene_t){{0,SV_WIDTH,SV_HEIGHT,SV_WIDTH*2},table,SV_ASSETS,
            table+0x1000u,0,table+0x13000u,table+0x14000u,0,0x0841u,1,0};
    }
    assets_ready=1;
    publish();
    if(display_set_height(d,SV_HEIGHT)) fail(6);
    if(engine_set_source_window(e,TABLE_A,TEXTURES+SV_TEXTURE_BYTES)||engine_cache_configure(e,1,1,1)||
       engine_cache_policy(e,0,0,64)||platform_schedule(p,3,4,2,256)||frame_init(f)) fail(8);
    video_link_configure(d.base,VIDEO_LINK_GAME,0,0,controller_next_epoch());
    bsp_printf("SURVIVOR_READY AUTO=MELEE,FIRE,WAVE MENU=PAUSE VIEW=RESTART\r\n");
    uint64_t last=clint_getTime(SYSTEM_CLINT_CTRL);
    uint32_t pressed=0,held=0,pending=0,submitted=0,retired=0;
    uint32_t built_revision=0,time_remainder=0,step_ticks=(hz+SV_HZ-1u)/SV_HZ;
    uint32_t hud_time=(uint32_t)last,logic_samples=0,scene_samples=0,render_samples=0,fps_edges=0;
    uint64_t logic_sum=0,scene_sum=0,render_sum=0,step_sum=0,fps_start=0;
    /* Render ticks and CLINT share the core clock; frame_clock() is a running
     * counter, not a frequency. Present timestamps use the pixel clock. */
    uint32_t display_hz=*(volatile uint32_t *)(d.base+DISPLAY_REG_CLOCK_HZ),render_hz=hz;
    if(!display_hz || !render_hz) fail(13);
    gamepad_serial_t *serial=&controller.game;
    uint32_t *scratch=(uint32_t *)(uintptr_t)PLATFORM_LAYOUT_SCRATCH_ADDRESS;
    for(;;) {
        if(pending) {
            frame_result_t result;int done=frame_reclaim(f,&slots[retired&1u],&result);
            if(done<0 || (done && result.error)) fail(9);
            if(done) {
                controller_presented(CONTROLLER_GAME);
                retired++;pending--;status[2]=retired;status[10]=result.render_ticks;
                status[23]=result.address;
                status[11]=result.underflow_frames;status[12]=result.read_errors;
                status[13]=(uint32_t)result.presented_time;status[14]=result.repeat_frames;
                render_sum+=result.render_ticks;render_samples++;
                if(bench_mode && bench_logic_steps>=30) {
                    bench_cost[6]+=result.render_ticks;bench_frames++;
                    if(!bench_first_present) bench_first_present=result.presented_time;
                    bench_last_present=result.presented_time;
                }
                metrics.repeats=result.repeat_frames;metrics.errors=result.underflow_frames+result.read_errors;
                if(!fps_start) fps_start=result.presented_time;
                else {
                    fps_edges++;uint64_t span=result.presented_time-fps_start;
                    if(span>=display_hz/2u) {
                        metrics.fps10=(uint32_t)((uint64_t)fps_edges*display_hz*10u/span);
                        fps_start=result.presented_time;fps_edges=0;
                    }
                }
            }
        }
        uint64_t time=clint_getTime(SYSTEM_CLINT_CTRL);
        platform_input_t input;platform_input(p,&input);
        if(bench[0]!=bench_sequence) {
            bench_reset(bench[0]);time=last=clint_getTime(SYSTEM_CLINT_CTRL);
            time_remainder=0;built_revision=0;
            logic_sum=scene_sum=render_sum=step_sum=0;logic_samples=scene_samples=render_samples=0;
        }
        controller_poll();
        if(controller.requested_mode!=CONTROLLER_GAME) {if(pending) continue;return;}
        gamepad_serial_input(serial,&input);held=input.held;pressed|=input.pressed;
        if(serial->population_pending && !bench_mode) {
            sv_set_population(&survivor,serial->population);serial->population_pending=0;
        }
        time=clint_getTime(SYSTEM_CLINT_CTRL);
        if(!(bench_mode && bench_done) && time-last>=step_ticks) {
            /* One update consumes the elapsed time. A slow frame never queues
             * repeated fixed steps; conversion keeps its fractional remainder. */
            uint64_t elapsed=time-last;last=time;
            /* Snapshot replay uses word 3 for fixed Q8 steps; zero measures
             * the normal elapsed-time path, including slow-frame movement. */
            uint32_t duration=bench_mode==1u ? SV_Q :
                bench_mode==3u && bench[3] ? bench[3] : sv_elapsed(elapsed,hz,&time_remainder);
            uint32_t begin=now();unsigned paused=survivor.paused;
            if(bench_mode) {
                held=0;pressed=0;
                if(bench_pattern) {
                    static const uint32_t directions[4]={SV_RIGHT,SV_DOWN,SV_LEFT,SV_UP};
                    held|=directions[(bench_logic_steps/30u)%4u];
                }
            }
            sv_step(&survivor,held,pressed,duration);
            if(bench_mode) bench_logic_steps++;
            if(bench_mode && bench_logic_steps>=30) {
                bench_cost[0]+=now()-begin;bench_samples++;
                for(unsigned i=0;i<3;i++) bench_cost[i+1]+=sv_profile_ticks[i];
                for(unsigned i=0;i<4;i++) bench_cost[i+7]+=sv_profile_parts[i];
            }
            if(bench_mode && bench_logic_steps>=bench_steps) bench_done=1;
            if(!paused && !survivor.paused && !(pressed&SV_RESTART)) {
                logic_sum+=now()-begin;step_sum+=duration;logic_samples++;
            }
            if(paused || survivor.paused || (pressed&SV_RESTART)) {
                last=clint_getTime(SYSTEM_CLINT_CTRL);time_remainder=0;
            }
            if(paused!=survivor.paused || (pressed&SV_RESTART)) built_revision=0;
            pressed=0;status[1]=survivor.tick;status[3]=survivor.hp;status[4]=survivor.kills;
            status[5]=survivor.shots_fired;status[6]=survivor.melee_casts;status[7]=survivor.wave_casts;
            status[8]=survivor.enemies;status[9]=now()-begin;status[16]=survivor.paused;
            status[17]=(uint32_t)survivor.x;status[18]=(uint32_t)survivor.y;status[19]=held;
            status[20]=survivor.dead;status[21]=serial->packets;
            status[24]=metrics.fps10;status[25]=metrics.logic_us;status[26]=metrics.scene_us;status[27]=metrics.render_us;
            status[28]=survivor.target_enemies;status[29]=survivor.god_mode;status[30]=survivor.contacts;
            status[31]=metrics.step_us;
        }
        if((uint32_t)(time-hud_time)>=hz/2u && !(bench_mode && bench_done)) {
            hud_time=time;
            if(logic_samples) {
                metrics.logic_us=(uint32_t)(logic_sum*1000000u/((uint64_t)hz*logic_samples));
                metrics.step_us=(uint32_t)(step_sum*1000000u/((uint64_t)SV_HZ*SV_Q*logic_samples));
            }
            if(scene_samples) metrics.scene_us=(uint32_t)(scene_sum*1000000u/((uint64_t)hz*scene_samples));
            if(render_samples) metrics.render_us=(uint32_t)(render_sum*1000000u/((uint64_t)render_hz*render_samples));
            logic_sum=scene_sum=render_sum=step_sum=0;logic_samples=scene_samples=render_samples=0;
            survivor.revision++;
        }
        if(pending<2 && survivor.revision!=built_revision) {
            unsigned index=submitted&1u;engine_scene_t *s=&scenes[index];
            uint32_t scene_begin=now();
            int count=sv_scene(&survivor,&metrics,(engine_instance_t *)(uintptr_t)s->instances,SV_INSTANCES);
            if(count<0) fail(10);
            uint32_t refs,work;
            uint32_t export_end=now();
            if(engine_build_tiles((engine_asset_t *)(uintptr_t)s->assets,SV_ASSETS,
                (engine_instance_t *)(uintptr_t)s->instances,(uint32_t)count,SV_WIDTH,SV_HEIGHT,
                (engine_tile_t *)(uintptr_t)s->tile_headers,TILES,(uint32_t *)(uintptr_t)s->tile_refs,REFERENCES,
                scratch,(PLATFORM_CPU_WORKSPACE_BYTES-BENCH_BYTES)/4,&refs,&work,0,0)) fail(11);
            if(bench_mode && bench_logic_steps>=30) {
                bench_cost[4]+=export_end-scene_begin;bench_cost[5]+=now()-export_end;bench_scenes++;
            }
            scene_sum+=now()-scene_begin;scene_samples++;metrics.instances=(uint32_t)count;
            s->instance_count=(uint32_t)count;s->ref_count=refs;publish();
            int result=frame_submit(f,s,CONTROLLER_FRAME_GAME|((submitted+1)&0x7fffffffu),&slots[index]);
            if(result && result!=-1) fail(12);
            if(!result) { submitted++;pending++;built_revision=survivor.revision;status[22]=(uint32_t)count; }
        }
        if(bench_mode && bench_done && !pending && bench[8]!=bench_sequence) {
            for(unsigned i=0;i<7;i++) {
                unsigned n=i<4 ? bench_samples : i<6 ? bench_scenes : bench_frames;
                uint32_t clock=i==6 ? render_hz : hz;
                bench[9+i]=n ? (uint32_t)(bench_cost[i]*1000000u/((uint64_t)clock*n)) : 0;
            }
            for(unsigned i=0;i<4;i++) bench[21+i]=bench_samples ?
                (uint32_t)(bench_cost[7+i]*1000000u/((uint64_t)hz*bench_samples)) : 0;
            bench[16]=bench_frames;uint64_t span=bench_last_present-bench_first_present;
            bench[17]=span && bench_frames>1 ? (uint32_t)((uint64_t)(bench_frames-1)*display_hz*10u/span) : 0;
            bench[18]=bench_hash();bench[19]=survivor.shots_fired;bench[20]=survivor.contacts;
            __asm__ volatile("fence iorw,iorw" ::: "memory");bench[8]=bench_sequence;
        }
    }
}
