#include "sp/render.h"

typedef struct sp_clipped_rect {
    const sp_texture *src;
    uint32_t sx, sy, dx, dy, width, height;
} sp_clipped_rect;

static sp_render_status sp_validate_pixels(const uint8_t *pixels,
                                           uint32_t width, uint32_t height,
                                           uint32_t pitch, size_t bytes)
{
    uint64_t needed;
    if (pixels == NULL || width == 0 || height == 0 ||
        width > SP_RENDER_MAX_DIMENSION || height > SP_RENDER_MAX_DIMENSION ||
        (pitch & 1u) != 0 || (uint64_t)pitch < (uint64_t)width * 2u) {
        return SP_RENDER_INVALID_SURFACE;
    }
    needed = (uint64_t)(height - 1u) * pitch + (uint64_t)width * 2u;
    if (needed > SIZE_MAX || bytes < needed) {
        return SP_RENDER_INVALID_SURFACE;
    }
    /* Validate the supplied allocation interval before any pointer addition.
     * The caller still owns the obligation to supply real accessible storage. */
    if ((uintmax_t)bytes > (uintmax_t)UINTPTR_MAX - (uintptr_t)pixels) {
        return SP_RENDER_ADDRESS_RANGE;
    }
    return SP_RENDER_OK;
}

static int sp_ranges_overlap(const uint8_t *a, size_t an,
                             const uint8_t *b, size_t bn)
{
    uintptr_t aa = (uintptr_t)a;
    uintptr_t bb = (uintptr_t)b;
    return aa < bb + bn && bb < aa + an;
}

static int64_t sp_max_i64(int64_t a, int64_t b) { return a > b ? a : b; }
static int64_t sp_min_i64(int64_t a, int64_t b) { return a < b ? a : b; }

static sp_render_status sp_clip_command(const sp_surface *dst,
                                        const sp_asset_registry *assets,
                                        const sp_render_command *cmd,
                                        sp_clipped_rect *r)
{
    int64_t left = 0, top = 0, right = cmd->width, bottom = cmd->height;
    sp_render_status status;
    r->src = NULL;
    r->sx = r->sy = r->dx = r->dy = r->width = r->height = 0;
    if (cmd->op < SP_RENDER_FILL || cmd->op > SP_RENDER_ALPHA ||
        cmd->width > SP_RENDER_MAX_DIMENSION ||
        cmd->height > SP_RENDER_MAX_DIMENSION ||
        (cmd->flags & ~(uint32_t)SP_RENDER_FLAG_KEY_ENABLE) != 0 ||
        (cmd->op != SP_RENDER_ALPHA && cmd->flags != 0)) {
        return SP_RENDER_INVALID_COMMAND;
    }
    /* Empty commands are valid no-ops. They do not require an asset because
     * no source bytes can be read, which makes command generation convenient
     * for optional sprites and keeps the documented zero-extent semantics. */
    if (cmd->width == 0 || cmd->height == 0) {
        return SP_RENDER_OK;
    }
    if (cmd->op != SP_RENDER_FILL) {
        if (assets == NULL || assets->textures == NULL ||
            assets->count > SIZE_MAX / sizeof(*assets->textures) ||
            (size_t)cmd->src_asset_id >= assets->count) {
            return SP_RENDER_INVALID_ASSET;
        }
        r->src = &assets->textures[cmd->src_asset_id];
        status = sp_validate_pixels(r->src->pixels, r->src->width,
                                    r->src->height, r->src->pitch_bytes,
                                    r->src->byte_size);
        if (status != SP_RENDER_OK) {
            return status;
        }
        if (sp_ranges_overlap(r->src->pixels, r->src->byte_size,
                              dst->pixels, dst->byte_size)) {
            return SP_RENDER_SOURCE_DEST_ALIAS;
        }
        left = sp_max_i64(left, -(int64_t)cmd->src_x);
        top = sp_max_i64(top, -(int64_t)cmd->src_y);
        right = sp_min_i64(right, (int64_t)r->src->width - cmd->src_x);
        bottom = sp_min_i64(bottom, (int64_t)r->src->height - cmd->src_y);
    }
    left = sp_max_i64(left, -(int64_t)cmd->dst_x);
    top = sp_max_i64(top, -(int64_t)cmd->dst_y);
    right = sp_min_i64(right, (int64_t)dst->width - cmd->dst_x);
    bottom = sp_min_i64(bottom, (int64_t)dst->height - cmd->dst_y);
    if (right <= left || bottom <= top) {
        return SP_RENDER_OK;
    }
    r->dx = (uint32_t)((int64_t)cmd->dst_x + left);
    r->dy = (uint32_t)((int64_t)cmd->dst_y + top);
    if (r->src != NULL) {
        r->sx = (uint32_t)((int64_t)cmd->src_x + left);
        r->sy = (uint32_t)((int64_t)cmd->src_y + top);
    }
    r->width = (uint32_t)(right - left);
    r->height = (uint32_t)(bottom - top);
    return SP_RENDER_OK;
}

static uint16_t sp_read565(const uint8_t *p)
{
    return (uint16_t)((uint16_t)p[0] | (uint16_t)((uint16_t)p[1] << 8));
}

static void sp_write565(uint8_t *p, uint16_t value)
{
    p[0] = (uint8_t)(value & 255u);
    p[1] = (uint8_t)(value >> 8);
}

static uint32_t sp_blend_channel(uint32_t s, uint32_t d, uint32_t alpha)
{
    return (s * alpha + d * (255u - alpha) + 127u) / 255u;
}

static uint16_t sp_blend565(uint16_t src, uint16_t dst, uint8_t alpha)
{
    uint32_t r = sp_blend_channel((src >> 11) & 31u, (dst >> 11) & 31u, alpha);
    uint32_t g = sp_blend_channel((src >> 5) & 63u, (dst >> 5) & 63u, alpha);
    uint32_t b = sp_blend_channel(src & 31u, dst & 31u, alpha);
    return (uint16_t)((r << 11) | (g << 5) | b);
}

static void sp_draw_rect(sp_surface *dst, const sp_render_command *cmd,
                          const sp_clipped_rect *r)
{
    uint32_t y, x;
    for (y = 0; y < r->height; ++y) {
        uint8_t *d = dst->pixels + (size_t)(r->dy + y) * dst->pitch_bytes +
                     (size_t)r->dx * 2u;
        const uint8_t *s = NULL;
        if (r->src != NULL) {
            s = r->src->pixels + (size_t)(r->sy + y) * r->src->pitch_bytes +
                (size_t)r->sx * 2u;
        }
        for (x = 0; x < r->width; ++x) {
            uint16_t pixel = cmd->fill_color;
            uint8_t *dp = d + (size_t)x * 2u;
            if (cmd->op != SP_RENDER_FILL) {
                pixel = sp_read565(s + (size_t)x * 2u);
                /* Compare the original source value before alpha math. */
                if ((cmd->op == SP_RENDER_KEY ||
                     (cmd->op == SP_RENDER_ALPHA &&
                     (cmd->flags & SP_RENDER_FLAG_KEY_ENABLE) != 0)) &&
                    pixel == cmd->color_key) {
                    continue;
                }
                if (cmd->op == SP_RENDER_ALPHA) {
                    if (cmd->alpha == 0) {
                        continue;
                    }
                    if (cmd->alpha != 255) {
                        pixel = sp_blend565(pixel, sp_read565(dp), cmd->alpha);
                    }
                }
            }
            sp_write565(dp, pixel);
        }
    }
}

sp_render_status sp_sw_execute(sp_surface *dst,
                               const sp_asset_registry *assets,
                               const sp_render_list *list)
{
    size_t i;
    sp_clipped_rect rect;
    sp_render_status status;
    if (dst == NULL || list == NULL ||
        list->count > list->capacity ||
        list->capacity > SIZE_MAX / sizeof(*list->commands) ||
        (list->capacity != 0 && list->commands == NULL)) {
        return SP_RENDER_INVALID_ARGUMENT;
    }
    if (list->status != SP_RENDER_OK) {
        return list->status;
    }
    status = sp_validate_pixels(dst->pixels, dst->width, dst->height,
                                dst->pitch_bytes, dst->byte_size);
    if (status != SP_RENDER_OK) {
        return status;
    }
    /* Preflight the WHOLE list, so a later bad command cannot expose a
     * partially rendered frame. Metadata must remain immutable until return. */
    for (i = 0; i < list->count; ++i) {
        status = sp_clip_command(dst, assets, &list->commands[i], &rect);
        if (status != SP_RENDER_OK) {
            return status;
        }
    }
    for (i = 0; i < list->count; ++i) {
        status = sp_clip_command(dst, assets, &list->commands[i], &rect);
        if (status != SP_RENDER_OK) {
            return status;
        }
        sp_draw_rect(dst, &list->commands[i], &rect);
    }
    return SP_RENDER_OK;
}
