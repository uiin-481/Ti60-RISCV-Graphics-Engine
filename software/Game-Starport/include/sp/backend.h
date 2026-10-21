#ifndef SP_BACKEND_H
#define SP_BACKEND_H

#include <stdbool.h>
#include <stdint.h>
#include "sp/render.h"

/* Contract only: SW adapter and FPGA adapter are future implementations. */
typedef enum sp_backend_kind {
    SP_BACKEND_SOFTWARE = 0,
    SP_BACKEND_FPGA = 1
} sp_backend_kind;

typedef enum sp_backend_status {
    SP_BACKEND_OK = 0,
    SP_BACKEND_BUSY,
    SP_BACKEND_TIMEOUT,
    SP_BACKEND_INVALID,
    SP_BACKEND_IO_ERROR,
    SP_BACKEND_UNSUPPORTED
} sp_backend_status;

/* generation changes after reset; a stale completion cannot release a buffer. */
typedef struct sp_fence {
    uint32_t generation;
    uint32_t sequence;
} sp_fence;

typedef struct sp_backend_completion {
    sp_fence fence;
    sp_backend_status status;
    uint32_t commands_completed;
    bool counters_valid;
    uint64_t engine_cycles;
    uint64_t source_bytes;
    uint64_t destination_read_bytes;
    uint64_t destination_write_bytes;
} sp_backend_completion;

typedef struct sp_backend_ops {
    /* One batch in flight for v1. On success, all inputs and target are borrowed
       until completion (including failure after the bus is safely drained).
       submit MUST NOT report success for a partial/truncated command list. */
    sp_backend_status (*submit)(void *ctx, sp_surface *target,
                               const sp_asset_registry *assets,
                               const sp_render_list *commands, sp_fence *out);
    /* OK+done=false is pending; error frames must never be presented. */
    sp_backend_status (*poll)(void *ctx, sp_fence fence, bool *done,
                             sp_backend_completion *result);
    /* Deadline uses the platform monotonic microsecond time domain. Timeout
       does not release buffers or imply that writes have stopped. */
    sp_backend_status (*wait)(void *ctx, sp_fence fence, uint64_t deadline_us,
                             sp_backend_completion *result);
    /* Quiesce means all memory transactions have stopped, not only BUSY=0. */
    sp_backend_status (*quiesce)(void *ctx, uint64_t deadline_us);
} sp_backend_ops;

typedef struct sp_backend {
    sp_backend_kind kind;
    const sp_backend_ops *ops;
    void *ctx;
} sp_backend;

#endif
