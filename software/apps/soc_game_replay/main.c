/* Deterministic four-tick integration entry. Accelerated replay is deliberately
 * independent of scanout wall time; this is not a 60 FPS performance claim. */
#include <stdint.h>
#include "bsp.h"
#include "clint.h"
#include "vexriscv.h"
#include "display.h"
#include "game_replay.h"
#include "game_scene.h"

#define WIDTH 320u
#define HEIGHT 180u
#define STRIDE 656u
#define FRONT 0x20000u
#define BACK 0x40000u
#define TEXTURES 0x100000u
#define TABLE_A 0x110000u
#define TABLE_B 0x120000u
#define HASH_MAILBOX 0x130000u
#define TILES 60u
#define REFS 8192u

static game_t game;
static engine_scene_slot_t slots[2];
static uint32_t scratch[TILES+2u*GAME_INSTANCE_CAPACITY];
static uint32_t metrics[4][7];
static uint32_t now(void) { return clint_getTimeLow(SYSTEM_CLINT_CTRL); }
static void fail(unsigned code) {
    bsp_printf("SOC_GAME_FAIL %x\r\n",code);
    for (;;) __asm__ volatile ("nop");
}
static void publish_cpu_data(void) {
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
}
static void wait_render(engine_t e,uint32_t token) {
    uint32_t started=now();
    for (;;) {
        uint32_t result;
        int ready=engine_poll(e,token,&result);
        if (ready<0 || (ready && result)) fail(1);
        if (ready) return;
        if ((uint32_t)(now()-started)>10000000u) fail(2);
    }
}
int main(void) {
    engine_t e={IO_APB_SLAVE_0_INPUT};
    display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    bsp_init(); game_init(&game,GAME_REPLAY_SEED);
    for (unsigned i=0;i<2;i++) {
        engine_asset_t *a=(engine_asset_t *)(uintptr_t)(i ? TABLE_B : TABLE_A);
        if (game_assets_init(a,(void *)TEXTURES,TEXTURES,GAME_TEXTURE_CAPACITY,4)<=0) fail(3);
    }
    publish_cpu_data();
    /* Before scanout starts, initialize the front through the accelerator. */
    uint32_t token;
    if (engine_set_window(e,FRONT,FRONT+HEIGHT*STRIDE) || engine_begin_frame(e) ||
        engine_fill_submit(e,FRONT,WIDTH,HEIGHT,STRIDE,0,&token)) fail(4);
    wait_render(e,token);
    if (display_configure(d,FRONT,BACK,0x60000u,STRIDE,0)) fail(5);
    uint32_t start=now();
    for (;;) {
        int ready=display_config_poll(d);
        if (ready<0 || (uint32_t)(now()-start)>10000000u) fail(6);
        if (ready) break;
    }
    if (engine_set_source_window(e,TEXTURES,HASH_MAILBOX) || engine_cache_configure(e,1,1,1)) fail(7);
    for (unsigned frame=0;frame<4;frame++) {
        unsigned index=frame&1u;
        uint32_t table=index ? TABLE_B : TABLE_A;
        engine_scene_t scene;
        game_cost_t cost;
        game_step(&game,game_demo_input(frame),now,&cost);
        metrics[frame][0]=cost.total; metrics[frame][1]=cost.spawn; metrics[frame][2]=cost.collision;
        /* Reclaim before reusing any descriptor or reference allocation. */
        uint32_t result;
        if (engine_scene_reclaim(e,&slots[index],&result)!=1 || result) fail(8);
        start=now();
        engine_asset_t *assets=(engine_asset_t *)(uintptr_t)table;
        engine_instance_t *instances=(engine_instance_t *)(uintptr_t)(table+0x400u);
        int count=game_export(&game,assets,instances,GAME_INSTANCE_CAPACITY,4);
        if (count<0) fail(9);
        scene.assets=table; scene.asset_count=GAME_ASSET_COUNT;
        scene.instances=table+0x400u; scene.instance_count=(uint32_t)count;
        scene.tile_headers=table+0x5000u; scene.tile_refs=table+0x6000u;
        scene.background=GAME_BACKGROUND; scene.preserve=0;
        int built=engine_build_tiles(assets,GAME_ASSET_COUNT,instances,(uint32_t)count,WIDTH,HEIGHT,
            (engine_tile_t *)(uintptr_t)scene.tile_headers,TILES,
            (uint32_t *)(uintptr_t)scene.tile_refs,REFS,scratch,sizeof(scratch)/sizeof(*scratch),&scene.ref_count,0,0,0);
        if (built && built!=-4) fail(10);
        scene.tiled=(built==0);
        metrics[frame][3]=now()-start;
        metrics[frame][5]=(uint32_t)count; metrics[frame][6]=scene.ref_count;
        *(volatile uint32_t *)(HASH_MAILBOX+frame*4u)=game_hash(&game);
        publish_cpu_data();
        start=now();
        for (;;) {
            int ready=display_acquire_back(d,e,&scene.target);
            if (ready && ready!=-1) fail(11);
            if (!ready) break;
            if ((uint32_t)(now()-start)>10000000u) fail(12);
        }
        if (scene.target.width!=WIDTH || scene.target.height!=HEIGHT || scene.target.stride!=STRIDE) fail(13);
        start=now();
        if (engine_frame_submit(e,&scene,&slots[index],&token)) fail(14);
        metrics[frame][4]=now()-start;
        wait_render(e,token);
        if (engine_scene_reclaim(e,&slots[index],&result)!=1 || result) fail(15);
        start=now();
        for (;;) {
            int submitted=display_publish(d,e,token,game.logic_tick);
            if (!submitted) break;
            if (submitted!=-1 || (uint32_t)(now()-start)>10000000u) fail(16);
        }
        start=now();
        display_presentation_t shown;
        for (;;) {
            int ready=display_poll(d,token,&shown);
            if (ready<0 || (uint32_t)(now()-start)>10000000u) fail(17);
            if (ready) break;
        }
        if (shown.frame_id!=game.logic_tick || shown.presented_time<=shown.accepted_time) fail(18);
    }
    for (unsigned i=0;i<4;i++) {
        /* frame, logic, spawn, movement+collision, export+bins, submit, instances, refs */
        bsp_printf("GAME_METRICS %x %x %x %x %x %x %x %x\r\n",i+1,
            metrics[i][0],metrics[i][1],metrics[i][2],metrics[i][3],metrics[i][4],metrics[i][5],metrics[i][6]);
    }
    bsp_printf("SOC_GAME_PASS\r\n");
    for (;;) __asm__ volatile ("nop");
}
