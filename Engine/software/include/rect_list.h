#ifndef ENGINE_RECT_LIST_H
#define ENGINE_RECT_LIST_H
#include <stddef.h>
#include <stdint.h>
#include "engine_regs.h"

/* DDR固定格式：16个小端32位字；地址和大小不会受宿主指针宽度影响。 */
typedef struct {
    uint32_t op, flags, source, source_stride, source_width, source_height;
    int32_t source_x, source_y, destination_x, destination_y;
    uint32_t width, height, color, key, alpha, reserved;
} engine_rect_command_t;
_Static_assert(sizeof(engine_rect_command_t)==ENGINE_LAYOUT_RECT_LIST_BYTES,"rect list size");
_Static_assert(offsetof(engine_rect_command_t,width)==40,"rect list geometry");
_Static_assert(offsetof(engine_rect_command_t,reserved)==60,"rect list reserved");
#endif
