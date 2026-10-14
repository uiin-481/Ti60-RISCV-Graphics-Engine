#ifndef FRAME_BUDGET_H
#define FRAME_BUDGET_H
#include <stdint.h>
enum { FRAME_NATIVE, FRAME_INTERPOLATED, FRAME_PREDICTED, FRAME_STRESS };
enum { FRAME_BOTTLENECK_CPU=1, FRAME_BOTTLENECK_MEMORY=2, FRAME_BOTTLENECK_RENDER=4, FRAME_BOTTLENECK_DISPLAY=8 };
typedef struct {
    uint32_t samples, ticks_per_unit_q8, overhead, absolute_error, underestimates;
} frame_budget_t;
typedef struct {
    uint32_t serial, logical_frame, kind, instances, references, work;
    uint32_t logic_ticks, spawn_ticks, collision_ticks, build_ticks, submit_ticks;
    uint32_t render_ticks, present_wait_ticks, estimate_ticks, deadline_ticks;
    uint32_t miss, cause, visual_objects, visual_max_error_q8;
    uint32_t repeat_frames, underflow_frames, read_errors;
    uint32_t perf[32];
    uint64_t accepted_time, presented_time;
    uint32_t objects, bullet_density;
    uint32_t export_ticks, visual_work_ticks, binning_ticks, flush_ticks;
} frame_record_t;
uint32_t frame_budget_predict(const frame_budget_t *b,uint32_t work);
void frame_budget_observe(frame_budget_t *b,uint32_t work,uint32_t elapsed,uint32_t estimate);
/* No samples means unknown, never a promise that a frame will fit. */
int frame_budget_fits(const frame_budget_t *b,uint32_t work,uint32_t remaining);
#endif
