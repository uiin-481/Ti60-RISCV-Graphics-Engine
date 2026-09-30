/* 仅用于Sapphire RTL仿真的固定内存图，不可直接用于未确认地址图的开发板。 */
#include <stdint.h>
#include "bsp.h"
#include "vexriscv.h"
#include "engine.h"

#define TEST_BASE 0x00008000u
#define TEST_BYTES 4096u
#define DESTINATION (TEST_BASE + 18u)
#define WIDTH 35u
#define HEIGHT 7u
#define STRIDE 96u
#define SENTINEL 0xa55au
#define COLOR 0x39e7u

static void fail(unsigned code)
{
    bsp_printf("SOC_FILL_FAIL code=%x\r\n", code);
    for (;;) __asm__ volatile ("nop");
}

static void invalidate(void)
{
    /* 编译器与总线顺序屏障包围BSP提供的缓存失效指令。 */
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
}

int main(void)
{
    volatile uint16_t *pixels = (volatile uint16_t *)TEST_BASE;
    engine_t engine = {IO_APB_SLAVE_0_INPUT};
    uint32_t token = 0, result = 0;
    bsp_init();
    for (unsigned i = 0; i < TEST_BYTES / 2; ++i) pixels[i] = SENTINEL;
    invalidate();
    /* 先读目的区，使硬件写入前确实存在CPU缓存副本。 */
    for (unsigned i = 0; i < TEST_BYTES / 2; ++i)
        if (pixels[i] != SENTINEL) fail(1);
    if (engine_set_window(engine, TEST_BASE, TEST_BASE + TEST_BYTES)) fail(2);
    if (engine_fill_submit(engine, DESTINATION, WIDTH, HEIGHT, STRIDE, COLOR, &token)) fail(3);
    /* 填充在后台进行时，CPU向独立区域写入，制造真实AXI写竞争。 */
    volatile uint16_t *concurrent = (volatile uint16_t *)0x00009012u;
    for (unsigned i = 0; i < 64; ++i) concurrent[i] = (uint16_t)(0x6200u + i);
    unsigned wait;
    for (wait = 0; wait < 100000; ++wait) {
        int state = engine_poll(engine, token, &result);
        if (state < 0) fail(4);
        if (state == 1) break;
    }
    if (wait == 100000 || result != ENGINE_RESULT_OK) fail(5);
    invalidate();
    for (unsigned i = 0; i < 64; ++i)
        if (concurrent[i] != (uint16_t)(0x6200u + i)) fail(0x2000 + i);
    for (unsigned i = 0; i < TEST_BYTES / 2; ++i) {
        unsigned offset = 2 * i;
        unsigned inside = offset >= 18 && (offset - 18) / STRIDE < HEIGHT &&
                          (offset - 18) % STRIDE < WIDTH * 2;
        if (pixels[i] != (inside ? COLOR : SENTINEL)) fail(0x1000 + i);
    }
    bsp_printf("SOC_FILL_PASS token=%x\r\n", token);
    for (;;) __asm__ volatile ("nop");
}
