/* Paired scene production: identical frozen game, destination and cache start.
 * Mode bit 0 starts one concurrent render; bit 1 uses DDR scratch instead of
 * APB scratch. Scanout remains active. No game step or pixel check is timed. */
#include <stdint.h>
#include "bsp.h"
#include "clint.h"
#include "vexriscv.h"
#include "display.h"
#include "game_scene.h"
#include "platform.h"
#define W 1280u
#define H 720u
#define FRONT 0x200000u
#define BACK 0x400000u
#define TEXTURES 0x800000u
#define TABLE_A 0x810000u
#define TABLE_B 0x850000u
#define TILES (((W+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE)*((H+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE))
#define SCRATCH_WORDS (TILES+2u*GAME_INSTANCE_CAPACITY)
#define REPEATS 12u
#define CASES (4u*4u*REPEATS)
typedef struct {uint32_t objects,mode,repeat,state_hash,instances,refs,export_ticks,bin_ticks,total_ticks,busy_ticks,cpu_ar_wait,cpu_aw_wait,output_hash,errors;} record_t;
typedef struct {uint32_t magic,version,state,error,hz,repeats,completed,count;record_t records[CASES];} report_t;
static volatile report_t *const report=(volatile report_t *)0xa00000u;
static game_t game;
static platform_perf_t before,after;
static uint32_t now(void) {return clint_getTimeLow(SYSTEM_CLINT_CTRL);}
static void flush(void) {__asm__ volatile("fence iorw,iorw" ::: "memory");data_cache_invalidate_all();__asm__ volatile("fence iorw,iorw" ::: "memory");}
static void fail(uint32_t code) {report->error=code;report->state=3;flush();for(;;){}}
static uint32_t bytes_hash(uint32_t h,const void *data,uint32_t size) {
    const uint8_t *p=data;for(uint32_t i=0;i<size;i++) h=(h^p[i])*16777619u;return h;
}
static uint32_t output_hash(const engine_scene_t *s) {
    uint32_t h=bytes_hash(2166136261u,(const void *)s->instances,s->instance_count*sizeof(engine_instance_t));
    h=bytes_hash(h,(const void *)s->tile_headers,TILES*sizeof(engine_tile_t));
    return bytes_hash(h,(const void *)s->tile_refs,s->ref_count*4u);
}
static void prepare(engine_scene_t *s,uint32_t table) {
    s->assets=TABLE_A;s->asset_count=GAME_ASSET_COUNT;s->instances=table+0x400u;
    s->tile_headers=table+0x9000u;s->tile_refs=table+0xc000u;
    s->background=GAME_BACKGROUND;s->tiled=1;
    s->target.address=BACK;s->target.width=W;s->target.height=H;s->target.stride=W*2u;
    volatile uint32_t *words=(volatile uint32_t *)s->instances;
    for(unsigned i=0;i<GAME_INSTANCE_CAPACITY*sizeof(engine_instance_t)/4u;i++)words[i]=0;
}
static void build(engine_scene_t *s,uint32_t *scratch,uint32_t *export_ticks,uint32_t *bin_ticks) {
    uint32_t begin=now();
    int n=game_export(&game,(const engine_asset_t *)s->assets,(engine_instance_t *)s->instances,GAME_INSTANCE_CAPACITY,1);
    uint32_t middle=now();if(n<0) fail(5);s->instance_count=(uint32_t)n;
    uint32_t work;
    if(engine_build_tiles((const engine_asset_t *)s->assets,GAME_ASSET_COUNT,(const engine_instance_t *)s->instances,
        (uint32_t)n,W,H,(engine_tile_t *)s->tile_headers,TILES,(uint32_t *)s->tile_refs,32768,
        scratch,SCRATCH_WORDS,&s->ref_count,&work,0,0)) fail(6);
    *export_ticks=middle-begin;*bin_ticks=now()-middle;
}
int main(void) {
    bsp_init();volatile uint32_t *z=(volatile uint32_t *)report;
    for(unsigned i=0;i<sizeof(*report)/4u;i++)z[i]=0;
    report->magic=0x50524631u;report->version=1;report->state=1;report->hz=SYSTEM_CLINT_HZ;
    report->repeats=REPEATS;report->count=CASES;
    engine_t e={IO_APB_SLAVE_0_INPUT};display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    platform_t p={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
    if(platform_init(p)||platform_schedule(p,3,4,2,256))fail(1);
    if(game_assets_init((engine_asset_t *)TABLE_A,(void *)TEXTURES,TEXTURES,GAME_TEXTURE_CAPACITY,1)<0)fail(2);
    uint32_t token,result;int done;
    if(engine_set_window(e,FRONT,FRONT+W*H*2u)||engine_begin_frame(e)||engine_fill_submit(e,FRONT,W,H,W*2u,GAME_BACKGROUND,&token))fail(3);
    do{done=engine_poll(e,token,&result);}while(done==0);if(done<0||result)fail(3);
    if(display_configure(d,FRONT,BACK,W*2u,0))fail(4);
    while(display_config_poll(d)!=1){}
    if(engine_set_source_window(e,TEXTURES,TABLE_B+0x40000u)||engine_cache_configure(e,1,1,1)||engine_cache_policy(e,TEXTURES,TEXTURES+0x4000u,64))fail(4);
    engine_scene_t active={0},next={0};prepare(&active,TABLE_A);prepare(&next,TABLE_B);
    if(display_acquire_back(d,e,&active.target))fail(4);
    static const uint32_t counts[4]={64,1000,1800,2048};
    uint32_t *apb=(uint32_t *)(IO_APB_SLAVE_0_INPUT+PLATFORM_LAYOUT_SCRATCH_APB_OFFSET);
    uint32_t *ddr=(uint32_t *)0x900000u;
    for(unsigned c=0;c<4;c++) {
        game_init(&game,0x1352839u);game.god_mode=1;
        for(unsigned i=0;i<counts[c];i++)
            if(game_spawn(&game,((int)(i*37u%1000u)-20)*GAME_Q,((int)(i*61u%760u)-20)*GAME_Q,
                0,0,600,GAME_ENEMY,i%4u,GAME_LINEAR)==GAME_INVALID_HANDLE)fail(7);
        uint32_t state=game_hash(&game),ex,bn;build(&active,apb,&ex,&bn);flush();
        uint32_t expected=output_hash(&active);
        /* Alternate modes every repeat, rather than measuring all idle first. */
        for(unsigned rep=0;rep<REPEATS;rep++) for(unsigned m=0;m<4;m++) {
            unsigned mode=(m+rep)%4u;engine_scene_slot_t slot={0};flush();
            platform_snapshot(p,&before);
            if((mode&1u)&&engine_frame_submit(e,&active,&slot,&token))fail(8);
            uint32_t start=now();build(&next,mode&2u ? ddr : apb,&ex,&bn);uint32_t total=now()-start;
            platform_snapshot(p,&after);
            if(mode&1u){do{done=engine_scene_reclaim(e,&slot,&result);}while(done==0);if(done<0||result)fail(9);}
            flush();uint32_t hash=output_hash(&next);
            if(hash!=expected||game_hash(&game)!=state)fail(10);
            volatile record_t *r=&report->records[report->completed];
            r->objects=counts[c];r->mode=mode;r->repeat=rep;r->state_hash=state;r->instances=next.instance_count;r->refs=next.ref_count;
            r->export_ticks=ex;r->bin_ticks=bn;r->total_ticks=total;
            r->busy_ticks=after.counters[PERF_RENDER_BUSY]-before.counters[PERF_RENDER_BUSY];
            r->cpu_ar_wait=after.counters[PERF_CPU_AR_WAIT]-before.counters[PERF_CPU_AR_WAIT];
            r->cpu_aw_wait=after.counters[PERF_CPU_AW_WAIT]-before.counters[PERF_CPU_AW_WAIT];r->output_hash=hash;
            r->errors=after.counters[PERF_ENGINE_R_ERROR]|after.counters[PERF_ENGINE_B_ERROR]|
                *(volatile uint32_t *)(d.base+DISPLAY_REG_UNDERFLOW_FRAMES)|*(volatile uint32_t *)(d.base+DISPLAY_REG_READ_ERRORS);
            if(r->errors)fail(11);
            report->completed++;flush();
        }
    }
    report->state=2;flush();for(;;){}
}
