#include "scene.h"
#include <limits.h>

static int bounds(const engine_asset_t *assets, uint32_t asset_count,
                  const engine_instance_t *in, uint32_t width, uint32_t height,
                  uint32_t *x0, uint32_t *y0, uint32_t *x1, uint32_t *y1, uint32_t *work,
                  uint32_t *validated) {
    if (in->asset >= asset_count || (in->flags & ~1u)) return -2;
    const engine_asset_t *a = assets + in->asset;
    /* Inputs are immutable for this build. Cache successful validations only;
     * indices outside this compact set retain the same complete validation. */
    uint32_t bit=in->asset<32u ? UINT32_C(1)<<in->asset : 0;
    if (!(*validated & bit)) {
        if (!a->width || !a->height || a->mode > ENGINE_ASSET_MODE_KEY_ALPHA ||
            (a->address & 127u) || (a->stride & 15u) || a->stride < a->width * 2u ||
            a->reserved[0] || a->reserved[1] || a->reserved[2]) return -2;
        *validated |= bit;
    }
    int32_t left = in->x, top = in->y;
    int32_t right = left + a->width, bottom = top + a->height;
    if (left < 0) left = 0;
    if (top < 0) top = 0;
    if (right > (int32_t)width) right = (int32_t)width;
    if (bottom > (int32_t)height) bottom = (int32_t)height;
    if(work && right>left && bottom>top) {
        /* Each clipped dimension is <=65535: the product fits in 32 bits.
         * Saturating each addition gives the same final saturated total. */
        uint32_t area=(uint32_t)(right-left)*(uint32_t)(bottom-top);
        *work=area>UINT32_MAX-*work ? UINT32_MAX : *work+area;
    }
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
                       uint32_t *scratch, uint32_t scratch_words, uint32_t *reference_count, uint32_t *work_pixels,
                       engine_scene_progress_t progress, void *context) {
    if (!reference_count) return -2;
    *reference_count = 0;
    if(work_pixels) *work_pixels=0;
    if (!width || !height || width > 65535 || height > 65535 ||
        (count && (!assets || !instances)) || !tiles || !scratch ||
        (reference_capacity && !references)) return -2;
    uint32_t columns = (width + ENGINE_LAYOUT_TILE_SIZE - 1) / ENGINE_LAYOUT_TILE_SIZE, rows = (height + ENGINE_LAYOUT_TILE_SIZE - 1) / ENGINE_LAYOUT_TILE_SIZE;
    uint32_t ntiles = columns * rows;
    if (ntiles > tile_capacity || scratch_words < ntiles || count > (scratch_words-ntiles)/2u) return -2;
    uint32_t *clipped = scratch + ntiles;
    for (uint32_t t = 0; t < ntiles; ++t) {
        scratch[t] = 0;
        if (progress && (t&31u)==31u) progress(context);
    }
    uint32_t total = 0, work=width*height;
    uint32_t validated=0, previous_order=0;
    for (uint32_t i = 0; i < count; ++i) {
        uint32_t order=instances[i].draw_order;
        if (i && order < previous_order) return -2;
        previous_order=order;
        uint32_t x0, y0, x1, y1;
        int visible = bounds(assets, asset_count, instances+i, width, height, &x0, &y0, &x1, &y1,
                             work_pixels ? &work : 0, &validated);
        if (visible < 0) return visible;
        clipped[i*2u] = UINT32_MAX;
        if (!visible) {
            if (progress && (i&31u)==31u) progress(context);
            continue;
        }
        clipped[i*2u] = x0 | (x1<<16);
        clipped[i*2u+1u] = y0 | (y1<<16);
        /* Tile extents are <=2048. Check before addition to avoid overflow. */
        uint32_t covered=(x1-x0+1u)*(y1-y0+1u);
        if (covered > reference_capacity-total) return -4;
        total += covered;
        uint32_t span=x1-x0+1u;
        uint32_t base=y0*columns+x0;
        for (uint32_t y = y0; y <= y1; ++y,base+=columns) {
            uint32_t *row=scratch+base;
            for (uint32_t x = 0; x < span; ++x) ++row[x];
        }
        if (progress && (i&31u)==31u) progress(context);
    }
    uint32_t offset = 0;
    for (uint32_t t = 0; t < ntiles; ++t) {
        tiles[t].offset = offset;
        uint32_t count_in_tile = scratch[t];
        tiles[t].count = count_in_tile;
        scratch[t] = offset;
        offset += count_in_tile;
        if (progress && (t&31u)==31u) progress(context);
    }
    for (uint32_t i = 0; i < count; ++i) {
        uint32_t packed_x = clipped[i*2u];
        if (packed_x == UINT32_MAX) {
            if (progress && (i&31u)==31u) progress(context);
            continue;
        }
        uint32_t packed_y = clipped[i*2u+1u];
        uint32_t x0=packed_x&65535u, x1=packed_x>>16, y0=packed_y&65535u, y1=packed_y>>16;
        uint32_t span=x1-x0+1u;
        uint32_t base=y0*columns+x0;
        for (uint32_t y = y0; y <= y1; ++y,base+=columns) {
            uint32_t *row=scratch+base;
            for (uint32_t x = 0; x < span; ++x) references[row[x]++] = i;
        }
        if (progress && (i&31u)==31u) progress(context);
    }
    *reference_count = offset;
    if(work_pixels) *work_pixels=work;
    return 0;
}

