#ifndef SP_PLATFORM_H
#define SP_PLATFORM_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include "sp/render.h"

/* Platform adapters are NOT implemented by this scaffold. SDL stays private
   to platform/pc. BSP, cache instructions and MMIO stay in platform/riscv. */
typedef struct sp_platform sp_platform;
typedef enum sp_platform_status {
    SP_PLATFORM_OK = 0, SP_PLATFORM_BUSY, SP_PLATFORM_TIMEOUT,
    SP_PLATFORM_INVALID, SP_PLATFORM_IO_ERROR, SP_PLATFORM_UNSUPPORTED
} sp_platform_status;

typedef struct sp_input_packet {
    uint64_t timestamp_us;
    uint32_t held;
    uint32_t pressed;
    uint32_t released;
    bool quit_requested;
} sp_input_packet;

/* Identity/generation matter in addition to an address, especially on reset. */
typedef struct sp_frame_token {
    uint32_t buffer_id;
    uint32_t generation;
    sp_surface surface;
} sp_frame_token;

typedef struct sp_present_token {
    uint32_t generation;
    uint32_t sequence;
} sp_present_token;

uint64_t sp_platform_now_us(sp_platform *platform);
/* Drain real events into app-owned input state; never infer pressed from held
   separately on every catch-up tick. UART loss must eventually release held. */
sp_platform_status sp_platform_poll_input(sp_platform *, sp_input_packet *out);

/* acquire may return BUSY. It never returns a buffer still read by scanout. */
sp_platform_status sp_platform_acquire_backbuffer(sp_platform *, sp_frame_token *out);
/* Precondition: successful render completion and display memory visibility.
   queue_present transfers ownership; the caller must no longer write pixels. */
sp_platform_status sp_platform_queue_present(sp_platform *, const sp_frame_token *,
                                              sp_present_token *out);
/* Completion means frame latched, and previous front buffer/prefetch retired. */
sp_platform_status sp_platform_present_poll(sp_platform *, sp_present_token, bool *done);
/* Release only an acquired buffer with no outstanding renderer accesses. */
sp_platform_status sp_platform_discard_backbuffer(sp_platform *, const sp_frame_token *);

/* RISC-V implementation must validate DMA range, 32-bit bus representability,
   and access direction. Never cast a PC pointer to a physical address. */
sp_platform_status sp_platform_dma_address(sp_platform *, const void *cpu_ptr,
                                            size_t bytes, uint32_t *bus_address);
sp_platform_status sp_platform_cache_clean(sp_platform *, const void *, size_t);
sp_platform_status sp_platform_cache_invalidate(sp_platform *, const void *, size_t);
void sp_platform_memory_barrier(sp_platform *);
void sp_platform_log(sp_platform *, const char *message);

#endif
