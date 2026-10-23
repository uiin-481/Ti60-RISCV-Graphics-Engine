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

int engine_begin_frame(engine_t e) {
    if (read_reg(e, ENGINE_REG_STATUS) & ENGINE_STATUS_BUSY) return -1;
    write_reg(e, ENGINE_REG_ERROR_CLEAR, 1);
    io_fence();
    return 0;
}

int engine_cache_configure(engine_t e, uint32_t enable, uint32_t prefetch, uint32_t invalidate) {
    if (enable > 1 || prefetch > 1 || invalidate > 1) return -2;
    if (read_reg(e, ENGINE_REG_STATUS) & ENGINE_STATUS_BUSY) return -1;
    write_reg(e, ENGINE_REG_CACHE_CONTROL, enable | (prefetch << 1) | (invalidate << 2));
    io_fence();
    return 0;
}

uint32_t engine_queue_space(engine_t e) {
    return ENGINE_LAYOUT_QUEUE_DEPTH - read_reg(e, ENGINE_REG_QUEUE_LEVEL);
}

int engine_cache_policy(engine_t e, uint32_t first, uint32_t limit, uint32_t budget) {
    if (((first|limit)&127u) || first>limit || limit>0x10000000u || limit-first>32768u || budget>65535u) return -2;
    if (read_reg(e,ENGINE_REG_VERSION)!=ENGINE_VERSION_VALUE) return -3;
    if (read_reg(e,ENGINE_REG_STATUS)&ENGINE_STATUS_BUSY) return -1;
    write_reg(e,ENGINE_REG_CACHE_LOCK_BASE,first);
    write_reg(e,ENGINE_REG_CACHE_LOCK_LIMIT,limit);
    write_reg(e,ENGINE_REG_PREFETCH_BUDGET,budget);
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
    if (read_reg(e, ENGINE_REG_STATUS) & ENGINE_STATUS_FULL) return -1;
    write_reg(e, ENGINE_REG_OP, op);
    /* Fill does not consume source geometry. Each copying command supplies
     * all six fields, so no shared register cache or invalidation is needed. */
    if (op != ENGINE_OP_FILL) {
        write_reg(e, ENGINE_REG_SRC, src->address);
        write_reg(e, ENGINE_REG_SRC_STRIDE, src->stride);
        write_reg(e, ENGINE_REG_SRC_SURFACE_WIDTH, src->width);
        write_reg(e, ENGINE_REG_SRC_SURFACE_HEIGHT, src->height);
        write_reg(e, ENGINE_REG_SRC_X, (uint32_t)sx);
        write_reg(e, ENGINE_REG_SRC_Y, (uint32_t)sy);
    }
    write_reg(e, ENGINE_REG_DST, dst->address);
    write_reg(e, ENGINE_REG_DST_STRIDE, dst->stride);
    write_reg(e, ENGINE_REG_DST_SURFACE_WIDTH, dst->width);
    write_reg(e, ENGINE_REG_DST_SURFACE_HEIGHT, dst->height);
    write_reg(e, ENGINE_REG_DST_X, (uint32_t)x);
    write_reg(e, ENGINE_REG_DST_Y, (uint32_t)y);
    write_reg(e, ENGINE_REG_WIDTH, width);
    write_reg(e, ENGINE_REG_HEIGHT, height);
    if (op == ENGINE_OP_FILL) write_reg(e, ENGINE_REG_COLOR, color);
    if (op == ENGINE_OP_KEY || (op == ENGINE_OP_ALPHA && use_key))
        write_reg(e, ENGINE_REG_KEY, key);
    if (op == ENGINE_OP_ALPHA) write_reg(e, ENGINE_REG_ALPHA, alpha);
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
    if ((int32_t)(read_reg(e, ENGINE_REG_COMPLETED) - token) < 0) return 0;
    io_fence();
    uint32_t first_error = read_reg(e, ENGINE_REG_ERROR_RESULT);
    uint32_t error_token = read_reg(e, ENGINE_REG_ERROR_TOKEN);
    *result = first_error && (int32_t)(token - error_token) >= 0 ? first_error : ENGINE_RESULT_OK;
    return 1;
}
