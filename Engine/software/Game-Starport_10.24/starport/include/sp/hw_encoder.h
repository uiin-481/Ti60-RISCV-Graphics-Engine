#ifndef SP_HW_ENCODER_H
#define SP_HW_ENCODER_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include "sp/hw_protocol.h"
#include "sp/render.h"

/* Logical asset IDs and CPU pointers are never written into DMA descriptors. */
typedef enum sp_hw_encode_status {
    SP_HW_ENCODE_OK = 0,
    SP_HW_ENCODE_INVALID_ARGUMENT,
    SP_HW_ENCODE_CAPACITY,
    SP_HW_ENCODE_INVALID_COMMAND,
    SP_HW_ENCODE_MISSING_MAPPING,
    SP_HW_ENCODE_ADDRESS_RANGE,
    SP_HW_ENCODE_UNSUPPORTED
} sp_hw_encode_status;

typedef struct sp_hw_address_span {
    uint32_t bus_address;
    uint32_t pitch_bytes;
    uint32_t width;
    uint32_t height;
    size_t byte_size;
} sp_hw_address_span;

typedef bool (*sp_hw_resolve_asset_fn)(void *user, uint32_t asset_id,
                                        sp_hw_address_span *out);
typedef bool (*sp_hw_resolve_surface_fn)(void *user, const sp_surface *surface,
                                          sp_hw_address_span *out);

typedef struct sp_hw_encoder_config {
    void *user;
    sp_hw_resolve_asset_fn resolve_asset;
    sp_hw_resolve_surface_fn resolve_surface;
    uint32_t target_width, target_height;
    uint32_t target_format; /* SP_HW_FORMAT_RGB565 in v1. */
} sp_hw_encoder_config;

typedef struct sp_hw_encoder_output {
    sp_hw_descriptor_t *descriptors; /* caller-owned, 64-byte aligned storage */
    size_t capacity;
    size_t count;
    uint32_t first_tag;
    uint32_t last_tag;
} sp_hw_encoder_output;

/* The implementation must clip logical commands before encoding or reject
 * commands whose source/destination rectangle is outside the configured
 * surface. It must range-check every base+offset and pitch calculation, leave
 * reserved words zero, and never return a partially usable output. This is a
 * declaration-only boundary; MMIO submission belongs to the platform driver. */
sp_hw_encode_status sp_hw_encode_render_list(const sp_hw_encoder_config *config,
                                               const sp_surface *target,
                                               const sp_render_list *commands,
                                               sp_hw_encoder_output *out);

/* Driver ownership protocol after encoding: clean descriptor/texture/frame
 * cache lines, memory barrier, submit one batch, wait COMPLETED_SEQ, then
 * queue vblank swap. A timeout does not release the memory. */
typedef struct sp_hw_submission {
    uint32_t submit_sequence;
    uint32_t generation;
    bool accepted;
} sp_hw_submission;

#endif
