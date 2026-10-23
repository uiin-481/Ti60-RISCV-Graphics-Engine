#ifndef GRAPHICS_PLATFORM_H
#define GRAPHICS_PLATFORM_H
#include <stdint.h>
#include "platform_regs.h"

/* Software partition of the existing CPU-local RAM after the boot page.
 * Application linkers place the downward-growing stack above the workspace. */
#define PLATFORM_CPU_STACK_BYTES 4096u
#define PLATFORM_CPU_WORKSPACE_BYTES (PLATFORM_LAYOUT_SCRATCH_BYTES-PLATFORM_CPU_STACK_BYTES)
#define PLATFORM_CPU_STACK_ADDRESS (PLATFORM_LAYOUT_SCRATCH_ADDRESS+PLATFORM_CPU_WORKSPACE_BYTES)
typedef struct { uintptr_t base; } platform_t;
typedef struct { uint32_t held, pressed, released; } platform_input_t;
enum {
    PERF_CYCLES, PERF_RENDER_BUSY, PERF_ENGINE_AR_WAIT, PERF_ENGINE_AW_WAIT,
    PERF_ENGINE_W_WAIT, PERF_ENGINE_R_WAIT, PERF_ENGINE_B_WAIT,
    PERF_ENGINE_R_BEATS, PERF_ENGINE_W_BEATS, PERF_DDR_AR, PERF_DDR_AW,
    PERF_DDR_R, PERF_DDR_W, PERF_DDR_R_BACKPRESSURE, PERF_DDR_W_WAIT,
    PERF_CPU_AR_WAIT, PERF_CPU_AW_WAIT, PERF_DISPLAY_AR_WAIT,
    PERF_DISPLAY_R, PERF_DISPLAY_URGENT, PERF_READ_FULL, PERF_WRITE_FULL,
    PERF_READ_OCCUPIED, PERF_WRITE_OCCUPIED, PERF_CPU_R, PERF_CPU_W,
    PERF_ENGINE_R_ERROR, PERF_ENGINE_B_ERROR, PERF_DDR_AR_WAIT, PERF_DDR_AW_WAIT,
    PERF_SUBMITS, PERF_COMPLETIONS, PERF_COUNT
};
typedef struct { uint64_t cycles; uint32_t id, queue_peak, counters[PERF_COUNT]; } platform_perf_t;
int platform_init(platform_t p);
void platform_input(platform_t p, platform_input_t *out);
void platform_snapshot(platform_t p, platform_perf_t *out);
void platform_perf_clear(platform_t p);
int platform_schedule(platform_t p, uint32_t control, uint32_t batch, uint32_t display, uint32_t max_wait);
#endif
