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
    bsp_printf("SOC_RENDER_FAIL code=%x\r\n", code);
    for (;;) __asm__ volatile ("nop");
}

static void invalidate(void)
{
    /* 编译器与总线顺序屏障包围BSP提供的缓存失效指令。 */
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
}

static void wait_for(engine_t engine, uint32_t token)
{
    uint32_t result;
    for (unsigned i = 0; i < 100000; ++i) {
        int state = engine_poll(engine, token, &result);
        if (state < 0) fail(0x3000);
        if (state == 1) {
            if (result != ENGINE_RESULT_OK) fail(0x3100 + result);
            return;
        }
    }
    fail(0x3200);
}

static uint16_t source_pixel(unsigned x, unsigned y)
{
    return (uint16_t)(0x5800u ^ (y * 64u + x));
}

static uint16_t clipped_pixel(unsigned x, unsigned y)
{
    return x < 32 && y < 8 ? source_pixel(x + 5, y + 2) : SENTINEL;
}

static void check_copy(unsigned moved)
{
    volatile uint16_t *area = (volatile uint16_t *)0xb000u;
    for (unsigned i = 0; i < 2048; ++i) {
        unsigned offset = i * 2;
        uint16_t wanted = SENTINEL;
        if (offset >= 6) {
            unsigned x = ((offset - 6) % 120) / 2, y = (offset - 6) / 120;
            if (x < 48 && y < 12) {
                wanted = moved && x >= 3 && x < 35 && y >= 1 && y < 9 ?
                         clipped_pixel(x - 3, y - 1) : clipped_pixel(x, y);
            }
        }
        if (area[i] != wanted) fail(0x4000 + i);
    }
}

/* 直接按分量做整数除法，独立检查硬件的定点舍入。 */
static uint16_t mixed_pixel(uint16_t source, uint16_t destination)
{
    unsigned r = (((source >> 11) & 31u) * 128u + ((destination >> 11) & 31u) * 127u + 127u) / 255u;
    unsigned g = (((source >> 5) & 63u) * 128u + ((destination >> 5) & 63u) * 127u + 127u) / 255u;
    unsigned b = ((source & 31u) * 128u + (destination & 31u) * 127u + 127u) / 255u;
    return (uint16_t)((r << 11) | (g << 5) | b);
}

static void check_layers(unsigned blended)
{
    volatile const uint16_t *area = (volatile const uint16_t *)0xe100u;
    for (unsigned i = 0; i < 32; ++i) {
        uint16_t wanted = SENTINEL;
        if (i >= 8 && i < 16 && (i & 1)) {
            unsigned x = i - 8;
            wanted = (uint16_t)(0xf800u | x);
            if (blended) wanted = mixed_pixel((uint16_t)(0x07e0u | (31u - x)), wanted);
        }
        if (area[i] != wanted) fail(0x6000 + i + blended * 0x100);
    }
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
    /* 独立素材和目的图面，分别有行尾填充；目的起点刻意不按16字节对齐。 */
    volatile uint16_t *source = (volatile uint16_t *)0xa002u;
    volatile uint16_t *copy_area = (volatile uint16_t *)0xb000u;
    for (unsigned i = 0; i < 2048; ++i) copy_area[i] = SENTINEL;
    for (unsigned y = 0; y < 12; ++y)
        for (unsigned x = 0; x < 48; ++x) source[y * 56 + x] = source_pixel(x, y);
    invalidate();
    static const engine_surface_t src = {0xa002u, 48, 12, 112};
    static const engine_surface_t dst = {0xb006u, 48, 12, 120};
    if (engine_set_window(engine, 0xb006u, 0xc000u) ||
        engine_set_source_window(engine, 0xa002u, 0xb000u)) fail(0x5000);
    if (engine_rect_submit(engine, ENGINE_OP_COPY, &dst, -3, -1, &src, 2, 1, 35, 9, 0, 0, 255, 0, &token)) fail(0x5001);
    /* 此区由仿真引导初始化为零；连续缓存未命中的读访问与Engine竞争AR。 */
    volatile const uint16_t *read_area = (volatile const uint16_t *)0xc000u;
    for (unsigned i = 0; i < 4096; ++i)
        if (read_area[i] != 0) fail(0x5002);
    wait_for(engine, token);
    invalidate();
    check_copy(0);
    if (engine_set_source_window(engine, 0xb006u, 0xc000u)) fail(0x5003);
    if (engine_rect_submit(engine, ENGINE_OP_COPY, &dst, 3, 1, &dst, 0, 0, 32, 8, 0, 0, 255, 0, &token)) fail(0x5004);
    wait_for(engine, token);
    invalidate();
    check_copy(1);
    /* 两张不同素材依次叠加；透明位置和目的区前后的保护像素都必须保留。 */
    volatile uint16_t *layers = (volatile uint16_t *)0xe000u;
    volatile uint16_t *layer_area = (volatile uint16_t *)0xe100u;
    for (unsigned i = 0; i < 8; ++i) {
        layers[i] = (i & 1) ? (uint16_t)(0xf800u | i) : 0xf81fu;
        layers[8 + i] = (i & 1) ? (uint16_t)(0x07e0u | (31u - i)) : 0xf81fu;
    }
    for (unsigned i = 0; i < 32; ++i) layer_area[i] = SENTINEL;
    invalidate();
    static const engine_surface_t key_src = {0xe000u, 8, 1, 16};
    static const engine_surface_t alpha_src = {0xe010u, 8, 1, 16};
    static const engine_surface_t layer_dst = {0xe110u, 8, 1, 16};
    if (engine_set_window(engine, 0xe110u, 0xe120u) ||
        engine_set_source_window(engine, 0xe000u, 0xe020u)) fail(0x6200);
    if (engine_rect_submit(engine, ENGINE_OP_KEY, &layer_dst, 0, 0, &key_src, 0, 0,
                           8, 1, 0, 0xf81fu, 255, 0, &token)) fail(0x6201);
    wait_for(engine, token);
    invalidate();
    check_layers(0);
    if (engine_rect_submit(engine, ENGINE_OP_ALPHA, &layer_dst, 0, 0, &alpha_src, 0, 0,
                           8, 1, 0, 0xf81fu, 128, 1, &token)) fail(0x6202);
    wait_for(engine, token);
    invalidate();
    check_layers(1);
    bsp_printf("SOC_RENDER_PASS token=%x\r\n", token);
    for (;;) __asm__ volatile ("nop");
}
