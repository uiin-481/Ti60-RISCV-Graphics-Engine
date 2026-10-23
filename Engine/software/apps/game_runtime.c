/* 720p runtime. No heap, no serial logging on the frame-critical path.
 * CPU-owned history and next-scene allocations never alias submitted data. */
#include <stdint.h>
#include "bsp.h"
#include "uart.h"
#include "gamepad_serial.h"
#include "clint.h"
#include "vexriscv.h"
#include "display.h"
#include "frame.h"
#include "platform.h"
#include "game_visual.h"
#include "game_replay.h"
#include "game_runtime.h"
#include "game_hud.h"
#ifndef RENDER_SCALE
#define RENDER_SCALE 1u
#endif
#define WIDTH (1280u/RENDER_SCALE)
#define HEIGHT (720u/RENDER_SCALE)
#define STRIDE (WIDTH*2u)
#define FRONT 0x200000u
#define BACK 0x400000u
#define SPARE 0x600000u
#define TEXTURES 0x800000u
#define TABLE_A 0x810000u
#define TABLE_B 0x850000u
#define HISTORY_A 0x900000u
#define HISTORY_B 0x920000u
#define LOG_BASE 0xa00000u
#define CONTENTION 0xb00000u
#define INPUT_LOG 0xc00000u
#define INPUT_CAPACITY 65536u
#define SCENE_WORKSPACE (PLATFORM_LAYOUT_SCRATCH_ADDRESS)
#define TILES (((WIDTH+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE)*((HEIGHT+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE))
#define REFS 32768u
#define INSTANCE_OFFSET 0x400u
#define HEADER_OFFSET 0x11000u
#define REFERENCE_OFFSET 0x12000u
#define TABLE_BYTES 0x40000u
#define LOG_COUNT 2048u
#ifndef STRESS_COUNT
#define STRESS_COUNT 512u
#endif
#ifndef GAME_BULLET_DENSITY
#define GAME_BULLET_DENSITY 100u
#endif
#ifndef GAME_GOD_MODE
#define GAME_GOD_MODE 0
#endif
#ifndef GAME_PARTICLE_COUNT
#define GAME_PARTICLE_COUNT 0u
#endif
#ifndef RENDER_TILED
#define RENDER_TILED 1
#endif
#ifndef PREFETCH_LINES
#define PREFETCH_LINES 64u
#endif
#ifndef LOCK_CACHE
#define LOCK_CACHE 1
#endif
#ifndef SCHEDULE_CONTROL
#define SCHEDULE_CONTROL 3u
#endif
#ifndef INJECT_KIND
#define INJECT_KIND 0
#endif
#ifndef INJECT_TICKS
#define INJECT_TICKS 0u
#endif
/* Start the dense payload stream on a CPU cache-line boundary. */
static game_t game __attribute__((aligned(64)));
static frame_slot_t slots[2];
static engine_scene_t scenes[2];
static frame_record_t records[2];
#define SCRATCH_WORDS (TILES+2u*(GAME_INSTANCE_CAPACITY+GAME_HUD_MAX_INSTANCES))
/* CPU-only on-chip workspace. Scene tables consumed by the renderer remain
 * in DDR; temporary cursors and clipped bounds never cross that interface. */
static uint32_t *const scratch=(uint32_t *)(uintptr_t)SCENE_WORKSPACE;
_Static_assert(SCRATCH_WORDS*4u<=PLATFORM_CPU_WORKSPACE_BYTES,"scene workspace below CPU stack");
static game_visual_history_t history;
static frame_budget_t budget;
static game_hud_t hud;
#define RUNTIME_INSTANCE_CAPACITY (GAME_INSTANCE_CAPACITY+GAME_HUD_MAX_INSTANCES)
_Static_assert(sizeof(frame_record_t)==256, "frame log format");
_Static_assert((GAME_ASSET_COUNT+GAME_HUD_LABELS)*sizeof(engine_asset_t)<=INSTANCE_OFFSET, "asset region");
_Static_assert(INSTANCE_OFFSET+RUNTIME_INSTANCE_CAPACITY*sizeof(engine_instance_t)<=HEADER_OFFSET, "instance region");
_Static_assert(HEADER_OFFSET+TILES*sizeof(engine_tile_t)<=REFERENCE_OFFSET, "tile header region");
_Static_assert(REFERENCE_OFFSET+REFS*sizeof(uint32_t)<=TABLE_BYTES, "tile reference region");
_Static_assert(TABLE_A+TABLE_BYTES<=TABLE_B, "scene slots");
_Static_assert(FRONT+HEIGHT*STRIDE<=BACK && BACK+HEIGHT*STRIDE<=SPARE &&
    SPARE+HEIGHT*STRIDE<=TEXTURES, "three framebuffers do not overlap assets");
_Static_assert(sizeof(game_visual_snapshot_t)<=HISTORY_B-HISTORY_A, "history slots");
/* Aligned words preserve the wire format without libc calls or aliasing UB. */
typedef uint32_t record_word_t __attribute__((__may_alias__));
_Static_assert(sizeof(frame_record_t)%sizeof(record_word_t)==0, "record words");
static void clear_record(frame_record_t *record) {
    volatile record_word_t *dst=(volatile record_word_t *)record;
    for(unsigned i=0;i<sizeof(*record)/sizeof(*dst);i++) dst[i]=0;
}
static void store_record(volatile frame_record_t *dst,const frame_record_t *src) {
    volatile record_word_t *out=(volatile record_word_t *)dst;
    const record_word_t *in=(const record_word_t *)src;
    for(unsigned i=0;i<sizeof(*src)/sizeof(*in);i++) out[i]=in[i];
}
static uint32_t now(void) { return clint_getTimeLow(SYSTEM_CLINT_CTRL); }
static void stop(unsigned code) {
    bsp_printf("GAME_RUNTIME_ERROR %x\r\n",code);
    for(;;) __asm__ volatile("nop");
}
/* A requested fixed population uses the normal game pool, movement, collision
 * and renderer. Retire invisible particles and replenish after each logic step
 * so the native game scene contains the requested number of visible particles. */
static void maintain_particles(unsigned target) {
    if(!target || game.paused || game.status!=GAME_PLAYING) return;
    for(unsigned i=0;i<game.count;) {
        const game_bullet_t *b=&game.bullets[i];
        if(b->x<0 || b->x>=GAME_WIDTH*GAME_Q || b->y<0 || b->y>=GAME_HEIGHT*GAME_Q)
            game_remove(&game,game_handle_at(&game,i));
        else i++;
    }
    while(game.count>target) {
        unsigned position=game.count-1u;
        while(position && game.bullets[position].kind==GAME_SHOT) position--;
        game_remove(&game,game_handle_at(&game,position));
    }
    while(game.count<target) {
        uint32_t n=game.spawned;
        int32_t x=(16u+n*37u%(GAME_WIDTH-32u))*GAME_Q;
        int32_t y=(16u+n*61u%(GAME_HEIGHT-32u))*GAME_Q;
        int32_t vx=(n&1u) ? GAME_Q : -GAME_Q;
        int32_t vy=(2u+n%3u)*GAME_Q;
        if(game_spawn(&game,x,y,vx,vy,480,GAME_ENEMY,n%4u,GAME_LINEAR)==GAME_INVALID_HANDLE) stop(18);
    }
}
static void publish_data(void) {
    __asm__ volatile("fence iorw, iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile("fence iorw, iorw" ::: "memory");
}
static void wait_initial(engine_t e,uint32_t token) {
    for(;;) { uint32_t r; int done=engine_poll(e,token,&r); if(done<0 || (done && r)) stop(1); if(done) return; }
}
static uint32_t work_size(const engine_asset_t *a,const engine_instance_t *v,uint32_t n) {
    uint64_t work=WIDTH*HEIGHT;
    for(uint32_t i=0;i<n;i++) {
        const engine_asset_t *s=&a[v[i].asset];
        int x0=v[i].x<0 ? 0 : v[i].x,y0=v[i].y<0 ? 0 : v[i].y;
        int x1=v[i].x+s->width,y1=v[i].y+s->height;
        if(x1>(int)WIDTH) x1=WIDTH;
        if(y1>(int)HEIGHT) y1=HEIGHT;
        if(x1>x0 && y1>y0) work+=(uint64_t)(x1-x0)*(y1-y0);
    }
    return work>UINT32_MAX ? UINT32_MAX : (uint32_t)work;
}
static unsigned stress_export(engine_instance_t *v,uint32_t tick) {
    for(unsigned i=0;i<STRESS_COUNT;i++) {
        v[i].x=(int16_t)(((i*37u+tick*3u)%944u)/RENDER_SCALE);
        v[i].y=(int16_t)(((i*61u+tick*2u)%704u)/RENDER_SCALE);
        v[i].asset=GAME_ASSET_BULLET+i%4u; v[i].alpha=128; v[i].flags=0;
        v[i].draw_order=i; v[i].object_handle=i;
    }
    engine_instance_t *label=&v[STRESS_COUNT];
    label->x=1000/RENDER_SCALE; label->y=320/RENDER_SCALE; label->asset=GAME_ASSET_MODE_STRESS;
    label->alpha=255; label->flags=0; label->draw_order=STRESS_COUNT; label->object_handle=0xff000061u;
    return STRESS_COUNT+1u;
}
static uint32_t read_display(display_t d,unsigned reg) { return *(volatile uint32_t *)(d.base+reg); }
typedef struct {
    frame_t frames;
    uint32_t hz, pending, retired, serial, last_render_work, prepared, have_prepared;
} frame_pipeline_t;
/* Hardware owns render -> publish -> flip. The CPU only collects persistent
 * completions and submits immutable scenes; no callbacks from binning. */
static void service_frame(frame_pipeline_t *pipe) {
    volatile uint32_t *log_header=(volatile uint32_t *)LOG_BASE;
    volatile frame_record_t *log=(volatile frame_record_t *)(LOG_BASE+64u);
    if(pipe->pending) {
        unsigned slot=pipe->retired&1u;
        frame_result_t result;
        int done=frame_reclaim(pipe->frames,&slots[slot],&result);
        if(done<0 || (done && result.error)) stop(9);
        if(done) {
            frame_record_t *r=&records[slot];
            if(result.frame_id!=((r->kind<<30)|(r->serial&0x3fffffffu))) stop(10);
            r->render_ticks=result.render_ticks;r->present_wait_ticks=result.present_wait_ticks;
            r->accepted_time=result.accepted_time;r->presented_time=result.presented_time;
            r->repeat_frames=result.repeat_frames;r->underflow_frames=result.underflow_frames;r->read_errors=result.read_errors;
            for(unsigned k=0;k<PERF_COUNT;k++) r->perf[k]=result.perf[k];
            frame_budget_observe(&budget,r->work,r->render_ticks,r->estimate_ticks);
            pipe->last_render_work=r->work;
            game_hud_observe(&hud,r,pipe->hz,result.clock_hz);
            r->miss=(uint64_t)r->logic_ticks+r->build_ticks+r->submit_ticks+r->render_ticks>r->deadline_ticks;
            r->cause=0;
            if(r->logic_ticks+r->build_ticks>r->deadline_ticks) r->cause|=FRAME_BOTTLENECK_CPU;
            if(r->perf[PERF_ENGINE_AR_WAIT]+r->perf[PERF_ENGINE_R_WAIT]+r->perf[PERF_ENGINE_W_WAIT]+r->perf[PERF_ENGINE_B_WAIT]>r->render_ticks/2) r->cause|=FRAME_BOTTLENECK_MEMORY;
            if(r->render_ticks>r->deadline_ticks) r->cause|=FRAME_BOTTLENECK_RENDER;
            if(r->present_wait_ticks>r->deadline_ticks) r->cause|=FRAME_BOTTLENECK_DISPLAY;
            store_record(&log[(r->serial-1u)%LOG_COUNT],r);
            __asm__ volatile("fence rw,rw" ::: "memory");log_header[3]=r->serial;
            pipe->retired++;pipe->pending--;
        } else if(INJECT_KIND==2) {
            volatile uint32_t *mem=(volatile uint32_t *)CONTENTION;
            for(unsigned k=0;k<64;k++) mem[(pipe->serial*64u+k)&16383u]^=k+pipe->serial;
        }
    }
    if(pipe->have_prepared && pipe->pending<2) {
        frame_record_t *r=&records[pipe->prepared];
        uint32_t start=now(),serial=pipe->serial+1u;
        int status=frame_submit(pipe->frames,&scenes[pipe->prepared],
            (r->kind<<30)|(serial&0x3fffffffu),&slots[pipe->prepared]);
        if(status && status!=-1) stop(16);
        if(!status) {
            r->submit_ticks=now()-start;r->serial=serial;
            pipe->serial=serial;pipe->pending++;pipe->have_prepared=0;
        }
    }
}
int game_run(unsigned stress,unsigned visual_kind) {
    engine_t e={IO_APB_SLAVE_0_INPUT}; display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    platform_t p={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
    bsp_init();
    if(STRESS_COUNT>GAME_CAPACITY || GAME_PARTICLE_COUNT>GAME_CAPACITY ||
       visual_kind>FRAME_PREDICTED || platform_init(p)) stop(2);
    uint32_t hz=*(volatile uint32_t *)(p.base+PLATFORM_REG_CLOCK_HZ);
    if(!hz) stop(3);
    bsp_printf("GAME_RUNTIME mode=%x visual=%x count=%x tiled=%x prefetch=%x lock=%x schedule=%x inject=%x delay=%x\r\n",
        stress,visual_kind,STRESS_COUNT,RENDER_TILED,PREFETCH_LINES,LOCK_CACHE,SCHEDULE_CONTROL,INJECT_KIND,INJECT_TICKS);
    game_init(&game,GAME_REPLAY_SEED);
    if(GAME_BULLET_DENSITY<100 || GAME_BULLET_DENSITY>GAME_MAX_DENSITY) stop(2);
    game.bullet_density=GAME_BULLET_DENSITY; game.god_mode=GAME_GOD_MODE;
    maintain_particles(GAME_PARTICLE_COUNT);
    bsp_printf("GAME_SETTINGS density_percent=%x god_mode=%x\r\n",game.bullet_density,game.god_mode);
    game_visual_init(&history,(game_visual_snapshot_t *)HISTORY_A,(game_visual_snapshot_t *)HISTORY_B);
    if(!stress && visual_kind!=FRAME_NATIVE) game_visual_capture(&history,&game);
    for(unsigned i=0;i<2;i++) {
        uint32_t table=i ? TABLE_B : TABLE_A;
        engine_asset_t *a=(engine_asset_t *)(uintptr_t)table;
        int texture_bytes=game_assets_init(a,(void *)TEXTURES,TEXTURES,GAME_TEXTURE_CAPACITY,RENDER_SCALE);
        if(texture_bytes<0) stop(4);
        if(game_hud_assets(a,(void *)(uintptr_t)(TEXTURES+(uint32_t)texture_bytes),
            TEXTURES+(uint32_t)texture_bytes,TABLE_A-TEXTURES-(uint32_t)texture_bytes,RENDER_SCALE)<0) stop(4);
        /* The normal game uses both required sprite effects, in both slots. */
        for(unsigned b=GAME_ASSET_BULLET;b<GAME_ASSET_SHOT;b++) {
            a[b].mode=ENGINE_ASSET_MODE_KEY_ALPHA; a[b].alpha=128;
        }
        scenes[i].target=(engine_surface_t){0,WIDTH,HEIGHT,STRIDE};
        scenes[i].assets=table; scenes[i].asset_count=GAME_ASSET_COUNT+GAME_HUD_LABELS;
        scenes[i].instances=table+INSTANCE_OFFSET; scenes[i].tile_headers=table+HEADER_OFFSET;
        scenes[i].tile_refs=table+REFERENCE_OFFSET; scenes[i].background=GAME_BACKGROUND; scenes[i].preserve=0;
    }
    publish_data();
    uint32_t token;
    if(engine_set_window(e,FRONT,FRONT+HEIGHT*STRIDE) || engine_begin_frame(e) ||
       engine_fill_submit(e,FRONT,WIDTH,HEIGHT,STRIDE,GAME_BACKGROUND,&token)) stop(5);
    wait_initial(e,token);
    if(display_configure(d,FRONT,BACK,SPARE,STRIDE,0)) stop(6);
    for(;;) { int ready=display_config_poll(d); if(ready<0) stop(7); if(ready) break; }
    if(engine_set_source_window(e,TEXTURES,TABLE_B+0x40000u) || engine_cache_configure(e,1,1,1) ||
       engine_cache_policy(e,LOCK_CACHE ? TEXTURES : 0,LOCK_CACHE ? TEXTURES+0x4000u : 0,PREFETCH_LINES) ||
       platform_schedule(p,SCHEDULE_CONTROL,4,2,256)) stop(8);
    platform_perf_clear(p);
    game_timer_t timer; game_timer_init(&timer,now(),hz);
    game_timer_t visual_timer; game_timer_init(&visual_timer,now(),hz);
    uint32_t visual_sample_pending=0;
    uint32_t last_prepared_input=UINT32_MAX,step_debt=0,delayed_until=0,delay_armed=0;
    uint32_t last_prepared_logic=UINT32_MAX,last_prepared_paused=2,last_prepared_status=2;
    uint32_t last_prediction_input=UINT32_MAX;
    frame_pipeline_t pipe;
    pipe.frames=(frame_t){IO_APB_SLAVE_0_INPUT+FRAME_APB_OFFSET};pipe.hz=hz;
    if(frame_init(pipe.frames)) stop(17);
    pipe.pending=0;pipe.retired=0;pipe.serial=0;
    pipe.last_render_work=WIDTH*HEIGHT;pipe.prepared=0;pipe.have_prepared=0;
    uint32_t press_latched=0,release_latched=0,held=0,last_logic_time=now();
    uint32_t logic_cost=0,spawn_cost=0,collision_cost=0;
    volatile uint32_t *log_header=(volatile uint32_t *)LOG_BASE;
    log_header[0]=0x46524d37u; log_header[1]=sizeof(frame_record_t); log_header[2]=LOG_COUNT; log_header[3]=0;
    log_header[4]=hz; log_header[5]=WIDTH; log_header[6]=HEIGHT; log_header[7]=read_display(d,DISPLAY_REG_CLOCK_HZ);
    volatile uint32_t *input_log=(volatile uint32_t *)INPUT_LOG;
    input_log[0]=0x494e5035u; input_log[1]=GAME_REPLAY_SEED; input_log[2]=INPUT_CAPACITY;
    input_log[3]=0; input_log[4]=0; input_log[5]=GAME_HZ;
    uint32_t input_records=0;
    gamepad_serial_t serial_input;
    /* The bare-metal image has no libc. Keep initialization as stores even
     * when LTO combines this stack object's field initializers. */
    for(unsigned k=0;k<sizeof(serial_input);k++)
        ((volatile uint8_t *)&serial_input)[k]=0;
    uint32_t serial_poll_time=now();
    hud.objects=STRESS_COUNT;
    for(unsigned k=0;k<16384;k++) ((volatile uint32_t *)CONTENTION)[k]=k;
    for(;;) {
        service_frame(&pipe);
        uint32_t time=now();
        platform_input_t input; platform_input(p,&input);
        if(!stress) {
            if((uint32_t)(time-serial_poll_time)>=hz/GAMEPAD_SERIAL_POLL_HZ) {
                serial_poll_time=time;
                /* Occupancy is sampled once. uart_read is called only for
                 * bytes already present; new arrivals wait for the next poll. */
                unsigned available=uart_readOccupancy(SYSTEM_UART_0_IO_CTRL);
                if(available>SYSTEM_UART_0_IO_PARAMETER_RX_FIFO_DEPTH)
                    available=SYSTEM_UART_0_IO_PARAMETER_RX_FIFO_DEPTH;
                for(unsigned i=0;i<available;i++)
                    gamepad_serial_feed(&serial_input,(uint8_t)uart_read(SYSTEM_UART_0_IO_CTRL),
                        GAME_LEFT|GAME_RIGHT|GAME_UP|GAME_DOWN|GAME_SLOW|GAME_SHOOT,
                        GAME_SKILL|GAME_PAUSE|GAME_RESTART);
            }
            gamepad_serial_input(&serial_input,&input);
        }
        held=input.held; press_latched|=input.pressed; release_latched|=input.released;
        step_debt+=game_timer_due(&timer,time,0);
        if(visual_kind==FRAME_INTERPOLATED && game_timer_due(&visual_timer,time,0)) visual_sample_pending=1;
        if(INJECT_KIND==1 && step_debt && !delay_armed) { delayed_until=time+INJECT_TICKS; delay_armed=1; }
        /* A late producer may yield one idle rendering opportunity before
         * catching up. Never defer authoritative work behind a busy renderer. */
        uint32_t predict_opportunity=visual_kind==FRAME_PREDICTED && !stress &&
            !pipe.pending && !pipe.have_prepared && step_debt && history.valid==2 &&
            !game.paused && game.status==GAME_PLAYING &&
            last_prediction_input!=game.input_tick && time-last_logic_time<=2u*(hz/GAME_HZ) &&
            frame_budget_fits(&budget,pipe.last_render_work,hz/GAME_HZ);
        /* Interpolation experiment: produce snapshots at 30 Hz by running two
         * unchanged 1/60 s steps; independently sample those snapshots at 60 Hz. */
        uint32_t logic_ready=visual_kind!=FRAME_INTERPOLATED || step_debt>=2 || game.paused ||
            game.status!=GAME_PLAYING || (press_latched&(GAME_PAUSE|GAME_RESTART));
        if(step_debt && logic_ready && !predict_opportunity && (!delay_armed || (int32_t)(time-delayed_until)>=0)) {
            delay_armed=0;
            while(step_debt) {
                service_frame(&pipe);
                uint32_t keys=stress ? game_demo_input(game.input_tick) : held;
                uint32_t presses=stress ? keys&~game.previous_input : press_latched;
                uint32_t releases=stress ? game.previous_input&~keys : release_latched;
                if(input_records<INPUT_CAPACITY) {
                    unsigned offset=16+input_records*4u;
                    input_log[offset]=input_records; input_log[offset+1]=keys;
                    input_log[offset+2]=presses; input_log[offset+3]=releases;
                    __asm__ volatile("fence rw,rw" ::: "memory"); input_log[3]=++input_records;
                } else input_log[4]=1; /* Stop recording, never silently truncate a replay. */
                unsigned was_paused=game.paused;
                game_cost_t cost; game_step_events(&game,keys,presses,now,&cost);
                if(GAME_PARTICLE_COUNT) {
                    uint32_t population_begin=now(); maintain_particles(GAME_PARTICLE_COUNT);
                    uint32_t population_ticks=now()-population_begin;
                    cost.spawn+=population_ticks; cost.total+=population_ticks;
                }
#ifdef SIMULATION
                /* Test observer only; real input, timers, debounce and loop are unchanged. */
                volatile uint32_t *trace=(volatile uint32_t *)(0xd00000u+(input_records-1u)*32u);
                trace[0]=keys; trace[1]=presses; trace[2]=game.input_tick; trace[3]=game.logic_tick;
                trace[4]=game.paused; trace[5]=(uint32_t)game.player_x; trace[6]=game_hash(&game);
                trace[7]=game.spawned;
                publish_data();
                *(volatile uint32_t *)0xd10000u=input_records;
#endif
                logic_cost+=cost.total; spawn_cost+=cost.spawn; collision_cost+=cost.collision;
                if(!stress && visual_kind==FRAME_PREDICTED) game_visual_capture(&history,&game);
                press_latched=0; release_latched=0; step_debt--; last_logic_time=now();
                if(was_paused!=game.paused || (presses&GAME_RESTART)) {
                    /* Pause/resume/restart starts a new wall-clock interval. */
                    step_debt=0; game_timer_due(&timer,last_logic_time,1);
                    game_timer_due(&visual_timer,last_logic_time,1); visual_sample_pending=0;
                    history.valid=0;
                }
            }
            if(!stress && visual_kind==FRAME_INTERPOLATED) game_visual_capture(&history,&game);
        }
        service_frame(&pipe);
        uint32_t state_changed=stress ? game.input_tick!=last_prepared_input :
            game.logic_tick!=last_prepared_logic || game.paused!=last_prepared_paused || game.status!=last_prepared_status;
        uint32_t interpolation_sample=visual_kind==FRAME_INTERPOLATED && visual_sample_pending &&
            history.valid==2 && !game.paused && game.status==GAME_PLAYING;
        if(!pipe.have_prepared && pipe.pending<2 && (state_changed || interpolation_sample || (visual_kind==FRAME_PREDICTED && step_debt))) {
            visual_sample_pending=0;
            pipe.prepared=pipe.serial&1u;
            engine_scene_t *s=&scenes[pipe.prepared]; frame_record_t *r=&records[pipe.prepared];
            clear_record(r);
            engine_asset_t *a=(engine_asset_t *)(uintptr_t)s->assets;
            engine_instance_t *v=(engine_instance_t *)(uintptr_t)s->instances;
            uint32_t begin=now();
            int n=stress ? (int)stress_export(v,game.input_tick) : game_export(&game,a,v,GAME_INSTANCE_CAPACITY,RENDER_SCALE);
            if(n<0) stop(13);
            unsigned mode_index=(unsigned)n-1u;
            hud.objects=stress ? STRESS_COUNT : game.count;
            r->objects=hud.objects; r->bullet_density=game.bullet_density;
            n=game_hud_export(&hud,v,(uint32_t)n,RUNTIME_INSTANCE_CAPACITY,RENDER_SCALE);
            if(n<0) stop(13);
            uint32_t phase_begin=now(); r->export_ticks=phase_begin-begin;
            r->kind=stress ? FRAME_STRESS : FRAME_NATIVE;
            uint32_t elapsed=begin-last_logic_time;
            uint32_t history_steps=history.valid==2 ? history.current->logic_tick-history.previous->logic_tick : 1u;
            uint32_t span=visual_kind==FRAME_INTERPOLATED && history_steps==2 ? 2u : 1u;
            uint64_t phase=((uint64_t)elapsed*GAME_HZ*65536u)/((uint64_t)hz*span);
            uint32_t fraction=phase>65536u ? 65536u : (uint32_t)phase;
            /* Native tiled frames obtain the same area estimate during
             * clipping/binning, without walking the instance table twice. */
            uint32_t work=(!RENDER_TILED || visual_kind!=FRAME_NATIVE) ? work_size(a,v,(uint32_t)n) : 0;
            uint32_t period=hz/GAME_HZ;
            uint32_t can_interpolate=visual_kind==FRAME_INTERPOLATED && elapsed<=period*span;
            // At most one extra frame while the producer is <= one step late.
            // Position extrapolation itself is capped at one known step.
            uint32_t can_predict=visual_kind==FRAME_PREDICTED && step_debt && elapsed<=period*2u &&
                last_prediction_input!=game.input_tick && frame_budget_fits(&budget,work,period);
            if(predict_opportunity) last_prediction_input=game.input_tick;
            if(!stress && history.valid==2 && (can_interpolate || can_predict)) {
                /* Consume the attempt even when no eligible shot is visible,
                 * so a no-op prediction cannot starve the next logic step. */
                if(can_predict) last_prediction_input=game.input_tick;
                game_visual_stats_t stats;
                if(game_visual_apply(&history,&game,a,v,(uint32_t)n,visual_kind,fraction,RENDER_SCALE,&stats)==0 && stats.changed) {
                    r->kind=visual_kind; r->visual_objects=stats.changed; r->visual_max_error_q8=stats.max_error_q8;
                    if(r->kind==FRAME_PREDICTED) last_prediction_input=game.input_tick;
                    v[mode_index].asset=(uint16_t)(GAME_ASSET_MODE_NATIVE+visual_kind);
                    work=work_size(a,v,(uint32_t)n);
                }
            }
            // Never publish another native frame of the same sampled state merely
            // because the display can refresh faster than state production.
            if(!state_changed && r->kind==FRAME_NATIVE) continue;
            s->instance_count=(uint32_t)n;
            uint32_t bins_begin=now(); r->visual_work_ticks=bins_begin-phase_begin;
            if(RENDER_TILED) {
                int built=engine_build_tiles(a,s->asset_count,v,(uint32_t)n,WIDTH,HEIGHT,
                    (engine_tile_t *)(uintptr_t)s->tile_headers,TILES,(uint32_t *)(uintptr_t)s->tile_refs,
                    REFS,scratch,SCRATCH_WORDS,&s->ref_count,&work,0,0);
                if(built && built!=-4) stop(14);
                s->tiled=built==0;
                if(built) work=work_size(a,v,(uint32_t)n);
            } else { s->tiled=0; s->ref_count=0; }
            r->binning_ticks=now()-bins_begin;
            r->logical_frame=stress ? game.input_tick : game.logic_tick; r->instances=(uint32_t)n; r->references=s->ref_count;
            r->work=work; r->logic_ticks=logic_cost; r->spawn_ticks=spawn_cost; r->collision_ticks=collision_cost;
            r->build_ticks=now()-begin; r->deadline_ticks=hz/GAME_HZ;
            r->estimate_ticks=frame_budget_predict(&budget,r->work);
            logic_cost=0; spawn_cost=0; collision_cost=0;
            last_prepared_input=game.input_tick; last_prepared_logic=game.logic_tick;
            last_prepared_paused=game.paused; last_prepared_status=game.status;
            uint32_t flush_begin=now(); publish_data();
            r->flush_ticks=now()-flush_begin;
            pipe.have_prepared=1;
        }
        service_frame(&pipe);
    }
}
