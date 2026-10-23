/* 仿真专用图面与地址图；实际板卡须重新确认地址分配和缓存发布方法。 */
#include <stdint.h>
#include "bsp.h"
#include "vexriscv.h"
#include "display.h"

#define BASE0 0x8000u
#define BASE1 0x9000u
#define BASE2 0xf000u
#define WIDTH 256u
#define HEIGHT 4u
#define STRIDE 544u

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

int main(void) {
    engine_t e={IO_APB_SLAVE_0_INPUT};
    display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    bsp_init();
    volatile uint16_t *front=(volatile uint16_t *)BASE0, *back=(volatile uint16_t *)BASE1;
    volatile uint16_t *source=(volatile uint16_t *)0xa000u;
    for (unsigned i=0;i<HEIGHT*STRIDE/2;i++) front[i]=back[i]=((volatile uint16_t *)BASE2)[i]=0xa55a;
    for (unsigned y=0;y<HEIGHT;y++) for (unsigned x=0;x<WIDTH;x++) {
        front[y*STRIDE/2+x]=0x001f;
        source[y*WIDTH+x]=(uint16_t)(0xf800u|((x+y)&31u));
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
    static const engine_surface_t src={0xa000u,WIDTH,HEIGHT,WIDTH*2};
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
        if (frame==1) {
            if (engine_fill_submit(e,dst.address,WIDTH,HEIGHT,STRIDE,0x07e0,&token)) fail(7);
        } else {
            if (engine_set_source_window(e,0xa000u,0xa000u+WIDTH*HEIGHT*2)) fail(8);
            if (engine_rect_submit(e,ENGINE_OP_COPY,&dst,0,0,&src,0,0,WIDTH,HEIGHT,0,0,255,0,&token)) fail(9);
        }
        wait_render(e,token);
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
    bsp_printf("SOC_DISPLAY_PASS\r\n");
    for (;;) __asm__ volatile ("nop");
}
