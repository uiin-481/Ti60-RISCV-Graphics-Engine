#ifndef GRAPHICS_FRAME_H
#define GRAPHICS_FRAME_H
#include "display.h"
#include "scene.h"
#define FRAME_APB_OFFSET 0x3000u
typedef struct { uintptr_t base; } frame_t;
typedef struct { uint32_t token, in_flight; } frame_slot_t;
typedef struct {
    uint32_t token, frame_id, error, render_ticks, present_wait_ticks;
    uint32_t address, engine_token, clock_hz;
    uint64_t accepted_time, presented_time;
    uint32_t repeat_frames, underflow_frames, read_errors, render_done_cycle;
    uint32_t perf[32];
} frame_result_t;
_Static_assert(sizeof(frame_result_t)==192, "frame result ABI");
int frame_init(frame_t f);
uint32_t frame_clock(frame_t f);
/* A single producer writes complete, cache-published scene tables. Neither
 * source allocations nor the slot may be reused before reclaim returns 1. */
int frame_submit(frame_t f,const engine_scene_t *scene,uint32_t id,frame_slot_t *slot);
/* 整帧矩形列表由硬件选择后台并执行；命令槽在回收前保持只读。 */
int frame_submit_rects(frame_t f,uint32_t commands,uint32_t count,
                       uint32_t width,uint32_t height,uint32_t stride,
                       uint32_t id,frame_slot_t *slot);
/* CPU drawing is mutually exclusive with queued frames. Acquire first,
 * render/cache-publish the complete image, then submit it with the same API. */
int frame_acquire_cpu(frame_t f,display_t d,engine_t e,engine_surface_t *surface);
int frame_publish_cpu(frame_t f,const engine_surface_t *surface,uint32_t id,frame_slot_t *slot);
/* Ordered completion, including error frames; result persists until this ACK.
 * Returns 0 pending, 1 copied/reclaimed, negative for an API/protocol error. */
int frame_reclaim(frame_t f,frame_slot_t *slot,frame_result_t *result);
#endif
