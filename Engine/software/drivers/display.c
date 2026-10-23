#include "display.h"

static uint32_t read_reg(display_t d, uint32_t offset) {
    return *(volatile uint32_t *)(d.base + offset);
}
static void write_reg(display_t d, uint32_t offset, uint32_t value) {
    *(volatile uint32_t *)(d.base + offset) = value;
}
static void fence(void) {
    /* 仅保证顺序；图像缓存的发布和失效由具体平台负责。 */
    __asm__ volatile ("fence iorw, iorw" ::: "memory");
}

int display_set_height(display_t d, uint32_t height) {
    if (read_reg(d, DISPLAY_REG_ID) != DISPLAY_ID_VALUE ||
        read_reg(d, DISPLAY_REG_VERSION) != DISPLAY_VERSION_VALUE) return -3;
    if (read_reg(d, DISPLAY_REG_STATUS) & DISPLAY_STATUS_CONFIG_BUSY) return -2;
    if (read_reg(d, DISPLAY_REG_HEIGHT)==height) return 0;
    write_reg(d, DISPLAY_REG_HEIGHT, height); fence();
    return read_reg(d, DISPLAY_REG_HEIGHT)==height ? 0 : -2;
}

int display_configure(display_t d, uint32_t buffer0, uint32_t buffer1, uint32_t buffer2, uint32_t stride, uint32_t frame_id) {
    if (read_reg(d, DISPLAY_REG_ID) != DISPLAY_ID_VALUE ||
        read_reg(d, DISPLAY_REG_VERSION) != DISPLAY_VERSION_VALUE) return -3;
    uint32_t state = read_reg(d, DISPLAY_REG_STATUS);
    if (state & DISPLAY_STATUS_ENABLED) return -2;
    if (state & DISPLAY_STATUS_CONFIG_BUSY) return -1;
    uint32_t width = read_reg(d, DISPLAY_REG_WIDTH), height = read_reg(d, DISPLAY_REG_HEIGHT);
    if (!width || !height || ((buffer0 | buffer1 | buffer2 | stride) & 15u) || stride < width * 2u) return -2;
    uint64_t span = (uint64_t)(height - 1u) * stride + width * 2u;
    uint64_t end0 = (uint64_t)buffer0 + span, end1 = (uint64_t)buffer1 + span;
    uint64_t end2 = (uint64_t)buffer2 + span;
    if (end0 > 0x10000000u || end1 > 0x10000000u || end2 > 0x10000000u ||
        (end0 > buffer1 && end1 > buffer0) || (end0 > buffer2 && end2 > buffer0) ||
        (end1 > buffer2 && end2 > buffer1)) return -2;
    write_reg(d, DISPLAY_REG_BUFFER0, buffer0);
    write_reg(d, DISPLAY_REG_BUFFER1, buffer1);
    write_reg(d, DISPLAY_REG_BUFFER2, buffer2);
    write_reg(d, DISPLAY_REG_STRIDE, stride);
    write_reg(d, DISPLAY_REG_INITIAL_FRAME_ID, frame_id);
    fence();
    write_reg(d, DISPLAY_REG_CONFIGURE, 1);
    fence();
    return 0;
}

int display_config_poll(display_t d) {
    uint32_t state = read_reg(d, DISPLAY_REG_STATUS);
    if (state & DISPLAY_STATUS_CONFIG_BUSY) return 0;
    if (state & DISPLAY_STATUS_CONFIG_ERROR) return -2;
    return (state & DISPLAY_STATUS_ENABLED) ? 1 : 0;
}

int display_acquire_back_cpu(display_t d, engine_surface_t *surface) {
    if (!surface) return -2;
    uint32_t state = read_reg(d, DISPLAY_REG_STATUS);
    if (!(state & DISPLAY_STATUS_ENABLED)) return -2;
    if (!(state & DISPLAY_STATUS_BACK_AVAILABLE)) return -1;
    surface->address = read_reg(d, DISPLAY_REG_BACK_BASE);
    surface->width = read_reg(d, DISPLAY_REG_WIDTH);
    surface->height = read_reg(d, DISPLAY_REG_HEIGHT);
    surface->stride = read_reg(d, DISPLAY_REG_STRIDE);
    return 0;
}

int display_acquire_back(display_t d, engine_t e, engine_surface_t *surface) {
    int ready=display_acquire_back_cpu(d,surface);
    if(ready) return ready;
    int acquired = engine_set_window(e, surface->address, read_reg(d, DISPLAY_REG_BACK_LIMIT));
    if (acquired) return acquired;
    return engine_begin_frame(e);
}

int display_publish(display_t d, engine_t e, uint32_t token, uint32_t frame_id) {
    if (!token) return -2;
    /* Source reclamation accepts older completed tokens; frame publication
     * must name the final completed command, matching the hardware doorbell. */
    if (*(volatile uint32_t *)(e.base + ENGINE_REG_COMPLETED) != token) return -2;
    uint32_t result;
    int complete = engine_poll(e, token, &result);
    if (complete != 1) return complete == 0 ? -1 : complete;
    if (result != ENGINE_RESULT_OK || token == read_reg(d, DISPLAY_REG_LAST_PUBLISH_TOKEN)) return -2;
    uint32_t state = read_reg(d, DISPLAY_REG_STATUS);
    if (!(state & DISPLAY_STATUS_ENABLED)) return -2;
    if (!(state & DISPLAY_STATUS_BACK_AVAILABLE)) return -1;
    write_reg(d, DISPLAY_REG_PUBLISH_TOKEN, token);
    write_reg(d, DISPLAY_REG_PUBLISH_FRAME_ID, frame_id);
    fence();
    write_reg(d, DISPLAY_REG_PUBLISH, 1);
    fence();
    return 0;
}

int display_publish_cpu(display_t d, uint32_t token, uint32_t frame_id) {
    if (!token) return -2;
    if(token==read_reg(d,DISPLAY_REG_LAST_PUBLISH_TOKEN)) return -2;
    uint32_t state=read_reg(d,DISPLAY_REG_STATUS);
    if(!(state & DISPLAY_STATUS_ENABLED)) return -2;
    if(!(state & DISPLAY_STATUS_BACK_AVAILABLE)) return -1;
    write_reg(d,DISPLAY_REG_PUBLISH_TOKEN,token);
    write_reg(d,DISPLAY_REG_PUBLISH_FRAME_ID,frame_id);
    fence(); write_reg(d,DISPLAY_REG_PUBLISH,2); fence();
    return 0;
}

int display_poll(display_t d, uint32_t token, display_presentation_t *presentation) {
    if (!presentation) return -2;
    if (read_reg(d, DISPLAY_REG_UNDERFLOW_FRAMES) || read_reg(d, DISPLAY_REG_READ_ERRORS)) return -2;
    if (!(read_reg(d, DISPLAY_REG_STATUS) & DISPLAY_STATUS_PRESENTED_VALID) ||
        read_reg(d, DISPLAY_REG_PRESENTED_TOKEN) != token) return 0;
    fence();
    /* FIFO head remains immutable until PRESENT_ACK, even if another image is presented. */
    presentation->frame_id = read_reg(d, DISPLAY_REG_PRESENTED_FRAME_ID);
    presentation->clock_hz = read_reg(d, DISPLAY_REG_CLOCK_HZ);
    uint32_t low = read_reg(d, DISPLAY_REG_ACCEPTED_TIME_LO);
    presentation->accepted_time = ((uint64_t)read_reg(d, DISPLAY_REG_ACCEPTED_TIME_HI) << 32) | low;
    low = read_reg(d, DISPLAY_REG_PRESENTED_TIME_LO);
    presentation->presented_time = ((uint64_t)read_reg(d, DISPLAY_REG_PRESENTED_TIME_HI) << 32) | low;
    fence(); write_reg(d, DISPLAY_REG_PRESENT_ACK, token); fence();
    return 1;
}
