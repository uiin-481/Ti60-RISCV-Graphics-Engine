#include "scene.h"
#include <limits.h>

static int bounds(const engine_asset_t *assets, uint32_t asset_count,
                  const engine_instance_t *in, uint32_t width, uint32_t height,
                  uint32_t *x0, uint32_t *y0, uint32_t *x1, uint32_t *y1) {
    if (in->asset >= asset_count || (in->flags & ~1u)) return -2;
    const engine_asset_t *a = assets + in->asset;
    if (!a->width || !a->height || a->mode > ENGINE_ASSET_MODE_KEY_ALPHA ||
        (a->address & 127u) || (a->stride & 15u) || a->stride < a->width * 2u ||
        a->reserved[0] || a->reserved[1] || a->reserved[2]) return -2;
    int32_t left = in->x, top = in->y;
    int32_t right = left + a->width, bottom = top + a->height;
    if (left < 0) left = 0;
    if (top < 0) top = 0;
    if (right > (int32_t)width) right = (int32_t)width;
    if (bottom > (int32_t)height) bottom = (int32_t)height;
    uint8_t alpha = (in->flags & 1u) ? in->alpha : a->alpha;
    if (right <= left || bottom <= top || ((a->mode & 2u) && !alpha)) return 0;
    *x0 = (uint32_t)left / ENGINE_LAYOUT_TILE_SIZE;
    *y0 = (uint32_t)top / ENGINE_LAYOUT_TILE_SIZE;
    *x1 = (uint32_t)(right - 1) / ENGINE_LAYOUT_TILE_SIZE;
    *y1 = (uint32_t)(bottom - 1) / ENGINE_LAYOUT_TILE_SIZE;
    return 1;
}

int engine_build_tiles(const engine_asset_t *assets, uint32_t asset_count,
                       const engine_instance_t *instances, uint32_t count,
                       uint32_t width, uint32_t height,
                       engine_tile_t *tiles, uint32_t tile_capacity,
                       uint32_t *references, uint32_t reference_capacity,
                       uint32_t *scratch, uint32_t *reference_count) {
    if (!reference_count) return -2;
    *reference_count = 0;
    if (!width || !height || width > 65535 || height > 65535 ||
        (count && (!assets || !instances)) || !tiles || !scratch ||
        (reference_capacity && !references)) return -2;
    uint32_t columns = (width + ENGINE_LAYOUT_TILE_SIZE - 1) / ENGINE_LAYOUT_TILE_SIZE, rows = (height + ENGINE_LAYOUT_TILE_SIZE - 1) / ENGINE_LAYOUT_TILE_SIZE;
    uint32_t ntiles = columns * rows;
    if (ntiles > tile_capacity) return -2;
    for (uint32_t t = 0; t < ntiles; ++t) { tiles[t].count = 0; tiles[t].offset = 0; }
    uint64_t total = 0;
    for (uint32_t i = 0; i < count; ++i) {
        if (i && instances[i].draw_order < instances[i-1].draw_order) return -2;
        uint32_t x0, y0, x1, y1;
        int visible = bounds(assets, asset_count, instances+i, width, height, &x0, &y0, &x1, &y1);
        if (visible < 0) return visible;
        if (!visible) continue;
        total += (uint64_t)(x1-x0+1) * (y1-y0+1);
        if (total > reference_capacity || total > UINT32_MAX) return -4;
        for (uint32_t y = y0; y <= y1; ++y)
            for (uint32_t x = x0; x <= x1; ++x) ++tiles[y*columns+x].count;
    }
    uint32_t offset = 0;
    for (uint32_t t = 0; t < ntiles; ++t) {
        tiles[t].offset = offset;
        scratch[t] = offset;
        offset += tiles[t].count;
    }
    for (uint32_t i = 0; i < count; ++i) {
        uint32_t x0, y0, x1, y1;
        if (bounds(assets, asset_count, instances+i, width, height, &x0, &y0, &x1, &y1) != 1) continue;
        for (uint32_t y = y0; y <= y1; ++y)
            for (uint32_t x = x0; x <= x1; ++x) references[scratch[y*columns+x]++] = i;
    }
    *reference_count = offset;
    return 0;
}

