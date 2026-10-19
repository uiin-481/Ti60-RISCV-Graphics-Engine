/* 仿真专用图面与地址图；实际板卡须重新确认地址分配和缓存发布方法。 */
#include <stdint.h>
#include "bsp.h"
#include "vexriscv.h"
#include "display.h"
#include "scene.h"
#include "platform_regs.h"
#include "clint.h"

#define BASE0 0x8000u
#define BASE1 0x9000u
#define BASE2 0xf000u
#define WIDTH 256u
#define HEIGHT 4u
#define STRIDE 544u
#define TILES (((WIDTH+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE)*((HEIGHT+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE))

static void fail(unsigned code) {
    bsp_printf("SOC_DISPLAY_FAIL %x\r\n", code);
    for (;;) __asm__ volatile ("nop");
}
static void synchronize(void) {
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
}
static void wait_render(engine_t e, uint32_t token) {
    for (unsigned i=0;i<100000;i++) {
        uint32_t result;
        int ready=engine_poll(e,token,&result);
        if (ready<0 || (ready==1 && result!=ENGINE_RESULT_OK)) fail(0x20);
        if (ready==1) return;
    }
    fail(0x21);
}


static engine_scene_t scenes[2];
static engine_scene_slot_t slots[2];
static uint32_t (*const cursors)[TILES+2]=(void *)(uintptr_t)PLATFORM_LAYOUT_SCRATCH_ADDRESS;
static uint32_t build_cycles[2], submit_cycles[2];
static void prepare_scene(unsigned index, uint32_t capacity) {
    uint32_t table = index ? 0xd000u : 0xb000u;
    engine_asset_t *a = (engine_asset_t *)(uintptr_t)table;
    engine_instance_t *in = (engine_instance_t *)(uintptr_t)(table+0x100u);
    a->address=index ? 0xa000u : 0xc000u; a->stride=WIDTH*2;
    a->width=WIDTH; a->height=HEIGHT; a->key=0; a->mode=ENGINE_ASSET_MODE_COPY;
    a->alpha=255; a->version=1;
    for (unsigned j=0;j<3;j++) a->reserved[j]=0;
    in->x=0; in->y=0; in->asset=0; in->alpha=255; in->flags=0; in->draw_order=0; in->object_handle=index;
    engine_scene_t *s=&scenes[index];
    s->target.address=index ? BASE0 : BASE1; s->target.width=WIDTH; s->target.height=HEIGHT; s->target.stride=STRIDE;
    s->assets=table; s->asset_count=1; s->instances=table+0x100u; s->instance_count=1;
    s->tile_headers=table+0x200u; s->tile_refs=table+0x300u; s->background=0;
    uint32_t started=clint_getTimeLow(SYSTEM_CLINT_CTRL);
    int built=engine_build_tiles(a,1,in,1,WIDTH,HEIGHT,(engine_tile_t *)(uintptr_t)s->tile_headers,TILES,
        (uint32_t *)(uintptr_t)s->tile_refs,capacity,cursors[index],TILES+2,&s->ref_count,0,0,0);
    build_cycles[index]=clint_getTimeLow(SYSTEM_CLINT_CTRL)-started;
    if (built==-4) s->tiled=0;
    else if (built==0 && s->ref_count==TILES) s->tiled=1;
    else fail(0x30);
    synchronize();
}

int main(void) {
    engine_t e={IO_APB_SLAVE_0_INPUT};
    display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    bsp_init();
    volatile uint32_t *workspace=(volatile uint32_t *)(uintptr_t)PLATFORM_LAYOUT_SCRATCH_ADDRESS;
    for(unsigned i=0;i<5120;i++) workspace[i]=0x13579bdfu^(i*0x10203u);
    for(unsigned i=0;i<5120;i++) if(workspace[i]!=(0x13579bdfu^(i*0x10203u))) fail(0x41);

    volatile uint16_t *front=(volatile uint16_t *)BASE0, *back=(volatile uint16_t *)BASE1;
    volatile uint16_t *source=(volatile uint16_t *)0xa000u;
    for (unsigned i=0;i<HEIGHT*STRIDE/2;i++) front[i]=back[i]=((volatile uint16_t *)BASE2)[i]=0xa55a;
    for (unsigned y=0;y<HEIGHT;y++) for (unsigned x=0;x<WIDTH;x++) {
        front[y*STRIDE/2+x]=0x001f;
        source[y*WIDTH+x]=(uint16_t)(0xf800u|((x+y)&31u));
        ((volatile uint16_t *)0xc000u)[y*WIDTH+x]=0x07e0;
    }
    synchronize();
    if (display_configure(d,BASE0,BASE0,BASE2,STRIDE,100)!=-2) fail(1);
    if (display_configure(d,BASE0,BASE1,BASE2,STRIDE,100)) fail(2);
    unsigned i;
    for (i=0;i<100000;i++) {
        int ready=display_config_poll(d);
        if (ready<0) fail(3);
        if (ready==1) break;
    }
    if (i==100000 || display_configure(d,BASE0,BASE1,BASE2,STRIDE,100)!=-2) fail(4);
    if (engine_set_source_window(e,0xa000u,0xe000u)) fail(0x31);
    prepare_scene(0,0); /* Insufficient reference space selects a whole direct frame. */
    uint64_t last_presented=0;
    for (unsigned frame=1;frame<=2;frame++) {
        engine_surface_t dst;
        for (i=0;i<100000;i++) {
            int acquired=display_acquire_back(d,e,&dst);
            if (acquired==0) break;
            if (acquired!=-1) fail(5);
        }
        if (i==100000 || dst.address!=(frame==1 ? BASE1 : BASE2) ||
            dst.width!=WIDTH || dst.height!=HEIGHT || dst.stride!=STRIDE) fail(6);
        uint32_t token;
        engine_scene_t *scene=&scenes[frame-1];
        scene->target.address=dst.address; scene->target.width=dst.width;
        scene->target.height=dst.height; scene->target.stride=dst.stride;
        uint32_t submitted=clint_getTimeLow(SYSTEM_CLINT_CTRL);
        if (engine_frame_submit(e,scene,&slots[frame-1],&token)) fail(0x32);
        submit_cycles[frame-1]=clint_getTimeLow(SYSTEM_CLINT_CTRL)-submitted;
        uint32_t unused;
        if (engine_scene_submit(e,scene,&slots[frame-1],&unused)!=-1) fail(0x33);
        if (frame==1) prepare_scene(1,TILES); /* CPU builds B while immutable A is owned by Engine. */
        wait_render(e,token);
        uint32_t result;
        if (engine_scene_reclaim(e,&slots[frame-1],&result)!=1 || result || slots[frame-1].in_flight) fail(0x34);
        if (display_publish(d,e,token-1,300+frame)!=-2) fail(0x35);
        synchronize();
        for (i=0;i<100000;i++) {
            int submitted=display_publish(d,e,token,100+frame);
            if (!submitted) break;
            if (submitted!=-1) fail(10);
        }
        if (i==100000) fail(11);
        display_presentation_t presentation;
        for (i=0;i<100000;i++) {
            int shown=display_poll(d,token,&presentation);
            if (shown<0) fail(12);
            if (shown==1) break;
        }
        if (i==100000 || presentation.frame_id!=100+frame ||
            presentation.clock_hz!=74250000u || presentation.presented_time<=presentation.accepted_time ||
            presentation.presented_time<=last_presented) fail(13);
        last_presented=presentation.presented_time;
        if (display_publish(d,e,token,200+frame)!=-2) fail(14);
    }
    /* Hex fields: build A/B, submit A/B, references in B. */
    bsp_printf("SCENE_METRICS %x %x %x %x %x\r\n",
        build_cycles[0],build_cycles[1],submit_cycles[0],submit_cycles[1],scenes[1].ref_count);
    bsp_printf("SOC_DISPLAY_PASS\r\n");
    for (;;) __asm__ volatile ("nop");
}
