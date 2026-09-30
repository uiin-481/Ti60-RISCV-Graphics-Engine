#include "engine.h"

static uint32_t read_reg(engine_t e, uint32_t offset) {
    return *(volatile uint32_t *)(e.base + offset);
}

static void write_reg(engine_t e, uint32_t offset, uint32_t value) {
    *(volatile uint32_t *)(e.base + offset) = value;
}

static void io_fence(void) {
    /* 顺序屏障不代替DDR缓存维护；回读图像前必须采用经板级验证的方法。 */
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
}

int engine_set_window(engine_t e, uint32_t first, uint32_t limit) {
    if (first >= limit || limit > 0x10000000u) return -2;
    if (read_reg(e, ENGINE_REG_STATUS) & 1u) return -1;
    write_reg(e, ENGINE_REG_WINDOW_BASE, first);
    write_reg(e, ENGINE_REG_WINDOW_LIMIT, limit);
    io_fence();
    return 0;
}

int engine_set_source_window(engine_t e, uint32_t first, uint32_t limit) {
    if (first >= limit || limit > 0x10000000u) return -2;
    if (read_reg(e, ENGINE_REG_STATUS) & 1u) return -1;
    write_reg(e, ENGINE_REG_SRC_WINDOW_BASE, first);
    write_reg(e, ENGINE_REG_SRC_WINDOW_LIMIT, limit);
    io_fence();
    return 0;
}

int engine_rect_submit(engine_t e, uint32_t op,
                       const engine_surface_t *dst, int32_t x, int32_t y,
                       const engine_surface_t *src, int32_t sx, int32_t sy,
                       uint32_t width, uint32_t height, uint16_t color,
                       uint16_t key, uint8_t alpha, uint32_t use_key, uint32_t *token) {
    if (!token || !dst || (op < ENGINE_OP_FILL || op > ENGINE_OP_ALPHA) ||
        (op != ENGINE_OP_FILL && !src) || use_key > 1 || (use_key && op != ENGINE_OP_ALPHA)) return -2;
    uint32_t capability = 1u << (op - ENGINE_OP_FILL);
    if (read_reg(e, ENGINE_REG_ID) != ENGINE_ID_VALUE ||
        read_reg(e, ENGINE_REG_VERSION) != ENGINE_VERSION_VALUE ||
        (read_reg(e, ENGINE_REG_CAPS) & (capability | 16u)) != (capability | 16u)) return -3;
    if (read_reg(e, ENGINE_REG_STATUS) & 1u) return -1;
    write_reg(e, ENGINE_REG_OP, op);
    write_reg(e, ENGINE_REG_SRC, src ? src->address : 0);
    write_reg(e, ENGINE_REG_SRC_STRIDE, src ? src->stride : 0);
    write_reg(e, ENGINE_REG_SRC_SURFACE_WIDTH, src ? src->width : 0);
    write_reg(e, ENGINE_REG_SRC_SURFACE_HEIGHT, src ? src->height : 0);
    write_reg(e, ENGINE_REG_SRC_X, (uint32_t)sx);
    write_reg(e, ENGINE_REG_SRC_Y, (uint32_t)sy);
    write_reg(e, ENGINE_REG_DST, dst->address);
    write_reg(e, ENGINE_REG_DST_STRIDE, dst->stride);
    write_reg(e, ENGINE_REG_DST_SURFACE_WIDTH, dst->width);
    write_reg(e, ENGINE_REG_DST_SURFACE_HEIGHT, dst->height);
    write_reg(e, ENGINE_REG_DST_X, (uint32_t)x);
    write_reg(e, ENGINE_REG_DST_Y, (uint32_t)y);
    write_reg(e, ENGINE_REG_WIDTH, width);
    write_reg(e, ENGINE_REG_HEIGHT, height);
    write_reg(e, ENGINE_REG_COLOR, color);
    write_reg(e, ENGINE_REG_KEY, key);
    write_reg(e, ENGINE_REG_ALPHA, alpha);
    write_reg(e, ENGINE_REG_FLAGS, use_key);
    io_fence();
    write_reg(e, ENGINE_REG_SUBMIT, 1);
    io_fence();
    *token = read_reg(e, ENGINE_REG_ACCEPTED);
    return 0;
}

int engine_fill_submit(engine_t e, uint32_t dst, uint32_t width,
                       uint32_t height, uint32_t stride, uint16_t color,
                       uint32_t *token) {
    const engine_surface_t surface = {dst, width, height, stride};
    return engine_rect_submit(e, ENGINE_OP_FILL, &surface, 0, 0, 0, 0, 0, width, height, color, 0, 255, 0, token);
}

int engine_poll(engine_t e, uint32_t token, uint32_t *result) {
    if (!result) return -2;
    if (read_reg(e, ENGINE_REG_COMPLETED) != token) return 0;
    io_fence();
    *result = read_reg(e, ENGINE_REG_RESULT);
    return 1;
}
