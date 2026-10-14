#ifndef ENGINE_SCENE_H
#define ENGINE_SCENE_H
#include <stddef.h>
#include "engine.h"

/* Little-endian DDR ABI. Data: address aligned 128, stride aligned 16,
 * allocation rounded up to 128 bytes. No per-pixel alpha format. */
typedef struct {
    uint32_t address, stride;
    uint16_t width, height;
    uint16_t key;
    uint8_t mode, alpha;
    uint32_t version, reserved[3];
} engine_asset_t;
typedef struct {
    int16_t x, y;
    uint16_t asset;
    uint8_t alpha, flags; /* bit0: override asset global alpha */
    uint32_t draw_order, object_handle;
} engine_instance_t;
typedef struct { uint32_t offset, count; } engine_tile_t;
_Static_assert(sizeof(engine_asset_t) == ENGINE_LAYOUT_ASSET_BYTES, "asset ABI");
_Static_assert(offsetof(engine_asset_t, version) == 16, "asset version ABI");
_Static_assert(sizeof(engine_instance_t) == ENGINE_LAYOUT_INSTANCE_BYTES, "instance ABI");
_Static_assert(offsetof(engine_instance_t, draw_order) == 8, "instance order ABI");
_Static_assert(sizeof(engine_tile_t) == ENGINE_LAYOUT_TILE_HEADER_BYTES, "tile ABI");

typedef struct {
    engine_surface_t target;
    uint32_t assets, asset_count, instances, instance_count;
    uint32_t tile_headers, tile_refs, ref_count;
    uint16_t background;
    uint8_t tiled, preserve; /* tiled segment: load existing destination instead of clearing */
} engine_scene_t;
/* Each slot owns its template, instance, header and reference allocations.
 * Keep two slots: CPU can prepare the free one while the submitted one renders.
 * No modification/reallocation until reclaim succeeds; display owns targets. */
typedef struct { uint32_t token, in_flight; } engine_scene_slot_t;

typedef void (*engine_scene_progress_t)(void *context);
/* Streaming first pass: consume each instance while its fields are still in
 * CPU registers, before the DDR instance table is reread. finish performs
 * the prefix sum and stable scatter. A failed builder cannot be submitted. */
typedef struct {
    const engine_asset_t *assets;
    engine_tile_t *tiles;
    uint32_t *references, *scratch, *clipped;
    uint32_t asset_count, width, height, columns, ntiles, capacity, reference_capacity;
    uint32_t count, previous_order, total;
    uint32_t work;
    int error;
} engine_tile_builder_t;
int engine_tiles_begin(engine_tile_builder_t *b, const engine_asset_t *assets, uint32_t asset_count,
                       uint32_t capacity, uint32_t width, uint32_t height,
                       engine_tile_t *tiles, uint32_t tile_capacity,
                       uint32_t *references, uint32_t reference_capacity,
                       uint32_t *scratch, uint32_t scratch_words);
#include "scene_builder.h"
int engine_tiles_finish(engine_tile_builder_t *b, uint32_t *reference_count, uint32_t *work_pixels,
                        engine_scene_progress_t progress, void *context);
/* Stable two-pass construction. scratch holds tile cursors and two packed
 * bounds words per instance. Progress may service an older frame but must not
 * mutate this build's input/output allocations. Called every 32 work items.
 * Optional work_pixels receives background pixels plus clipped sprite areas,
 * saturated to UINT32_MAX; includes transparent pixels for the budget model.
 * -4: insufficient reference capacity, no truncated scene may be submitted.
 * Caller selects whole-frame direct mode on -4; other negatives are errors. */
int engine_build_tiles(const engine_asset_t *assets, uint32_t asset_count,
                       const engine_instance_t *instances, uint32_t count,
                       uint32_t width, uint32_t height,
                       engine_tile_t *tiles, uint32_t tile_capacity,
                       uint32_t *references, uint32_t reference_capacity,
                       uint32_t *scratch, uint32_t scratch_words, uint32_t *reference_count, uint32_t *work_pixels,
                       engine_scene_progress_t progress, void *context);
int engine_scene_submit(engine_t engine, const engine_scene_t *scene,
                        engine_scene_slot_t *slot, uint32_t *token);
/* Complete frame: tiled clear/composite, or queued clear + direct batch. */
int engine_frame_submit(engine_t engine, const engine_scene_t *scene,
                        engine_scene_slot_t *slot, uint32_t *token);
/* Returns 1 and releases source allocations after the final B response,
 * including failed rendering; this never releases a displayed framebuffer. */
int engine_scene_reclaim(engine_t engine, engine_scene_slot_t *slot, uint32_t *result);
#endif
