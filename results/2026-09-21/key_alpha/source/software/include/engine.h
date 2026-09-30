#ifndef ENGINE_H
#define ENGINE_H
#include <stdint.h>
#include "engine_regs.h"

/* 由板级地址图传入APB基址；本驱动要求只有一个提交者。 */
typedef struct { uintptr_t base; } engine_t;
typedef struct { uint32_t address, width, height, stride; } engine_surface_t;

int engine_set_window(engine_t engine, uint32_t first, uint32_t limit);
int engine_set_source_window(engine_t engine, uint32_t first, uint32_t limit);
int engine_rect_submit(engine_t engine, uint32_t op,
                       const engine_surface_t *dst, int32_t x, int32_t y,
                       const engine_surface_t *src, int32_t sx, int32_t sy,
                       uint32_t width, uint32_t height, uint16_t color,
                       uint16_t key, uint8_t alpha, uint32_t use_key, uint32_t *token);
int engine_fill_submit(engine_t engine, uint32_t dst, uint32_t width,
                       uint32_t height, uint32_t stride, uint16_t color,
                       uint32_t *token);
int engine_poll(engine_t engine, uint32_t token, uint32_t *result);
#endif
