/* Same CPU, scene, memory layout and display for both renderers.
 * Render timing includes CPU cache publication / accelerator completion.
 * Serial output and correctness capture are outside measured intervals. */
#include <stdint.h>
#include "bsp.h"
#include "clint.h"
#include "vexriscv.h"
#include "display.h"
#include "game_scene.h"
#include "software_render.h"
#ifndef SIMULATION
#include "benchmark_screen.h"
#endif
#ifndef RENDER_SCALE
#define RENDER_SCALE 1u
#endif
#define W (1280u/RENDER_SCALE)
#define H (720u/RENDER_SCALE)
#define FRONT 0x200000u
#define BACK 0x400000u
#define TEXTURES 0x800000u
#define TABLE 0x810000u
#define N 64u
#define TILES (((W+31u)/32u)*((H+31u)/32u))
#ifdef SIMULATION
#define RUNS 4u
#else
#define RUNS 32u
typedef struct {
    uint32_t magic,version,state,error,hz,runs,width,height,mismatches,underflows,read_errors,screen_address;
    uint32_t render_ticks[2][RUNS],present_ticks[2][RUNS];
    uint64_t shown[2][RUNS];
} benchmark_report_t;
static volatile benchmark_report_t *const report=(volatile benchmark_report_t *)0xa00000u;
#endif
static uint32_t scratch[TILES+2u*N];
static uint32_t ticks[2][RUNS],frame_ticks[2][RUNS];
static uint64_t presented[2][RUNS];
static uint32_t now(void) { return clint_getTimeLow(SYSTEM_CLINT_CTRL); }
static void flush(void) {
    __asm__ volatile("fence iorw,iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile("fence iorw,iorw" ::: "memory");
}
static void fail(unsigned code) {
#ifndef SIMULATION
    report->error=code;report->state=3;flush();
#endif
    bsp_printf("BENCH_FAIL %x\r\n",code); for(;;){}
}
static void wait_render(engine_t e,uint32_t token) {
    for(;;) { uint32_t result; int r=engine_poll(e,token,&result); if(r<0 || (r && result)) fail(1); if(r) return; }
}
int main(void) {
    engine_t e={IO_APB_SLAVE_0_INPUT}; display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    bsp_init();
#ifndef SIMULATION
    volatile uint32_t *zero=(volatile uint32_t *)report;
    for(unsigned i=0;i<sizeof(*report)/4u;i++)zero[i]=0;
    report->magic=0x42454e32u;report->version=1;report->state=1;
    report->hz=SYSTEM_CLINT_HZ;report->runs=RUNS;report->width=W;report->height=H;flush();
#endif
    engine_asset_t *a=(engine_asset_t *)TABLE;
    engine_instance_t *v=(engine_instance_t *)(TABLE+0x400u);
    if(game_assets_init(a,(void *)TEXTURES,TEXTURES,GAME_TEXTURE_CAPACITY,RENDER_SCALE)<0) fail(2);
    /* Cover all four modes, clipping, layer overlap, and instance alpha. */
    for(unsigned k=GAME_ASSET_BULLET;k<GAME_ASSET_SHOT;k++) {a[k].mode=k-GAME_ASSET_BULLET;a[k].alpha=128;}
    engine_scene_t s={0}; s.assets=TABLE;s.asset_count=GAME_ASSET_COUNT;
    s.instances=TABLE+0x400u;s.instance_count=N;s.background=GAME_BACKGROUND;
    s.tile_headers=TABLE+0x5000u;s.tile_refs=TABLE+0x8000u;s.tiled=1;
    s.target.address=FRONT;s.target.width=W;s.target.height=H;s.target.stride=W*2u;
    s.instance_count=0; if(software_render(&s)) fail(3); s.instance_count=N; flush();
    if(display_configure(d,FRONT,BACK,W*2u,0)) fail(4);
    while(display_config_poll(d)!=1) {}
    if(engine_set_source_window(e,TEXTURES,TABLE+0x40000u) || engine_cache_configure(e,1,1,1)) fail(5);
    for(unsigned backend=0;backend<2;backend++) for(unsigned f=0;f<RUNS;f++) {
        for(unsigned i=0;i<N;i++) {
            v[i].x=(int16_t)((int)((i*37u+f*3u)%(W+8u))-4);
            v[i].y=(int16_t)((int)((i*61u+f*2u)%(H+8u))-4);
            v[i].asset=(uint16_t)(GAME_ASSET_BULLET+i%4u);
            v[i].alpha=96;v[i].flags=(uint8_t)(i&1u);v[i].draw_order=i;v[i].object_handle=i;
        }
        int r; do {r=backend ? display_acquire_back(d,e,&s.target) : display_acquire_back_cpu(d,&s.target);} while(r==-1);
        if(r) fail(6);
        uint32_t token=0x80000001u+f,begin=now();
        engine_scene_slot_t slot={0};
        if(backend) {
            if(engine_build_tiles(a,GAME_ASSET_COUNT,v,N,W,H,(engine_tile_t *)s.tile_headers,TILES,
                (uint32_t *)s.tile_refs,32768u,scratch,sizeof(scratch)/sizeof(*scratch),&s.ref_count,0,0,0)) fail(7);
            flush();
            if(engine_frame_submit(e,&s,&slot,&token)) fail(8);
            wait_render(e,token);
            uint32_t result;
            if(engine_scene_reclaim(e,&slot,&result)!=1 || result) fail(9);
        } else { if(software_render(&s)) fail(10); flush(); }
        ticks[backend][f]=now()-begin;
        do {r=backend ? display_publish(d,e,token,1u+backend*RUNS+f) : display_publish_cpu(d,e,token,1u+f);} while(r==-1);
        if(r) fail(11);
        display_presentation_t shown;
        do {r=display_poll(d,token,&shown);} while(r==0);
        if(r<0) fail(12);
        frame_ticks[backend][f]=now()-begin; presented[backend][f]=shown.presented_time;
    }
    for(unsigned b=0;b<2;b++) for(unsigned f=0;f<RUNS;f++)
        bsp_printf("BENCH_METRIC %x %x %x %x %x %x\r\n",b,f,ticks[b][f],frame_ticks[b][f],
                   (uint32_t)(presented[b][f]>>32),(uint32_t)presented[b][f]);
#ifndef SIMULATION
    /* Verify the last timed hardware frame against CPU pixels, outside all
     * render/presentation samples. The visible framebuffer remains untouched. */
    uint32_t rendered=s.target.address;s.target.address=0x600000u;
    if(software_render(&s))fail(16);
    flush();uint32_t mismatches=0;
    for(unsigned i=0;i<W*H;i++)
        if(((const uint16_t *)rendered)[i]!=((const uint16_t *)0x600000u)[i])mismatches++;
    report->mismatches=mismatches;if(mismatches)fail(17);
    for(unsigned b=0;b<2;b++)for(unsigned f=0;f<RUNS;f++) {
        report->render_ticks[b][f]=ticks[b][f];report->present_ticks[b][f]=frame_ticks[b][f];
        report->shown[b][f]=presented[b][f];
    }
    /* Frozen result screen, rendered only after every timed frame completed. */
    uint32_t render10[2],shown10[2];
    for(unsigned b=0;b<2;b++) {
        uint64_t sum=0;for(unsigned f=1;f<RUNS;f++) sum+=ticks[b][f];
        render10[b]=(uint32_t)((uint64_t)(RUNS-1u)*SYSTEM_CLINT_HZ*10u/sum);
        shown10[b]=(uint32_t)((uint64_t)(RUNS-1u)*742500000u/(presented[b][RUNS-1]-presented[b][0]));
    }
    int ready;do {ready=display_acquire_back_cpu(d,&s.target);} while(ready==-1);
    if(ready) fail(13);
    s.instance_count=0;if(software_render(&s)) fail(14);
    benchmark_screen(&s.target,render10,shown10);flush();
    do {ready=display_publish_cpu(d,e,0x80010000u,9);} while(ready==-1);
    if(ready) fail(15);
    display_presentation_t shown;
    do {ready=display_poll(d,0x80010000u,&shown);}while(ready==0);
    if(ready<0)fail(18);
    report->underflows=*(volatile uint32_t *)(d.base+DISPLAY_REG_UNDERFLOW_FRAMES);
    report->read_errors=*(volatile uint32_t *)(d.base+DISPLAY_REG_READ_ERRORS);
    report->screen_address=s.target.address;
    if(report->underflows||report->read_errors)fail(19);
    report->state=2;flush();
#endif
    bsp_printf("BENCH_PASS\r\n");
    for(;;){}
}
