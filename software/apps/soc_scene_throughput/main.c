/* Fixed native scenes, continuous rendering with 720p scanout still active.
 * Scene construction and full pixel verification are outside timed intervals.
 * Results live at 0xa00000 for JTAG readback; no UART timing dependency. */
#include <stdint.h>
#include "bsp.h"
#include "clint.h"
#include "vexriscv.h"
#include "display.h"
#include "game_scene.h"
#include "platform.h"
#include "software_render.h"
#define W 1280u
#define H 720u
#define FRONT 0x200000u
#define BACK 0x400000u
#define EXPECTED 0x600000u
#define TEXTURES 0x800000u
#define TABLE 0x810000u
#define TILES (((W+31u)/32u)*((H+31u)/32u))
#define RUNS 32u
typedef struct {
    uint32_t count,overlap,build_ticks,ref_count,cold_ticks,total_ticks,min_ticks,max_ticks;
    uint32_t mismatch_pixels,underflows,read_errors,perf[PERF_COUNT],ticks[RUNS];
} case_result_t;
typedef struct {
    uint32_t magic,version,state,error,clock_hz,runs,completed,width,height;
    case_result_t cases[6];
} report_t;
static volatile report_t *const report=(volatile report_t *)0xa00000u;
static uint32_t scratch[TILES+4096u];
static platform_perf_t before,after;
static uint32_t now(void) {return clint_getTimeLow(SYSTEM_CLINT_CTRL);}
static void flush(void) {
    __asm__ volatile("fence iorw,iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile("fence iorw,iorw" ::: "memory");
}
static void fail(uint32_t code) {report->error=code;report->state=3;flush();for(;;){}}
static void render(engine_t e,engine_scene_t *s) {
    engine_scene_slot_t slot={0};uint32_t token,result;int r;
    if(engine_frame_submit(e,s,&slot,&token)) fail(20);
    do {r=engine_scene_reclaim(e,&slot,&result);} while(r==0);
    if(r!=1 || result) fail(21);
}
int main(void) {
    bsp_init();
    volatile uint32_t *words=(volatile uint32_t *)report;
    for(unsigned i=0;i<sizeof(*report)/4u;i++) words[i]=0;
    report->magic=0x54505246u;report->version=1;report->state=1;
    report->clock_hz=SYSTEM_CLINT_HZ;report->runs=RUNS;report->width=W;report->height=H;flush();
    engine_t e={IO_APB_SLAVE_0_INPUT};display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    platform_t p={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
    if(platform_init(p) || platform_schedule(p,3,4,2,256)) fail(1);
    engine_asset_t *a=(engine_asset_t *)TABLE;
    engine_instance_t *v=(engine_instance_t *)(TABLE+0x400u);
    if(game_assets_init(a,(void *)TEXTURES,TEXTURES,GAME_TEXTURE_CAPACITY,1)<0) fail(2);
    for(unsigned k=GAME_ASSET_BULLET;k<GAME_ASSET_SHOT;k++) {a[k].mode=k-GAME_ASSET_BULLET;a[k].alpha=128;}
    engine_scene_t s={0};s.assets=TABLE;s.asset_count=GAME_ASSET_COUNT;
    s.instances=TABLE+0x400u;s.tile_headers=TABLE+0x9000u;s.tile_refs=TABLE+0xb000u;
    s.tiled=1;s.background=GAME_BACKGROUND;
    s.target.address=FRONT;s.target.width=W;s.target.height=H;s.target.stride=W*2u;
    if(software_render(&s)) fail(3);
    flush();
    if(display_configure(d,FRONT,BACK,0x600000u,W*2u,0)) fail(4);
    while(display_config_poll(d)!=1) {}
    if(engine_set_source_window(e,TEXTURES,TABLE+0x40000u) || engine_cache_configure(e,1,1,1) ||
       engine_cache_policy(e,TEXTURES,TEXTURES+0x4000u,64)) fail(5);
    if(display_acquire_back(d,e,&s.target)) fail(6);
    static const uint32_t counts[3]={64,1000,2048};
    for(unsigned c=0;c<6;c++) {
        uint32_t count=counts[c%3],overlap=c/3;
        volatile case_result_t *r=&report->cases[c];r->count=count;r->overlap=overlap;
        s.instance_count=count;
        for(unsigned i=0;i<count;i++) {
            v[i].x=(int16_t)(overlap ? 576+(int)(i%64u) : (int)((i*37u)%(W+8u))-4);
            v[i].y=(int16_t)(overlap ? 304+(int)((i*7u)%64u) : (int)((i*61u)%(H+8u))-4);
            v[i].asset=(uint16_t)(GAME_ASSET_BULLET+i%4u);v[i].alpha=96;
            v[i].flags=(uint8_t)(i&1u);v[i].draw_order=i;v[i].object_handle=i;
        }
        uint32_t begin=now();
        if(engine_build_tiles(a,GAME_ASSET_COUNT,v,count,W,H,(engine_tile_t *)s.tile_headers,TILES,
            (uint32_t *)s.tile_refs,32768,scratch,sizeof(scratch)/sizeof(*scratch),&s.ref_count,0,0,0)) fail(7);
        r->build_ticks=now()-begin;r->ref_count=s.ref_count;
        s.target.address=EXPECTED;if(software_render(&s)) fail(8);s.target.address=BACK;flush();
        if(engine_cache_configure(e,1,1,1)) fail(9);
        begin=now();render(e,&s);r->cold_ticks=now()-begin;
        flush();
        const uint16_t *expected=(const uint16_t *)EXPECTED,*actual=(const uint16_t *)BACK;
        uint32_t mismatches=0;
        for(unsigned i=0;i<W*H;i++) if(expected[i]!=actual[i]) mismatches++;
        r->mismatch_pixels=mismatches;if(mismatches) fail(10);
        r->min_ticks=0xffffffffu;
        platform_snapshot(p,&before);uint32_t all_begin=now();
        for(unsigned f=0;f<RUNS;f++) {
            begin=now();render(e,&s);uint32_t elapsed=now()-begin;r->ticks[f]=elapsed;
            if(elapsed<r->min_ticks) r->min_ticks=elapsed;
            if(elapsed>r->max_ticks) r->max_ticks=elapsed;
        }
        r->total_ticks=now()-all_begin;platform_snapshot(p,&after);
        for(unsigned i=0;i<PERF_COUNT;i++) r->perf[i]=after.counters[i]-before.counters[i];
        flush();
        mismatches=0;
        for(unsigned i=0;i<W*H;i++) if(expected[i]!=actual[i]) mismatches++;
        r->mismatch_pixels+=mismatches;if(mismatches) fail(12);
        r->underflows=*(volatile uint32_t *)(d.base+DISPLAY_REG_UNDERFLOW_FRAMES);
        r->read_errors=*(volatile uint32_t *)(d.base+DISPLAY_REG_READ_ERRORS);
        if(r->underflows || r->read_errors || r->perf[PERF_ENGINE_R_ERROR] || r->perf[PERF_ENGINE_B_ERROR]) fail(11);
        report->completed=c+1;flush();
    }
    report->state=2;flush();for(;;){}
}
