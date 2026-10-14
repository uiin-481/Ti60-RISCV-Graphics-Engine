#include "scene.h"

static uint32_t rd(engine_t e, uint32_t reg) { return *(volatile uint32_t *)(e.base+reg); }
static void wr(engine_t e, uint32_t reg, uint32_t value) { *(volatile uint32_t *)(e.base+reg)=value; }
static void fence(void) { __asm__ volatile ("fence iorw, iorw" ::: "memory"); }
static int validate(engine_t e, const engine_scene_t *s, const engine_scene_slot_t *slot, const uint32_t *token) {
    if (!s || !slot || !token || s->tiled > 1 || s->preserve > 1 || (!s->tiled && s->preserve) || !s->target.width || !s->target.height ||
        s->target.width > 65535 || s->target.height > 65535 ||
        ((s->target.address | s->target.stride | s->assets | s->instances) & 15u) ||
        s->target.stride < s->target.width * 2u || s->asset_count > 65536 ||
        (s->tiled && ((s->tile_headers | s->tile_refs) & 15u))) return -2;
    if (rd(e,ENGINE_REG_TILE_SIZE)!=ENGINE_LAYOUT_TILE_SIZE) return -3;
    if (slot->in_flight) return -1;
    if (rd(e, ENGINE_REG_ID) != ENGINE_ID_VALUE || rd(e, ENGINE_REG_VERSION) != ENGINE_VERSION_VALUE) return -3;
    uint32_t needed = ENGINE_CAP_QUEUE | ENGINE_CAP_BATCH | (s->tiled ? ENGINE_CAP_TILED : 0u);
    if ((rd(e, ENGINE_REG_CAPS) & needed) != needed) return -3;
    return 0;
}

int engine_scene_submit(engine_t e, const engine_scene_t *s, engine_scene_slot_t *slot, uint32_t *token) {
    int status = validate(e, s, slot, token);
    if (status) return status;
    if (!engine_queue_space(e)) return -1;
    wr(e, ENGINE_REG_OP, s->tiled ? ENGINE_OP_TILED : ENGINE_OP_BATCH);
    wr(e, ENGINE_REG_DST, s->target.address);
    wr(e, ENGINE_REG_DST_STRIDE, s->target.stride);
    wr(e, ENGINE_REG_DST_SURFACE_WIDTH, s->target.width);
    wr(e, ENGINE_REG_DST_SURFACE_HEIGHT, s->target.height);
    wr(e, ENGINE_REG_COLOR, s->background);
    wr(e, ENGINE_REG_ASSETS, s->assets); wr(e, ENGINE_REG_ASSET_COUNT, s->asset_count);
    wr(e, ENGINE_REG_INSTANCES, s->instances); wr(e, ENGINE_REG_INSTANCE_COUNT, s->instance_count);
    wr(e, ENGINE_REG_TILE_HEADERS, s->tile_headers); wr(e, ENGINE_REG_TILE_REFS, s->tile_refs);
    wr(e, ENGINE_REG_REF_COUNT, s->ref_count);
    wr(e, ENGINE_REG_SCENE_FLAGS, s->preserve);
    fence(); wr(e, ENGINE_REG_SUBMIT, 1); fence();
    *token = rd(e, ENGINE_REG_ACCEPTED);
    slot->token = *token; slot->in_flight = 1;
    return 0;
}

int engine_frame_submit(engine_t e, const engine_scene_t *s, engine_scene_slot_t *slot, uint32_t *token) {
    int status = validate(e, s, slot, token);
    if (status) return status;
    if (s->preserve) return -2;
    if (engine_queue_space(e) < (s->tiled ? 1u : 2u)) return -1;
    if (!s->tiled) {
        uint32_t clear_token;
        status = engine_fill_submit(e, s->target.address, s->target.width, s->target.height,
                                    s->target.stride, s->background, &clear_token);
        if (status) return status;
    }
    return engine_scene_submit(e, s, slot, token);
}

int engine_scene_reclaim(engine_t e, engine_scene_slot_t *slot, uint32_t *result) {
    if (!slot || !result) return -2;
    if (!slot->in_flight) { *result = ENGINE_RESULT_OK; return 1; }
    int complete = engine_poll(e, slot->token, result);
    if (complete == 1) slot->in_flight = 0;
    return complete;
}
