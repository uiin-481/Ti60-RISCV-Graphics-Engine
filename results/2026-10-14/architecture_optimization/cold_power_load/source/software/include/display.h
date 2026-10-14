#ifndef DISPLAY_H
#define DISPLAY_H
#include "engine.h"
#include "display_regs.h"

typedef struct { uintptr_t base; } display_t;
typedef struct {
    uint32_t frame_id;
    uint32_t clock_hz; /* accepted_time/presented_time的计数频率，来自显示时钟。 */
    uint64_t accepted_time, presented_time;
} display_presentation_t;

/* 单提交者；初始化前先准备buffer0，发布之后不得再写对应后台。 */
int display_configure(display_t d, uint32_t buffer0, uint32_t buffer1, uint32_t stride, uint32_t frame_id);
int display_config_poll(display_t d);
int display_acquire_back(display_t d, engine_t e, engine_surface_t *surface);
int display_publish(display_t d, engine_t e, uint32_t render_token, uint32_t frame_id);
/* CPU renderer: acquire without submitting any drawing command. The caller
 * must publish CPU stores to shared DDR before publish_cpu. Engine stays idle. */
int display_acquire_back_cpu(display_t d, engine_surface_t *surface);
int display_publish_cpu(display_t d, engine_t e, uint32_t token, uint32_t frame_id);
/* 返回1表示有效首像素已呈现；后续仍需检查显示错误，不能当作整帧带宽证明。 */
int display_poll(display_t d, uint32_t render_token, display_presentation_t *presentation);
#endif
