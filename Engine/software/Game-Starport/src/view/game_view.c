#include "sp/game_view.h"
#include "sp/armored_ray.h"
#include "sp/pixel_font.h"

#include <string.h>
#include <stdarg.h>

/* HUD formatting needs unsigned decimal values and literal text only. Keeping
 * it here avoids pulling allocation/stdio into the freestanding board image. */
static void sp_format_numbers(char *out, size_t capacity, const char *format, ...)
{
    size_t used=0;
    va_list args;
    va_start(args,format);
    while (*format) {
        char ch=*format++;
        if (ch=='%' && *format!='%') {
            unsigned width=0, count=0, value;
            char digits[10], pad=' ';
            if (*format=='0') { pad='0'; ++format; }
            while (*format>='0' && *format<='9') width=width*10u+(unsigned)(*format++-'0');
            if (*format!='u') break;
            ++format; value=va_arg(args,unsigned);
            do { digits[count++]=(char)('0'+value%10u); value/=10u; } while (value);
            while (width>count) { if (used+1<capacity) out[used]=pad; ++used; --width; }
            while (count) { if (used+1<capacity) out[used]=digits[--count]; else --count; ++used; }
        } else {
            if (ch=='%') ++format;
            if (used+1<capacity) out[used]=ch;
            ++used;
        }
    }
    va_end(args);
    if (capacity) out[used<capacity ? used : capacity-1]='\0';
}

#define SP_COLOR_BLACK UINT16_C(0x0000)
#define SP_COLOR_PANEL UINT16_C(0x1082)
#define SP_COLOR_WHITE UINT16_C(0xffff)
#define SP_COLOR_CYAN UINT16_C(0x07ff)
#define SP_COLOR_GREEN UINT16_C(0x07e0)
#define SP_COLOR_RED UINT16_C(0xf800)
#define SP_COLOR_YELLOW UINT16_C(0xffe0)

typedef struct sp_view_emit_context {
    const sp_view_config *config;
    sp_view_command_sink sink;
    void *user;
    uint8_t layer;
    /* 动画用 32 位刻度：RV32 上 64 位除法走 __udivdi3，每个敌人每帧数次（约 1% CPU）；
     * 只在 2^32 刻（约 828 天）后与 64 位结果不同。 */
    uint32_t tick;
    bool run_animation;
    sp_view_status status;
    uint16_t map_width, map_height; /* full map bounds, not camera viewport */
    const sp_game_snapshot *snapshot; /* Boss 激光、护盾等需要的全局状态 */
} sp_view_emit_context;

static bool sp_emit(sp_view_emit_context *ctx, const sp_render_command *command)
{
    if (ctx->status != SP_VIEW_OK) return false;
    if (!ctx->sink(command, ctx->user)) {
        ctx->status = SP_VIEW_CAPACITY;
        return false;
    }
    return true;
}

static bool sp_emit_fill(sp_view_emit_context *ctx, int32_t x, int32_t y,
                         uint32_t width, uint32_t height, uint16_t color)
{
    sp_render_command command;
    memset(&command, 0, sizeof(command));
    command.op = SP_RENDER_FILL;
    command.dst_x = x;
    command.dst_y = y;
    command.width = width;
    command.height = height;
    command.fill_color = color;
    return sp_emit(ctx, &command);
}

static bool sp_emit_copy_region(sp_view_emit_context *ctx, uint32_t asset,
                                int32_t src_x, int32_t src_y,
                                int32_t dst_x, int32_t dst_y,
                                uint32_t width, uint32_t height)
{
    sp_render_command command;
    if (asset == UINT32_MAX || width == 0u || height == 0u) return true;
    memset(&command, 0, sizeof(command));
    command.op = SP_RENDER_COPY;
    command.src_asset_id = asset;
    command.src_x = src_x;
    command.src_y = src_y;
    command.dst_x = dst_x;
    command.dst_y = dst_y;
    command.width = width;
    command.height = height;
    return sp_emit(ctx, &command);
}

static bool sp_emit_key_region(sp_view_emit_context *ctx, uint32_t asset,
                               int32_t src_x, int32_t src_y,
                               int32_t dst_x, int32_t dst_y,
                               uint32_t width, uint32_t height)
{
    sp_render_command command;
    int32_t left = 0, right = (int32_t)ctx->config->world_width;
    int32_t top = (int32_t)ctx->config->hud_height;
    int32_t bottom = top + (int32_t)ctx->config->world_height;
    int32_t cut;
    if (asset == UINT32_MAX || asset == 0u || width == 0u || height == 0u) return true;
    /* Clip SOURCE and destination together: FX cannot spill onto the HUD or
     * sample the neighbouring frame. It is not a resize/crop of the artwork. */
    if (dst_x < left) {
        cut = left - dst_x;
        if (cut >= (int32_t)width) return true;
        dst_x += cut; src_x += cut; width -= (uint32_t)cut;
    }
    if (dst_y < top) {
        cut = top - dst_y;
        if (cut >= (int32_t)height) return true;
        dst_y += cut; src_y += cut; height -= (uint32_t)cut;
    }
    if (dst_x >= right || dst_y >= bottom) return true;
    if (dst_x + (int32_t)width > right) width = (uint32_t)(right - dst_x);
    if (dst_y + (int32_t)height > bottom) height = (uint32_t)(bottom - dst_y);
    if (width == 0u || height == 0u) return true;
    memset(&command, 0, sizeof(command));
    command.op = SP_RENDER_KEY;
    command.src_asset_id = asset;
    command.src_x = src_x;
    command.src_y = src_y;
    command.dst_x = dst_x;
    command.dst_y = dst_y;
    command.width = width;
    command.height = height;
    command.color_key = ctx->config->assets.color_key;
    command.alpha = 255u;
    return sp_emit(ctx, &command);
}

static bool sp_emit_fx_frame(sp_view_emit_context *ctx, uint32_t asset,
                             uint32_t frame_count, uint32_t frame_size,
                             int32_t center_x, int32_t center_y,
                             uint32_t phase_seed, uint8_t alpha)
{
    sp_render_command command;
    uint32_t frame = 0u;
    if (asset == UINT32_MAX || frame_count == 0u || frame_size == 0u) return true;
    if (ctx->run_animation) frame = (uint32_t)(((ctx->tick / 4u) + phase_seed) % frame_count);
    memset(&command, 0, sizeof(command));
    command.op = alpha < UINT8_MAX ? SP_RENDER_ALPHA : SP_RENDER_KEY;
    command.flags = command.op == SP_RENDER_ALPHA ? SP_RENDER_FLAG_KEY_ENABLE : 0;
    command.src_asset_id = asset;
    command.src_x = (int32_t)(frame * frame_size);
    command.dst_x = center_x - (int32_t)frame_size / 2;
    command.dst_y = center_y - (int32_t)frame_size / 2;
    command.width = frame_size;
    command.height = frame_size;
    command.color_key = ctx->config->assets.color_key;
    command.alpha = alpha;
    return sp_emit(ctx, &command);
}

static uint32_t sp_asset_for_kind(const sp_view_asset_map *assets,
                                  sp_entity_kind kind)
{
    switch (kind) {
    case SP_ENTITY_PLAYER: return assets->player_asset;
    case SP_ENTITY_BOSS: return assets->boss_asset;
    case SP_ENTITY_CHASER: return assets->chaser_asset;
    case SP_ENTITY_SPRINTER: return assets->sprinter_asset;
    case SP_ENTITY_ARMORED: return assets->armored_asset;
    case SP_ENTITY_STEALTH: return assets->stealth_walk_asset;
    case SP_ENTITY_BOLT: return assets->bolt_asset;
    case SP_ENTITY_DRONE: return assets->drone_asset;
    case SP_ENTITY_SHOCKWAVE: return assets->shockwave_asset;
    case SP_ENTITY_XP_ORB: return assets->xp_orb_asset;
    case SP_ENTITY_EXPLOSION: return assets->explosion_asset;
    case SP_ENTITY_SHIELD: return assets->shield_asset;
    default: return UINT32_MAX;
    }
}

static bool sp_emit_text(sp_view_emit_context *ctx, int32_t x, int32_t y,
                         const char *text, uint16_t color, uint32_t scale);

static uint8_t sp_player_low_hp_state(const sp_entity_view *view)
{
    uint32_t ratio;
    if (view->kind != SP_ENTITY_PLAYER || view->max_hp == 0 || view->hp == 0) return 0;
    ratio = (uint32_t)view->hp * 100u / (uint32_t)view->max_hp;
    if (ratio <= 15u) return 2u;
    if (ratio <= 35u) return 1u;
    return 0u;
}

static uint8_t sp_snapshot_low_hp_state(const sp_game_snapshot *snapshot)
{
    uint32_t ratio;
    if (snapshot->player_max_hp == 0 || snapshot->player_hp == 0) return 0;
    ratio = (uint32_t)snapshot->player_hp * 100u / (uint32_t)snapshot->player_max_hp;
    if (ratio <= 15u) return 2u;
    if (ratio <= 35u) return 1u;
    return 0u;
}

/* V7C: individual 48px authored sprite pieces, with narrow source crops.
 * A 44px step joins all eight quantized directions without a seam. The
 * warning/beam remain texture-driven, not a runtime rectangle approximation.
 * 10 body segments cover the 440px gameplay ray (24..420px centers, ±24px).
 * Discrete rays remain exactly aligned with the core hit test. */
#define SP_RAY_TILE 48
#define SP_RAY_STEP 44
#define SP_RAY_COUNT 10

/* Bounds for the source-authored narrow *body* textures. Cardinal rays are
 * cropped to a 16px band; diagonal rays need their bounding square. No muzzle
 * or target reticle is cropped. A Python regression checks these assumptions
 * against all 6x8 source frames so edited art cannot silently get clipped. */
static bool sp_emit_ray_sprite(sp_view_emit_context *ctx, uint32_t asset,
                               uint32_t direction, uint32_t frame,
                               int32_t x, int32_t y, bool narrow)
{
    sp_render_command command;
    int32_t crop_x = 0, crop_y = 0;
    uint32_t width = SP_RAY_TILE, height = SP_RAY_TILE;
    int32_t dest_x = x - SP_RAY_TILE/2, dest_y = y - SP_RAY_TILE/2;
    if (narrow) {
        if (direction == 0u || direction == 4u) {
            crop_x = 16; width = 16;
        } else if (direction == 2u || direction == 6u) {
            crop_y = 16; height = 16;
        }
    }
    dest_x += crop_x; dest_y += crop_y;
    /* Crop SOURCE AND DESTINATION together. A screen clip alone is not enough:
     * a ray near the map edge can otherwise draw into off-map scenery or HUD.
     * The world rectangle is translated by camera and cosmetic screen shake. */
    {
        int32_t x0 = 0, y0 = (int32_t)ctx->config->hud_height;
        int32_t x1 = (int32_t)ctx->config->world_width;
        int32_t y1 = y0 + (int32_t)ctx->config->world_height;
        int32_t map_w = (int32_t)(ctx->map_width ? ctx->map_width : ctx->config->world_width);
        int32_t map_h = (int32_t)(ctx->map_height ? ctx->map_height : ctx->config->world_height);
        int32_t border_x = sp_armored_arena_min_x(map_w);
        int32_t border_y = sp_armored_arena_min_y(map_h);
        int32_t left = border_x - ctx->config->camera_x + ctx->config->world_shake_x;
        int32_t top = y0 + border_y - ctx->config->camera_y + ctx->config->world_shake_y;
        int32_t right = map_w - border_x - ctx->config->camera_x + ctx->config->world_shake_x;
        int32_t bottom = y0 + map_h - border_y - ctx->config->camera_y +
                         ctx->config->world_shake_y;
        int32_t cut;
        /* 无限地图没有墙，只裁剪到战斗区。 */
        if (!ctx->config->infinite_map) {
            if (left > x0) x0 = left;
            if (right < x1) x1 = right;
            if (top > y0) y0 = top;
            if (bottom < y1) y1 = bottom;
        }
        if (dest_x < x0) {
            cut = x0 - dest_x;
            if (cut >= (int32_t)width) return true;
            dest_x += cut; crop_x += cut; width -= (uint32_t)cut;
        }
        if (dest_y < y0) {
            cut = y0 - dest_y;
            if (cut >= (int32_t)height) return true;
            dest_y += cut; crop_y += cut; height -= (uint32_t)cut;
        }
        if (dest_x >= x1 || dest_y >= y1) return true;
        if (dest_x + (int32_t)width > x1) width = (uint32_t)(x1 - dest_x);
        if (dest_y + (int32_t)height > y1) height = (uint32_t)(y1 - dest_y);
        if (width == 0 || height == 0) return true;
    }
    memset(&command, 0, sizeof(command));
    command.op = SP_RENDER_KEY;
    command.src_asset_id = asset;
    command.dst_x = dest_x; command.dst_y = dest_y;
    command.src_x = (int32_t)(frame*SP_RAY_TILE) + crop_x;
    command.src_y = (int32_t)(direction*SP_RAY_TILE) + crop_y;
    command.width = width; command.height = height;
    command.color_key = ctx->config->assets.color_key;
    command.alpha = 255u;
    return sp_emit(ctx, &command);
}

static bool sp_emit_armored_ray(sp_view_emit_context *ctx, int32_t cx, int32_t cy,
                                uint32_t direction, uint32_t attack_state)
{
    uint32_t frame, asset;
    unsigned seg;
    int32_t tip_x, tip_y;
    int32_t map_x, map_y, range;
    if (attack_state < 2u) return true;
    if (direction >= 8u) return false;
    map_x = cx + ctx->config->camera_x - ctx->config->world_shake_x;
    map_y = cy - (int32_t)ctx->config->hud_height +
            ctx->config->camera_y - ctx->config->world_shake_y;
    range = ctx->config->infinite_map ? SP_ARMORED_RAY_MAX_LENGTH : sp_armored_ray_limit(map_x, map_y,
        ctx->map_width ? (int32_t)ctx->map_width : (int32_t)ctx->config->world_width,
        ctx->map_height ? (int32_t)ctx->map_height : (int32_t)ctx->config->world_height,
        direction);
    if (attack_state == 2u) {
        asset = ctx->config->assets.armored_warning_asset;
        frame = (uint32_t)((ctx->tick / 3u) % 4u);
    } else if (attack_state == 3u) {
        asset = ctx->config->assets.armored_warning_asset;
        frame = 5u;
    } else {
        asset = ctx->config->assets.armored_laser_asset;
        frame = attack_state == 5u ? 5u : 2u + (uint32_t)((ctx->tick / 2u) % 3u);
    }
    for (seg = 0u; seg < SP_RAY_COUNT; ++seg) {
        int32_t offset = 24 + (int32_t)seg * SP_RAY_STEP;
        int32_t x, y;
        if (offset > range + SP_RAY_TILE / 2) break;
        x = cx + (int32_t)((int64_t)sp_armored_ray_unit[direction][0] * offset / 1024);
        y = cy + (int32_t)((int64_t)sp_armored_ray_unit[direction][1] * offset / 1024);
        /* Stagger the effect phase across segments: brighter pulses visibly
         * travel down the ray instead of pulsing in a static tiled pattern. */
        uint32_t piece_frame = frame;
        if (attack_state == 4u)
            piece_frame = 2u + (uint32_t)((ctx->tick / 2u + seg) % 3u);
        if (!sp_emit_ray_sprite(ctx, asset, direction, piece_frame, x, y, true)) return false;
    }
    tip_x = cx + (int32_t)((int64_t)sp_armored_ray_unit[direction][0] * range / 1024);
    tip_y = cy + (int32_t)((int64_t)sp_armored_ray_unit[direction][1] * range / 1024);
    if (attack_state == 2u || attack_state == 3u) {
        /* Single distant tracking reticle, not a repeated target marker. */
        return sp_emit_ray_sprite(ctx, asset, direction, 4u, tip_x, tip_y, false);
    }
    if (attack_state == 4u) {
        if (!sp_emit_ray_sprite(ctx, asset, direction, 0u, cx, cy, false)) return false;
        if (!sp_emit_ray_sprite(ctx, asset, direction, 1u, tip_x, tip_y, false)) return false;
    }
    return true;
}

/* Boss 激光：判定半宽 7px，中层 14px 光带与判定严格一致，外层辉光只作装饰。
 * 预警期画出同宽的暗色危险带、两条边线和闪烁中线，玩家能精确看清躲避范围。
 * 特效图集 32px 一格：第 0 行光点，第 2 行竖向光束，第 3/8 行前/后端爆闪，
 * 第 5 行横向光束，第 6/7 行横向两端。 */
#define SP_BOSS_LASER_FX_TILE 32u
#define SP_BOSS_LASER_STEP 20
#define SP_BOSS_LASER_HALF 7

static bool sp_boss_fx_ready(const sp_view_emit_context *ctx)
{
    uint32_t fx = ctx->config->assets.boss_laser_fx_asset;
    return fx != 0u && fx != UINT32_MAX;
}

static bool sp_emit_boss_laser_vertical(sp_view_emit_context *ctx, int32_t cx,
                                        int32_t origin_y,
                                        int32_t top, int32_t bottom,
                                        bool warning, bool rear)
{
    int32_t length = bottom - top;
    uint32_t fx = ctx->config->assets.boss_laser_fx_asset;
    uint32_t base = ctx->run_animation ? (uint32_t)((ctx->tick / 2u) % 8u) : 0u;
    int32_t far_y = rear ? top : bottom;
    if (length <= 0) return true;
    if (warning) {
        uint16_t blink = ((ctx->tick / 3u) & 1u) != 0u ? SP_COLOR_WHITE : UINT16_C(0xA73F);
        if (!sp_emit_fill(ctx, cx - SP_BOSS_LASER_HALF, top, SP_BOSS_LASER_HALF * 2u,
                          (uint32_t)length, UINT16_C(0x2006)) ||
            !sp_emit_fill(ctx, cx - SP_BOSS_LASER_HALF, top, 1u, (uint32_t)length, UINT16_C(0x780F)) ||
            !sp_emit_fill(ctx, cx + SP_BOSS_LASER_HALF - 1, top, 1u, (uint32_t)length, UINT16_C(0x780F)) ||
            !sp_emit_fill(ctx, cx - 1, top, 2u, (uint32_t)length, blink))
            return false;
        if (sp_boss_fx_ready(ctx)) {
            return sp_emit_key_region(ctx, fx, (int32_t)(base * SP_BOSS_LASER_FX_TILE), 0,
                                      cx - 16, origin_y - 16, 32u, 32u) &&
                   sp_emit_key_region(ctx, fx, (int32_t)(((base + 3u) % 8u) * SP_BOSS_LASER_FX_TILE), 0,
                                      cx - 16, far_y - (rear ? 0 : 32), 32u, 32u);
        }
        return true;
    }
    {
        uint32_t pulse = ctx->run_animation ? (uint32_t)(ctx->tick % 3u) : 0u;
        uint32_t outer = SP_BOSS_LASER_HALF * 2u + 8u + pulse * 2u;
        int32_t flare_y = top + (int32_t)((ctx->tick * 9u) % (uint32_t)(length > 24 ? length - 24 : 1)) + 12;
        if (!sp_emit_fill(ctx, cx - (int32_t)(outer / 2u), top, outer, (uint32_t)length, UINT16_C(0x108A)) ||
            !sp_emit_fill(ctx, cx - SP_BOSS_LASER_HALF, top, SP_BOSS_LASER_HALF * 2u,
                          (uint32_t)length, UINT16_C(0x54DF)) ||
            !sp_emit_fill(ctx, cx - 3, top, 6u, (uint32_t)length, SP_COLOR_WHITE))
            return false;
        if (sp_boss_fx_ready(ctx)) {
            int32_t y;
            for (y = top + SP_BOSS_LASER_STEP / 2; y < bottom - SP_BOSS_LASER_STEP / 2; y += SP_BOSS_LASER_STEP) {
                uint32_t frame = (base + (uint32_t)((y - top) / SP_BOSS_LASER_STEP)) % 8u;
                if (!sp_emit_key_region(ctx, fx, (int32_t)(frame * SP_BOSS_LASER_FX_TILE),
                                        (int32_t)(2u * SP_BOSS_LASER_FX_TILE),
                                        cx - 16, y - 16, 32u, 32u)) return false;
            }
            return sp_emit_key_region(ctx, fx, (int32_t)(base * SP_BOSS_LASER_FX_TILE), 0,
                                      cx - 16, origin_y - 16, 32u, 32u) &&
                   sp_emit_key_region(ctx, fx, (int32_t)(((base + 4u) % 8u) * SP_BOSS_LASER_FX_TILE),
                                      (int32_t)((rear ? 8u : 3u) * SP_BOSS_LASER_FX_TILE),
                                      cx - 16, far_y - (rear ? 0 : 32), 32u, 32u) &&
                   sp_emit_key_region(ctx, fx, (int32_t)(((base + 2u) % 8u) * SP_BOSS_LASER_FX_TILE),
                                      (int32_t)((rear ? 8u : 3u) * SP_BOSS_LASER_FX_TILE),
                                      cx - 16, flare_y - 16, 32u, 32u);
        }
        return sp_emit_fill(ctx, cx - 10, flare_y - 3, 20u, 6u, UINT16_C(0x55FF));
    }
}

static bool sp_emit_boss_laser_horizontal(sp_view_emit_context *ctx, int32_t origin_x,
                                          int32_t cy, int32_t left, int32_t right,
                                          bool warning)
{
    int32_t length = right - left;
    uint32_t fx = ctx->config->assets.boss_laser_fx_asset;
    uint32_t base = ctx->run_animation ? (uint32_t)((ctx->tick / 2u) % 8u) : 0u;
    if (length <= 0) return true;
    if (warning) {
        uint16_t blink = ((ctx->tick / 3u) & 1u) != 0u ? SP_COLOR_WHITE : UINT16_C(0xA73F);
        return sp_emit_fill(ctx, left, cy - SP_BOSS_LASER_HALF, (uint32_t)length,
                            SP_BOSS_LASER_HALF * 2u, UINT16_C(0x2006)) &&
               sp_emit_fill(ctx, left, cy - SP_BOSS_LASER_HALF, (uint32_t)length, 1u, UINT16_C(0x780F)) &&
               sp_emit_fill(ctx, left, cy + SP_BOSS_LASER_HALF - 1, (uint32_t)length, 1u, UINT16_C(0x780F)) &&
               sp_emit_fill(ctx, left, cy - 1, (uint32_t)length, 2u, blink) &&
               (!sp_boss_fx_ready(ctx) ||
                (sp_emit_key_region(ctx, fx, (int32_t)(base * SP_BOSS_LASER_FX_TILE), 0,
                                    left, cy - 16, 32u, 32u) &&
                 sp_emit_key_region(ctx, fx, (int32_t)(((base + 3u) % 8u) * SP_BOSS_LASER_FX_TILE), 0,
                                    right - 32, cy - 16, 32u, 32u)));
    }
    {
        uint32_t pulse = ctx->run_animation ? (uint32_t)(ctx->tick % 3u) : 0u;
        uint32_t outer = SP_BOSS_LASER_HALF * 2u + 8u + pulse * 2u;
        int32_t flare_x = left + (int32_t)((ctx->tick * 9u) % (uint32_t)(length > 24 ? length - 24 : 1)) + 12;
        if (!sp_emit_fill(ctx, left, cy - (int32_t)(outer / 2u), (uint32_t)length, outer, UINT16_C(0x108A)) ||
            !sp_emit_fill(ctx, left, cy - SP_BOSS_LASER_HALF, (uint32_t)length,
                          SP_BOSS_LASER_HALF * 2u, UINT16_C(0x54DF)) ||
            !sp_emit_fill(ctx, left, cy - 3, (uint32_t)length, 6u, SP_COLOR_WHITE))
            return false;
        if (sp_boss_fx_ready(ctx)) {
            int32_t x;
            for (x = left + SP_BOSS_LASER_STEP / 2; x < right - SP_BOSS_LASER_STEP / 2; x += SP_BOSS_LASER_STEP) {
                uint32_t frame = (base + (uint32_t)((x - left) / SP_BOSS_LASER_STEP)) % 8u;
                if (!sp_emit_key_region(ctx, fx, (int32_t)(frame * SP_BOSS_LASER_FX_TILE),
                                        (int32_t)(5u * SP_BOSS_LASER_FX_TILE),
                                        x - 16, cy - 16, 32u, 32u)) return false;
            }
            return sp_emit_key_region(ctx, fx, (int32_t)(base * SP_BOSS_LASER_FX_TILE),
                                      (int32_t)(7u * SP_BOSS_LASER_FX_TILE), left, cy - 16, 32u, 32u) &&
                   sp_emit_key_region(ctx, fx, (int32_t)(base * SP_BOSS_LASER_FX_TILE),
                                      (int32_t)(6u * SP_BOSS_LASER_FX_TILE), right - 32, cy - 16, 32u, 32u) &&
                   sp_emit_key_region(ctx, fx, (int32_t)(((base + 2u) % 8u) * SP_BOSS_LASER_FX_TILE),
                                      (int32_t)((flare_x < origin_x ? 7u : 6u) * SP_BOSS_LASER_FX_TILE),
                                      flare_x - 16, cy - 16, 32u, 32u);
        }
        return sp_emit_fill(ctx, flare_x - 3, cy - 10, 6u, 20u, UINT16_C(0x55FF));
    }
}

/* 激光几何完全取自快照（模式、照射状态、每束相对 Boss 的水平偏移），
 * 与核心 sp_boss_laser_contact 的判定同源：竖束只朝 Boss 正面延伸，
 * 十字模式另有一条贯穿全场、过 Boss 中心的横束。 */
static bool sp_emit_boss_lasers(sp_view_emit_context *ctx, const sp_entity_view *view,
                                int32_t cx, int32_t cy)
{
    const sp_game_snapshot *s = ctx->snapshot;
    int32_t view_top = (int32_t)ctx->config->hud_height;
    int32_t view_bottom = view_top + (int32_t)ctx->config->world_height;
    bool rear = (view->reserved & UINT16_C(0x0080)) != 0u;
    bool warning;
    int32_t origin_y = cy + (rear ? -6 : 6);
    int32_t top, bottom;
    uint32_t beams, i;
    if (s == NULL || s->boss_laser_state == 0u || s->boss_laser_mode == SP_BOSS_LASER_NONE)
        return true;
    warning = s->boss_laser_state == 1u;
    beams = s->boss_laser_mode == SP_BOSS_LASER_TWIN ? 2u : 1u;
    top = rear ? view_top : (origin_y > view_top ? origin_y : view_top);
    bottom = rear ? (origin_y < view_bottom ? origin_y : view_bottom) : view_bottom;
    for (i = 0u; i < beams; ++i) {
        int32_t x = cx + s->boss_laser_dx[i];
        if (x < -16 || x >= (int32_t)ctx->config->world_width + 16 || top >= bottom) continue;
        if (!sp_emit_boss_laser_vertical(ctx, x, origin_y, top, bottom, warning, rear)) return false;
    }
    if (s->boss_laser_mode == SP_BOSS_LASER_CROSS &&
        cy >= view_top - SP_BOSS_LASER_HALF && cy < view_bottom + SP_BOSS_LASER_HALF) {
        if (!sp_emit_boss_laser_horizontal(ctx, cx, cy, 0, (int32_t)ctx->config->world_width, warning))
            return false;
    }
    return true;
}

static bool sp_emit_hollow_square(sp_view_emit_context *ctx, int32_t cx, int32_t cy,
                                  int32_t radius, int32_t thickness, uint16_t color)
{
    uint32_t side = (uint32_t)(radius * 2), t = (uint32_t)thickness;
    return sp_emit_fill(ctx, cx - radius, cy - radius, side, t, color) &&
           sp_emit_fill(ctx, cx - radius, cy + radius - thickness, side, t, color) &&
           sp_emit_fill(ctx, cx - radius, cy - radius, t, side, color) &&
           sp_emit_fill(ctx, cx + radius - thickness, cy - radius, t, side, color);
}

/* 阶段线护盾：8 枚护盾节点绕 Boss 旋转（半径 58px，16 个方位的 Q8 单位圆表），
 * 节点之间每隔一个点亮，护盾吸收命中时整体换成白色闪一下。 */
static bool sp_emit_boss_shield(sp_view_emit_context *ctx, int32_t cx, int32_t cy)
{
    static const int16_t unit[16][2] = {
        {256, 0}, {237, 98}, {181, 181}, {98, 237}, {0, 256}, {-98, 237}, {-181, 181}, {-237, 98},
        {-256, 0}, {-237, -98}, {-181, -181}, {-98, -237}, {0, -256}, {98, -237}, {181, -181}, {237, -98}
    };
    uint32_t spin = ctx->run_animation ? (uint32_t)((ctx->tick / 3u) % 16u) : 0u;
    bool flash = ctx->snapshot != NULL && (ctx->snapshot->boss_shield_hits & 1u) != 0u &&
                 ((ctx->tick / 2u) & 1u) != 0u;
    uint16_t outer = flash ? SP_COLOR_WHITE : UINT16_C(0x07FF);
    uint32_t k;
    for (k = 0u; k < 8u; ++k) {
        uint32_t i = (spin + k * 2u) % 16u;
        int32_t x = cx + unit[i][0] * 58 / 256;
        int32_t y = cy + unit[i][1] * 58 / 256;
        if (!sp_emit_fill(ctx, x - 4, y - 4, 8u, 8u, UINT16_C(0x0410)) ||
            !sp_emit_fill(ctx, x - 3, y - 3, 6u, 6u, outer) ||
            !sp_emit_fill(ctx, x - 1, y - 1, 2u, 2u, SP_COLOR_WHITE)) return false;
    }
    return true;
}

/* 按图层分桶的可见实体（静态存储：板端栈只有 4 KiB）。 */
static struct {
    const sp_entity_view *views[SP_GAME_MAX_ENTITIES];
    uint16_t next[SP_GAME_MAX_ENTITIES];
    uint16_t head[8], tail[8];
    uint16_t count;
} sp_layer_buckets;

static bool sp_bucket_entity(const sp_entity_view *view, void *user)
{
    (void)user;
    uint16_t n;
    uint8_t layer = view->layer;
    if (layer >= 8u || sp_layer_buckets.count >= SP_GAME_MAX_ENTITIES) return true;
    n = sp_layer_buckets.count++;
    sp_layer_buckets.views[n] = view;
    sp_layer_buckets.next[n] = UINT16_MAX;
    if (sp_layer_buckets.head[layer] == UINT16_MAX) sp_layer_buckets.head[layer] = n;
    else sp_layer_buckets.next[sp_layer_buckets.tail[layer]] = n;
    sp_layer_buckets.tail[layer] = n;
    return true;
}

static bool sp_emit_entity(const sp_entity_view *view, void *user)
{
    sp_view_emit_context *ctx = (sp_view_emit_context *)user;
    sp_render_command command;
    uint32_t asset;
    int32_t center_x;
    int32_t center_y;
    if (view->layer != ctx->layer) return true;
    asset = sp_asset_for_kind(&ctx->config->assets, view->kind);
    center_x = view->x / SP_GAME_FIXED_ONE - ctx->config->camera_x +
               ctx->config->world_shake_x;
    center_y = view->y / SP_GAME_FIXED_ONE - ctx->config->camera_y +
               ctx->config->hud_height + ctx->config->world_shake_y;
    /* Boss 弹：sprite_id 低 3 位选 6 色板之一，SP_BOSS_LOOK_LARGE 选 48px 大玉。
     * 图集第 0 行为 6 色板 x 2 帧 24px 小玉，y=24 起为 6 色板 48px 大玉。
     * 贴图缺失时退回纯色方点。 */
    if (view->kind == SP_ENTITY_BOSS_BULLET) {
        static const uint16_t fallback[SP_BOSS_LOOK_PALETTES] = {
            UINT16_C(0xFBE4), UINT16_C(0x5DFF), UINT16_C(0xB8BF),
            UINT16_C(0x47E8), UINT16_C(0xFEA0), UINT16_C(0xBFFF)
        };
        uint32_t bullet_asset = ctx->config->assets.boss_bullet_asset;
        uint32_t palette = (uint32_t)(view->sprite_id & 7u);
        bool large = (view->sprite_id & SP_BOSS_LOOK_LARGE) != 0u;
        int32_t half = large ? 24 : 12;
        uint32_t frame = ctx->run_animation ? (uint32_t)((ctx->tick / 5u + (uint32_t)view->handle.index) & 1u) : 0u;
        if (palette >= SP_BOSS_LOOK_PALETTES) palette = 0u;
        if (center_x < -half || center_x >= (int32_t)ctx->config->world_width + half ||
            center_y < (int32_t)ctx->config->hud_height - half ||
            center_y >= (int32_t)(ctx->config->world_height + ctx->config->hud_height) + half)
            return true;
        if (bullet_asset != 0u && bullet_asset != UINT32_MAX) {
            sp_render_command bullet;
            memset(&bullet, 0, sizeof(bullet));
            bullet.op = SP_RENDER_KEY;
            bullet.src_asset_id = bullet_asset;
            bullet.src_x = large ? (int32_t)(palette * 48u) : (int32_t)((palette * 2u + frame) * 24u);
            bullet.src_y = large ? 24 : 0;
            bullet.dst_x = center_x - half;
            bullet.dst_y = center_y - half;
            bullet.width = (uint32_t)(half * 2);
            bullet.height = (uint32_t)(half * 2);
            bullet.color_key = ctx->config->assets.color_key;
            return sp_emit(ctx, &bullet);
        }
        return sp_emit_fill(ctx, center_x - half / 4 - 1, center_y - half / 4 - 1,
                            (uint32_t)(half / 2 + 1), (uint32_t)(half / 2 + 1), fallback[palette]) &&
               sp_emit_fill(ctx, center_x - 1, center_y - 1, 3u, 3u, SP_COLOR_WHITE);
    }
    if (asset == UINT32_MAX) return true;
    /* 光束先于船体绘制，看起来从炮口下方射出；Boss 本体始终可见。 */
    if (view->kind == SP_ENTITY_BOSS && (view->flags & SP_ENTITY_DYING) == 0u &&
        !sp_emit_boss_lasers(ctx, view, center_x, center_y)) return false;
    /* Avoid spending draw commands on entities completely outside the view.
     * Include enough margin for the 320x320 burst and trailing score text. */
    /* Long-armored rays can reach the visible viewport from beyond 180px. */
    {
        int32_t margin = view->kind == SP_ENTITY_ARMORED ? 490 : 180;
        if (center_x < -margin || center_x > (int32_t)ctx->config->world_width + margin ||
            center_y < (int32_t)ctx->config->hud_height - margin ||
            center_y > (int32_t)(ctx->config->hud_height + ctx->config->world_height) + margin)
            return true;
    }
    if (view->kind == SP_ENTITY_EXPLOSION &&
        (view->sprite_id == SP_SPRITE_KILL_10 || view->sprite_id == SP_SPRITE_KILL_30)) {
        uint16_t age = view->animation_frame;
        const char *label = view->sprite_id == SP_SPRITE_KILL_30 ? "+30" : "+10";
        uint16_t color = view->sprite_id == SP_SPRITE_KILL_30 ?
            (age > 27u ? UINT16_C(0x3189) :
             age > 17u ? SP_COLOR_CYAN : SP_COLOR_WHITE) :
            (age > 27u ? UINT16_C(0x7360) :
             age > 17u ? UINT16_C(0xfca4) : SP_COLOR_YELLOW);
        int32_t y = center_y - 20 - (int32_t)(age / 2u);
        if (age > 34u && (age & 1u) != 0) return true;
        return sp_emit_text(ctx, center_x - 18, y, label, color, 2);
    }
    if (view->kind == SP_ENTITY_SPRINTER &&
        view->animation_frame == SP_ANIMATION_SPRINTER_WARNING) {
        if (!sp_emit_fx_frame(ctx, ctx->config->assets.sprinter_warning_fx_asset,
                              6u, 32u, center_x, center_y,
                              (uint32_t)view->handle.index, UINT8_MAX)) return false;
    }
    if (view->kind == SP_ENTITY_PLAYER &&
        (view->flags & SP_ENTITY_HIT_FLASH) != 0 &&
        (view->flags & SP_ENTITY_DYING) == 0) {
        int32_t marker_x = center_x - 2;
        int32_t marker_y = center_y - 2;
        uint32_t marker_width = 4;
        uint32_t marker_height = 4;
        switch (view->animation_frame) {
        case SP_PLAYER_HURT_RIGHT:
            marker_x = center_x + 8;
            marker_y = center_y - 2;
            marker_width = 8;
            marker_height = 4;
            break;
        case SP_PLAYER_HURT_DOWN:
            marker_x = center_x - 2;
            marker_y = center_y + 8;
            marker_width = 4;
            marker_height = 8;
            break;
        case SP_PLAYER_HURT_LEFT:
            marker_x = center_x - 16;
            marker_y = center_y - 2;
            marker_width = 8;
            marker_height = 4;
            break;
        case SP_PLAYER_HURT_UP:
            marker_x = center_x - 2;
            marker_y = center_y - 16;
            marker_width = 4;
            marker_height = 8;
            break;
        default:
            break;
        }
        if (!sp_emit_fill(ctx, marker_x, marker_y, marker_width,
                          marker_height, SP_COLOR_RED)) return false;
    }
    if (view->kind == SP_ENTITY_PLAYER &&
        (view->flags & SP_ENTITY_DYING) != 0) {
        if (!sp_emit_fill(ctx, center_x - 12, center_y - 12, 24, 2,
                          SP_COLOR_RED) ||
            !sp_emit_fill(ctx, center_x - 12, center_y + 10, 24, 2,
                          SP_COLOR_RED)) return false;
    }
    memset(&command, 0, sizeof(command));
    command.op = (view->alpha < UINT8_MAX ||
                   (view->flags & (SP_ENTITY_INVINCIBLE | SP_ENTITY_HIT_FLASH |
                                   SP_ENTITY_DYING)) != 0) ?
                 SP_RENDER_ALPHA : SP_RENDER_KEY;
    command.flags = command.op == SP_RENDER_ALPHA ? SP_RENDER_FLAG_KEY_ENABLE : 0;
    command.src_asset_id = asset;
    command.dst_x = center_x - (int32_t)view->width / 2;
    command.dst_y = center_y - (int32_t)view->height / 2;
    command.width = view->width;
    command.height = view->height;
    if (view->kind == SP_ENTITY_BOSS) {
        command.op = SP_RENDER_KEY;
        command.flags = 0u;
        command.width = 96u; command.height = 96u;
        command.dst_x = center_x - 48; command.dst_y = center_y - 48;
        command.src_x = (int32_t)((view->animation_frame % 8u) * 96u);
        command.src_y = (int32_t)((((view->reserved >> 8) % 6u) +
                                 ((view->reserved & UINT16_C(0x0080)) ? 6u : 0u)) * 96u);
        if ((view->reserved >> 8) == 6u || (view->reserved >> 8) == 7u) {
            uint32_t state = view->reserved >> 8;
            uint32_t row = state == 7u ? 2u :
                ((view->reserved & UINT16_C(0x0040)) != 0u ? 1u : 0u);
            if (ctx->config->assets.boss_cinematic_asset != 0u &&
                ctx->config->assets.boss_cinematic_asset != UINT32_MAX) {
                command.src_asset_id = ctx->config->assets.boss_cinematic_asset;
                command.src_y = (int32_t)(row * 96u);
            }
        }
        /* 死亡演出的连环爆炸阶段船体抖动，解体阶段停止抖动。 */
        if ((view->flags & SP_ENTITY_DYING) != 0u && (view->reserved >> 8) == 4u &&
            ctx->run_animation) {
            static const int8_t jitter_x[4] = {2, -2, 1, -1};
            static const int8_t jitter_y[4] = {-1, 1, 1, -1};
            command.dst_x += jitter_x[ctx->tick & 3u];
            command.dst_y += jitter_y[(ctx->tick >> 1) & 3u];
        }
    }
    /* Silver-haired operative: 6 action bands x 4 facing directions.
     * Authored 32x32 frames; the original 18x18 simulation hitbox is unchanged.
     * Atlas bands: idle(4), walk(6), run(6), shoot(6), hurt(3), death(4).
     * Direction rows: down, up, left, right. No runtime scaling/mirroring. */
    if (view->kind == SP_ENTITY_PLAYER) {
        uint32_t direction = (uint32_t)(view->sprite_id % 4u);
        uint32_t mode = 0u, frame = 0u;
        command.width = 32u; command.height = 32u;
        command.dst_x = center_x - 16; command.dst_y = center_y - 16;
        if ((view->flags & SP_ENTITY_DYING) != 0u) {
            mode = 5u;
            frame = ctx->config->title_animation_tick / 8u;
            if (frame > 3u) frame = 3u;
        } else if ((view->flags & SP_ENTITY_HIT_FLASH) != 0u) {
            mode = 4u;
            /* The source of damage defines the facing for the hurt pose. */
            switch (view->animation_frame) {
            case SP_PLAYER_HURT_UP: direction = 1u; break;
            case SP_PLAYER_HURT_LEFT: direction = 2u; break;
            case SP_PLAYER_HURT_RIGHT: direction = 3u; break;
            case SP_PLAYER_HURT_DOWN: direction = 0u; break;
            default: break;
            }
            if (ctx->run_animation) frame = (uint32_t)((ctx->tick / 4u) % 3u);
        } else if (ctx->run_animation && view->reserved > 0u) {
            mode = 3u;
            frame = (uint32_t)((12u - (view->reserved > 12u ? 12u : view->reserved)) / 2u);
            if (frame > 5u) frame = 5u;
        } else if (ctx->run_animation && (view->vx != 0 || view->vy != 0)) {
            int64_t vx = view->vx < 0 ? -(int64_t)view->vx : (int64_t)view->vx;
            int64_t vy = view->vy < 0 ? -(int64_t)view->vy : (int64_t)view->vy;
            /* Extra-fast movement selects RUN art, not a new movement mechanic. */
            mode = vx > INT64_C(4) * SP_GAME_FIXED_ONE ||
                   vy > INT64_C(4) * SP_GAME_FIXED_ONE ? 2u : 1u;
            frame = (uint32_t)((ctx->tick / (mode == 2u ? 4u : 6u)) % 6u);
        } else if (ctx->run_animation) {
            mode = 0u;
            frame = (uint32_t)((ctx->tick / 22u) % 4u); /* subtle standing idle */
        }
        command.src_x = (int32_t)(frame * 32u);
        command.src_y = (int32_t)((mode * 4u + direction) * 32u);
    }
    /* Animated enemy art is intentionally visual-only.  The sprite is 32x32
     * while chaser/sprinter/armored retain their 16x16/12x12/24x24 hitboxes.
     * A per-entity phase offset stops packs from marching in lockstep. */
    if (view->kind == SP_ENTITY_CHASER ||
        view->kind == SP_ENTITY_SPRINTER ||
        view->kind == SP_ENTITY_ARMORED ||
        view->kind == SP_ENTITY_STEALTH) {
        uint32_t speed = view->kind == SP_ENTITY_SPRINTER ? 5u :
                         view->kind == SP_ENTITY_CHASER ? 10u : 14u;
        uint32_t frame = 0u;
        if (ctx->run_animation) {
            frame = (uint32_t)(((ctx->tick / speed) +
                               view->handle.index) % 4u);
        }
        command.width = view->kind == SP_ENTITY_STEALTH ? 40u : 32u;
        command.height = view->kind == SP_ENTITY_STEALTH ? 40u : 32u;
        command.dst_x = center_x - (view->kind == SP_ENTITY_STEALTH ? 20 : 16);
        command.dst_y = center_y - (view->kind == SP_ENTITY_STEALTH ? 20 : 16);
        command.src_x = (int32_t)(frame * 32u);
        command.src_y = 0;
        if (view->kind == SP_ENTITY_ARMORED) {
            uint32_t direction = (uint32_t)(view->sprite_id % 8u);
            uint32_t attack_state = (uint32_t)view->animation_frame;
            /* Emit warning/beam BEFORE the robot so it appears to originate
             * beneath the cannon. The mech sprite never disappears. */
            if (!sp_emit_armored_ray(ctx, center_x, center_y,
                                     direction, attack_state)) return false;
            command.src_asset_id = ctx->config->assets.armored_asset;
            command.width = 48u; command.height = 48u;
            command.dst_x = center_x - 24; command.dst_y = center_y - 24;
            command.src_x = attack_state == 0u && ctx->run_animation ?
                (int32_t)((((ctx->tick / 6u) + view->handle.index) % 8u) * 48u) : 0;
            command.src_y = (int32_t)(direction * 48u);
        } else if (view->kind == SP_ENTITY_STEALTH) {
            if (view->sprite_id == 0u) {
                command.src_x = (int32_t)(frame * 40u);
            } else {
                uint32_t stealth_frame = (uint32_t)(((ctx->tick / 6u) + view->handle.index) % 4u);
                command.src_asset_id = ctx->config->assets.stealth_states_asset;
                command.src_x = (int32_t)(stealth_frame * 40u);
                command.src_y = view->sprite_id == 1u ? 0 : (view->sprite_id == 2u ? 40 : 80);
            }
        }
    }
    /* Attacks and impact flashes use real RGB565 sprite sheets, no geometry
     * approximations. Source coordinates select the exact animation frame.
     * The source image is never scaled by the renderer. */
    if (view->kind == SP_ENTITY_BOLT) {
        uint32_t frame = (uint32_t)((ctx->tick / 3u + view->handle.index) % 6u);
        sp_fixed abs_x = view->vx < 0 ? -view->vx : view->vx;
        sp_fixed abs_y = view->vy < 0 ? -view->vy : view->vy;
        uint32_t direction = abs_x >= abs_y ? (view->vx < 0 ? 2u : 0u) :
                                                    (view->vy < 0 ? 3u : 1u);
        uint32_t side = 16u;
        if (view->sprite_id == SP_BOLT_PIERCE) {
            command.src_asset_id = ctx->config->assets.bolt_pierce_asset;
            side = 24u; /* authored blue-violet projectile, never stretched */
        } else if (view->sprite_id == SP_BOLT_BLAST) {
            command.src_asset_id = ctx->config->assets.bolt_blast_asset;
            side = 24u; /* authored orange-red projectile, never stretched */
        }
        command.width = side; command.height = side;
        command.dst_x = center_x - (int32_t)side / 2;
        command.dst_y = center_y - (int32_t)side / 2;
        command.src_x = (int32_t)(side * frame);
        command.src_y = (int32_t)(side * direction);
    } else if (view->kind == SP_ENTITY_DRONE) {
        uint32_t frame = (uint32_t)((ctx->tick / 3u + view->handle.index) % 8u);
        command.width = 24; command.height = 24;
        command.dst_x = center_x - 12; command.dst_y = center_y - 12;
        command.src_x = (int32_t)(24u * frame);
    } else if (view->kind == SP_ENTITY_SHOCKWAVE) {
        /* 320px centered emergency burst: a real eight-frame RGB565 sheet. */
        command.src_asset_id = ctx->config->assets.burst_wave_asset;
        command.width = SP_BURST_DIAMETER;
        command.height = SP_BURST_DIAMETER;
        command.dst_x = center_x - (int32_t)SP_BURST_RADIUS;
        command.dst_y = center_y - (int32_t)SP_BURST_RADIUS;
        command.src_x = (int32_t)((view->animation_frame % 8u) * SP_BURST_DIAMETER);
    } else if (view->kind == SP_ENTITY_EXPLOSION) {
        uint32_t side = 32u;
        if (view->sprite_id == SP_SPRITE_BOLT_IMPACT) {
            command.src_asset_id = ctx->config->assets.bolt_impact_asset;
            side = 24u;
        } else if (view->sprite_id == SP_SPRITE_DRONE_IMPACT) {
            command.src_asset_id = ctx->config->assets.drone_impact_asset;
            side = 24u;
        } else if (view->sprite_id == SP_SPRITE_PLASMA_FIELD) {
            command.src_asset_id = ctx->config->assets.plasma_field_asset;
            side = 64u;
        } else if (view->sprite_id == SP_SPRITE_BLAST_EXPLOSION) {
            command.src_asset_id = ctx->config->assets.blast_explosion_asset;
            side = 96u;
        } else if (view->sprite_id == SP_SPRITE_STEALTH_CLOAK_IN) {
            command.src_asset_id = ctx->config->assets.stealth_cloak_in_asset;
            side = 48u;
        } else if (view->sprite_id == SP_SPRITE_STEALTH_CLOAK_OUT) {
            command.src_asset_id = ctx->config->assets.stealth_cloak_out_asset;
            side = 48u;
        }
        command.width = side; command.height = side;
        command.dst_x = center_x - (int32_t)side / 2;
        command.dst_y = center_y - (int32_t)side / 2;
        command.src_x = (int32_t)((view->animation_frame %
            6u) * side);
        if (view->sprite_id == SP_SPRITE_BOSS_SPARK) {
            /* 消弹火花：激光特效图集第 3 行 8 帧由大到小的闪光。 */
            if (!sp_boss_fx_ready(ctx))
                return sp_emit_fill(ctx, center_x - 2, center_y - 2, 4u, 4u, UINT16_C(0xFFE0));
            command.src_asset_id = ctx->config->assets.boss_laser_fx_asset;
            command.src_x = (int32_t)((view->animation_frame % 8u) * SP_BOSS_LASER_FX_TILE);
            command.src_y = (int32_t)(3u * SP_BOSS_LASER_FX_TILE);
        }
    }
    command.color_key = ctx->config->assets.color_key;
    command.alpha = (view->flags & SP_ENTITY_DYING) != 0 ? 96 :
                    (view->flags & SP_ENTITY_HIT_FLASH) != 0 ? 88 :
                    (view->flags & SP_ENTITY_INVINCIBLE) != 0 ? 120 : view->alpha;
    if (view->kind == SP_ENTITY_PLAYER && (view->flags & SP_ENTITY_DYING) == 0) {
        uint8_t low_hp = sp_player_low_hp_state(view);
        if (low_hp == 2u) {
            uint8_t blink = ((ctx->tick / 6u) & 1u) != 0 ? 120u : 184u;
            if (command.alpha > blink) command.alpha = blink;
        } else if (low_hp == 1u) {
            uint8_t blink = ((ctx->tick / 10u) & 1u) != 0 ? 168u : 224u;
            if (command.alpha > blink) command.alpha = blink;
        }
    }
    if (view->kind == SP_ENTITY_BOSS) {
        /* Boss 持续受击时不再整体半透明（原 88 会让船体在弹幕战里一直发虚），
         * 改为轻微闪烁；死亡演出先明暗闪动，解体时淡出。 */
        if ((view->flags & SP_ENTITY_DYING) != 0u)
            command.alpha = (view->reserved >> 8) == 5u ? 144u :
                            ((ctx->tick / 3u) & 1u) != 0u ? UINT8_MAX : 168u;
        else if ((view->flags & SP_ENTITY_HIT_FLASH) != 0u)
            command.alpha = ((ctx->tick / 2u) & 1u) != 0u ? UINT8_MAX : 208u;
        else
            command.alpha = UINT8_MAX;
    }
    if (command.alpha < UINT8_MAX) {
        /* Low-HP blinking can turn a previously opaque KEY sprite into
         * ALPHA. Keep the RGB565 transparency key active in that path too. */
        command.op = SP_RENDER_ALPHA;
        command.flags |= SP_RENDER_FLAG_KEY_ENABLE;
    }
    if (!sp_emit(ctx, &command)) return false;
    if (view->kind == SP_ENTITY_BOSS &&
        (view->flags & SP_ENTITY_DYING) == 0u) {
        /* Precise, sprite-sized overlays: don't recolor or scale the source
         * PNG. The two tiny muzzle lights react to the actual shot state. */
        uint16_t muzzle = view->sprite_id == 2u ? UINT16_C(0xDFFF) :
                          view->sprite_id == 1u ? UINT16_C(0x5DFF) :
                          UINT16_C(0x33D6);
        int32_t mx = view->sprite_id == 2u ? 2 : 0;
        if (!sp_emit_fill(ctx, center_x - 33 - mx, center_y - 7,
                          5u, 3u, muzzle) ||
            !sp_emit_fill(ctx, center_x + 28 + mx, center_y - 7,
                          5u, 3u, muzzle)) return false;
        if (view->sprite_id == 4u) {
            /* Phase-change core shock: two growing hollow squares, clipped
             * by the framebuffer; safe for C11/RGB565 and FPGA ports. */
            int32_t radius = 25 + (int32_t)((ctx->tick / 3u) % 14u);
            uint16_t c = ((ctx->tick / 4u) & 1u) != 0u ?
                UINT16_C(0x5DFF) : UINT16_C(0xB9BF);
            if (!sp_emit_hollow_square(ctx, center_x, center_y, radius, 2, c)) return false;
        }
        if (ctx->snapshot != NULL && ctx->snapshot->boss_phase == 4u &&
            ctx->snapshot->boss_transition_ticks == 0u) {
            /* 最终段：红色脉冲框向外扩散，提示核心过载。 */
            int32_t radius = 50 + (int32_t)((ctx->tick / 2u) % 12u);
            uint16_t c = ((ctx->tick / 5u) & 1u) != 0u ? SP_COLOR_RED : UINT16_C(0xFBE4);
            if (!sp_emit_hollow_square(ctx, center_x, center_y, radius, 2, c)) return false;
        }
        if (ctx->snapshot != NULL && ctx->snapshot->boss_shielded) {
            if (!sp_emit_boss_shield(ctx, center_x, center_y)) return false;
        }
    }
    if (view->kind == SP_ENTITY_PLAYER && ctx->snapshot != NULL &&
        ctx->snapshot->boss_max_hp != 0u && (view->flags & SP_ENTITY_DYING) == 0u) {
        /* 弹幕战显示判定点，大小与 Boss 小弹 5px 判定半径相当。 */
        if (!sp_emit_fill(ctx, center_x - 3, center_y - 3, 6u, 6u, SP_COLOR_RED) ||
            !sp_emit_fill(ctx, center_x - 2, center_y - 2, 4u, 4u, SP_COLOR_WHITE)) return false;
    }
    if ((view->flags & SP_ENTITY_SHIELDED) != 0) {
        return sp_emit_fx_frame(ctx, ctx->config->assets.armored_shield_fx_asset,
                                6u, 32u, center_x, center_y,
                                (uint32_t)view->handle.index, 216u);
    }
    return true;
}

static bool sp_emit_text(sp_view_emit_context *ctx, int32_t x, int32_t y,
                         const char *text, uint16_t color, uint32_t scale)
{
    static const char alphabet[] = SP_FONT_ALPHABET;
    static const uint16_t colors[] = SP_FONT_COLORS;
    size_t row = 0;
    sp_render_command command = {0};
    while (row < sizeof(colors) / sizeof(colors[0]) && colors[row] != color) ++row;
    if (row == sizeof(colors) / sizeof(colors[0]) || scale == 0 || scale > SP_FONT_MAX_SCALE) {
        ctx->status = SP_VIEW_INVALID_ARGUMENT;
        return false;
    }
    command.op = SP_RENDER_KEY;
    command.src_asset_id = ctx->config->assets.hud_font_asset;
    command.src_y = (int32_t)(SP_FONT_DEBUG_HEIGHT + row * SP_FONT_COLOR_HEIGHT +
                              7u * scale * (scale - 1u) / 2u);
    command.dst_x = x; command.dst_y = y;
    command.width = 5u * scale; command.height = 7u * scale;
    command.color_key = ctx->config->assets.color_key;
    command.alpha = UINT8_MAX;
    while (*text) {
        char c = *text++;
        const char *glyph = alphabet;
        while (*glyph && *glyph != c) ++glyph;
        /* Unsupported characters were blank in the original 5x7 font. */
        if (*glyph && c != ' ') {
            command.src_x = (int32_t)((size_t)(glyph - alphabet) * 5u * scale);
            if (!sp_emit(ctx, &command)) return false;
        }
        command.dst_x += (int32_t)(6u * scale);
    }
    return true;
}

/* 无限地图：不保存区块表，也不分配内存。地板按绝对世界坐标循环平铺，
 * 每个 256px 区块由坐标哈希决定是否放一个建筑，回到同一位置画面一致。
 * 地板图是 256px 细节 2x2 平铺成的 512px 块，建筑 80px；比例与固定地图背景一致。 */
#define SP_MAP_TILE 512
#define SP_MAP_TILE_SHIFT 9
#define SP_MAP_CELL 256
#define SP_MAP_CELL_SHIFT 8
#define SP_MAP_PREFAB 80
#define SP_MAP_PREFAB_MIN 64    /* 建筑在区块内的最小偏移 */
#define SP_MAP_PREFAB_SPAN 64   /* 偏移随机范围，建筑最远到 64+63+80=207 < 256 */
#define SP_MAP_PREFAB_KINDS 6u

/* 向下取整除以 2^shift，不用 64 位除法（RV32 上是 libgcc 慢调用）且不依赖负数右移。 */
static int64_t sp_map_floor_div(int64_t n, unsigned shift)
{
    return n >= 0 ? (int64_t)((uint64_t)n >> shift) : -(int64_t)(((uint64_t)(-(n + 1)) >> shift) + 1u);
}

static uint32_t sp_scene_hash(int64_t cx, int64_t cy, uint32_t seed)
{
    uint64_t a = (uint64_t)cx * UINT64_C(0x9e3779b185ebca87) ^
                 (uint64_t)cy * UINT64_C(0xc2b2ae3d27d4eb4f) ^ seed;
    a ^= a >> 33;
    a *= UINT64_C(0xff51afd7ed558ccd);
    a ^= a >> 33;
    a *= UINT64_C(0xc4ceb9fe1a85ec53);
    a ^= a >> 33;
    return (uint32_t)a;
}

/* 源与目标同步裁剪到战斗区：不覆盖 HUD，也不读出图集边界。 */
static bool sp_emit_map_piece(sp_view_emit_context *ctx, uint32_t asset,
                              int32_t sx, int32_t sy, int64_t dx, int64_t dy,
                              uint32_t w, uint32_t h, bool keyed)
{
    const int64_t right = ctx->config->world_width;
    const int64_t top = ctx->config->hud_height;
    const int64_t bottom = top + ctx->config->world_height;
    int64_t sx0 = sx, sy0 = sy, rx = dx + w, by = dy + h;
    sp_render_command cmd;
    if (dx >= right || rx <= 0 || dy >= bottom || by <= top) return true;
    if (dx < 0) { sx0 -= dx; dx = 0; }
    if (dy < top) { sy0 += top - dy; dy = top; }
    if (rx > right) rx = right;
    if (by > bottom) by = bottom;
    memset(&cmd, 0, sizeof(cmd));
    cmd.op = keyed ? SP_RENDER_KEY : SP_RENDER_COPY;
    cmd.src_asset_id = asset;
    cmd.src_x = (int32_t)sx0; cmd.src_y = (int32_t)sy0;
    cmd.dst_x = (int32_t)dx; cmd.dst_y = (int32_t)dy;
    cmd.width = (uint32_t)(rx - dx); cmd.height = (uint32_t)(by - dy);
    cmd.color_key = ctx->config->assets.color_key;
    cmd.alpha = UINT8_MAX;
    return sp_emit(ctx, &cmd);
}

static bool sp_emit_endless_map(sp_view_emit_context *ctx)
{
    const sp_view_config *c = ctx->config;
    const int64_t cam_x = c->map_origin_x + c->camera_x - c->world_shake_x;
    const int64_t cam_y = c->map_origin_y + c->camera_y - c->world_shake_y;
    const int64_t top = c->hud_height;
    int64_t tx, ty;
    /* 960x476 视野最多 3x2 块地板，像素量与原整屏背景复制相同。 */
    for (ty = sp_map_floor_div(cam_y, SP_MAP_TILE_SHIFT);
         ty <= sp_map_floor_div(cam_y + c->world_height - 1, SP_MAP_TILE_SHIFT); ++ty)
        for (tx = sp_map_floor_div(cam_x, SP_MAP_TILE_SHIFT);
             tx <= sp_map_floor_div(cam_x + c->world_width - 1, SP_MAP_TILE_SHIFT); ++tx)
            if (!sp_emit_map_piece(ctx, c->assets.floor_tile_asset, 0, 0,
                                   tx * SP_MAP_TILE - cam_x, ty * SP_MAP_TILE - cam_y + top,
                                   SP_MAP_TILE, SP_MAP_TILE, false)) return false;
    /* 只遍历建筑可能与视野相交的区块（建筑占区块内 [64,207]），最多 6x4 次哈希。 */
    for (ty = sp_map_floor_div(cam_y - (SP_MAP_PREFAB_MIN + SP_MAP_PREFAB_SPAN + SP_MAP_PREFAB - 1), SP_MAP_CELL_SHIFT);
         ty <= sp_map_floor_div(cam_y + c->world_height - 1 - SP_MAP_PREFAB_MIN, SP_MAP_CELL_SHIFT); ++ty) {
        for (tx = sp_map_floor_div(cam_x - (SP_MAP_PREFAB_MIN + SP_MAP_PREFAB_SPAN + SP_MAP_PREFAB - 1), SP_MAP_CELL_SHIFT);
             tx <= sp_map_floor_div(cam_x + c->world_width - 1 - SP_MAP_PREFAB_MIN, SP_MAP_CELL_SHIFT); ++tx) {
            uint32_t h = sp_scene_hash(tx, ty, c->map_seed);
            int64_t px, py;
            if ((h & 3u) != 0u) continue; /* 约四分之一区块有建筑 */
            px = tx * SP_MAP_CELL + SP_MAP_PREFAB_MIN + (int64_t)((h >> 8) & (SP_MAP_PREFAB_SPAN - 1));
            py = ty * SP_MAP_CELL + SP_MAP_PREFAB_MIN + (int64_t)((h >> 16) & (SP_MAP_PREFAB_SPAN - 1));
            if (!sp_emit_map_piece(ctx, c->assets.scenery_asset,
                                   (int32_t)(((h >> 2) % SP_MAP_PREFAB_KINDS) * SP_MAP_PREFAB), 0,
                                   px - cam_x, py - cam_y + top,
                                   SP_MAP_PREFAB, SP_MAP_PREFAB, true)) return false;
        }
    }
    return true;
}

static bool sp_emit_background(sp_view_emit_context *ctx)
{
    sp_render_command command;
    if (ctx->config->infinite_map) return sp_emit_endless_map(ctx);
    memset(&command, 0, sizeof(command));
    command.op = SP_RENDER_COPY;
    command.src_asset_id = ctx->config->assets.background_asset;
    /* Source rectangle stays within the 4px-padded background texture. */
    command.src_x = (int32_t)ctx->config->background_margin +
                    ctx->config->camera_x - ctx->config->world_shake_x;
    command.src_y = (int32_t)ctx->config->background_margin +
                    ctx->config->camera_y - ctx->config->world_shake_y;
    command.dst_y = ctx->config->hud_height;
    command.width = ctx->config->world_width;
    command.height = ctx->config->world_height;
    return sp_emit(ctx, &command);
}

typedef struct sp_ui_patch {
    int32_t src_x, src_y;
    uint32_t width, height;
    uint8_t left, right, top, bottom;
} sp_ui_patch;

static uint32_t sp_min_u32(uint32_t a, uint32_t b)
{
    return a < b ? a : b;
}

static bool sp_emit_repeat_region(sp_view_emit_context *ctx, uint32_t asset,
                                  int32_t src_x, int32_t src_y,
                                  uint32_t tile_w, uint32_t tile_h,
                                  int32_t dst_x, int32_t dst_y,
                                  uint32_t dst_w, uint32_t dst_h)
{
    uint32_t y = 0u;
    if (tile_w == 0u || tile_h == 0u || dst_w == 0u || dst_h == 0u) return true;
    while (y < dst_h) {
        uint32_t h = sp_min_u32(tile_h, dst_h - y);
        uint32_t x = 0u;
        while (x < dst_w) {
            uint32_t w = sp_min_u32(tile_w, dst_w - x);
            if (!sp_emit_copy_region(ctx, asset, src_x, src_y,
                                     dst_x + (int32_t)x, dst_y + (int32_t)y,
                                     w, h)) return false;
            x += w;
        }
        y += h;
    }
    return true;
}

static bool sp_emit_nine_patch(sp_view_emit_context *ctx, uint32_t asset,
                               const sp_ui_patch *patch,
                               int32_t dst_x, int32_t dst_y,
                               uint32_t dst_w, uint32_t dst_h)
{
    uint32_t left, right, top, bottom, src_mid_w, src_mid_h, dst_mid_w, dst_mid_h;
    if (asset == 0u || patch == NULL || dst_w == 0u || dst_h == 0u) return true;
    left = patch->left;
    right = patch->right;
    top = patch->top;
    bottom = patch->bottom;
    if (left + right > dst_w) {
        left = dst_w / 2u;
        right = dst_w - left;
    }
    if (top + bottom > dst_h) {
        top = dst_h / 2u;
        bottom = dst_h - top;
    }
    src_mid_w = patch->width - patch->left - patch->right;
    src_mid_h = patch->height - patch->top - patch->bottom;
    dst_mid_w = dst_w - left - right;
    dst_mid_h = dst_h - top - bottom;
    if (!sp_emit_copy_region(ctx, asset, patch->src_x, patch->src_y,
                             dst_x, dst_y, left, top) ||
        !sp_emit_copy_region(ctx, asset,
                             patch->src_x + (int32_t)(patch->width - patch->right),
                             patch->src_y,
                             dst_x + (int32_t)(dst_w - right), dst_y,
                             right, top) ||
        !sp_emit_copy_region(ctx, asset,
                             patch->src_x,
                             patch->src_y + (int32_t)(patch->height - patch->bottom),
                             dst_x, dst_y + (int32_t)(dst_h - bottom),
                             left, bottom) ||
        !sp_emit_copy_region(ctx, asset,
                             patch->src_x + (int32_t)(patch->width - patch->right),
                             patch->src_y + (int32_t)(patch->height - patch->bottom),
                             dst_x + (int32_t)(dst_w - right),
                             dst_y + (int32_t)(dst_h - bottom),
                             right, bottom)) return false;
    if (dst_mid_w > 0u) {
        if (!sp_emit_repeat_region(ctx, asset,
                                   patch->src_x + patch->left, patch->src_y,
                                   src_mid_w, patch->top,
                                   dst_x + (int32_t)left, dst_y,
                                   dst_mid_w, top) ||
            !sp_emit_repeat_region(ctx, asset,
                                   patch->src_x + patch->left,
                                   patch->src_y + (int32_t)(patch->height - patch->bottom),
                                   src_mid_w, patch->bottom,
                                   dst_x + (int32_t)left,
                                   dst_y + (int32_t)(dst_h - bottom),
                                   dst_mid_w, bottom)) return false;
    }
    if (dst_mid_h > 0u) {
        if (!sp_emit_repeat_region(ctx, asset,
                                   patch->src_x,
                                   patch->src_y + patch->top,
                                   patch->left, src_mid_h,
                                   dst_x, dst_y + (int32_t)top,
                                   left, dst_mid_h) ||
            !sp_emit_repeat_region(ctx, asset,
                                   patch->src_x + (int32_t)(patch->width - patch->right),
                                   patch->src_y + patch->top,
                                   patch->right, src_mid_h,
                                   dst_x + (int32_t)(dst_w - right),
                                   dst_y + (int32_t)top,
                                   right, dst_mid_h)) return false;
    }
    if (dst_mid_w > 0u && dst_mid_h > 0u) {
        if (!sp_emit_repeat_region(ctx, asset,
                                   patch->src_x + patch->left,
                                   patch->src_y + patch->top,
                                   src_mid_w, src_mid_h,
                                   dst_x + (int32_t)left,
                                   dst_y + (int32_t)top,
                                   dst_mid_w, dst_mid_h)) return false;
    }
    return true;
}

/* HUD 拆成静态与动态两部分。两者一起画时命令顺序与原来完全相同；平台预渲染
 * 静态层后，每帧只画动态部分。动态部分与后画的静态内容在屏幕上互不重叠
 * （动态文字都在第 3 块面板左侧），进度条填充后补画被盖住的刻度，所以叠在静态层
 * 上与逐条绘制逐像素一致（tests/test_hud_static.c 对照验证）。 */
#define SP_HUD_STATIC 1u
#define SP_HUD_DYNAMIC 2u

static bool sp_emit_progress_bar(sp_view_emit_context *ctx, int32_t x, int32_t y,
                                 uint32_t width, uint32_t height,
                                 uint32_t filled, uint16_t fill_color,
                                 uint16_t glow_color, unsigned parts)
{
    uint32_t inner_w, inner_h, draw, tick;
    if (width < 6u || height < 6u) return true;
    if ((parts & SP_HUD_STATIC) &&
        (!sp_emit_fill(ctx, x, y, width, height, UINT16_C(0x18c3)) ||
         !sp_emit_fill(ctx, x + 1, y + 1, width - 2u, height - 2u, SP_COLOR_BLACK) ||
         !sp_emit_fill(ctx, x + 1, y + 1, width - 2u, 1u, UINT16_C(0x4a69)) ||
         !sp_emit_fill(ctx, x + 1, y + (int32_t)height - 2, width - 2u, 1u, UINT16_C(0x0841))))
        return false;
    inner_w = width - 4u;
    inner_h = height - 4u;
    draw = filled > inner_w ? inner_w : filled;
    if ((parts & SP_HUD_DYNAMIC) && draw > 0u &&
        (!sp_emit_fill(ctx, x + 2, y + 2, draw, inner_h, fill_color) ||
         !sp_emit_fill(ctx, x + 2, y + 2, draw, 1u, glow_color))) return false;
    for (tick = 12u; tick + 1u < inner_w; tick += 14u) {
        /* 只画动态部分时，静态层里的刻度只有被填充盖住的那些需要补画。 */
        if (!(parts & SP_HUD_STATIC) && tick >= draw) break;
        if (!sp_emit_fill(ctx, x + 2 + (int32_t)tick, y + 2, 1u, inner_h,
                          UINT16_C(0x2104))) return false;
    }
    return true;
}

static bool sp_emit_hud_parts(sp_view_emit_context *ctx, const sp_game_snapshot *snapshot,
                              unsigned parts)
{
    {
        static const sp_ui_patch module = {0, 0, 48u, 48u, 8u, 8u, 8u, 8u};
        const bool fixed = (parts & SP_HUD_STATIC) != 0u, live = (parts & SP_HUD_DYNAMIC) != 0u;
        uint32_t hp_fill, xp_fill, cd_fill;
        uint32_t cd_available;
        char hp_text[24], xp_text[24], score_text[20], graze_text[20], cd_text[20];
        /* At the canonical PC resolution each 32px row has two 304px modules,
         * separated by a 16px gutter. Icons stay EXACTLY 16x16; bar frames,
         * fills and values each own a non-overlapping pixel rectangle. */
        const int32_t p0 = 8, p1 = 328;
        if (fixed &&
            (!sp_emit_fill(ctx, 0, 0, ctx->config->framebuffer_width, SP_VIEW_HUD_STATIC_HEIGHT, UINT16_C(0x0841)) ||
             !sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                 &module, p0, 3, 304u, 27u) ||
             !sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                 &module, p1, 3, 304u, 27u) ||
             !sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                 &module, p0, 34, 304u, 27u) ||
             !sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                 &module, p1, 34, 304u, 27u))) return false;
        if (fixed &&
            (!sp_emit_copy_region(ctx, ctx->config->assets.ui_components_asset,
                                  144, 0, 16, 9, 16u, 16u) ||
             !sp_emit_copy_region(ctx, ctx->config->assets.ui_components_asset,
                                  160, 0, 336, 9, 16u, 16u) ||
             !sp_emit_copy_region(ctx, ctx->config->assets.ui_components_asset,
                                  176, 0, 16, 39, 16u, 16u) ||
             !sp_emit_copy_region(ctx, ctx->config->assets.ui_components_asset,
                                  144, 48, 336, 39, 16u, 16u))) return false;
        hp_fill = snapshot->player_max_hp == 0u ? 0u :
            (uint32_t)((uint64_t)snapshot->player_hp * 142u /
                       snapshot->player_max_hp);
        xp_fill = snapshot->experience_to_next == 0u ? 0u :
            (uint32_t)((uint64_t)snapshot->experience * 142u /
                       snapshot->experience_to_next);
        cd_available = snapshot->burst_cooldown_total > snapshot->burst_cooldown ?
            (uint32_t)(snapshot->burst_cooldown_total - snapshot->burst_cooldown) : 0u;
        cd_fill = snapshot->burst_cooldown_total == 0u ? 124u :
            (uint32_t)((uint64_t)cd_available * 124u /
                       snapshot->burst_cooldown_total);
        if (hp_fill > 142u) hp_fill = 142u;
        if (xp_fill > 142u) xp_fill = 142u;
        if (cd_fill > 124u) cd_fill = 124u;
        if (fixed &&
            (!sp_emit_text(ctx, 43, 10, "HP", UINT16_C(0xc6db), 2) ||
             !sp_emit_text(ctx, 363, 10, "XP", UINT16_C(0xc6db), 2) ||
             !sp_emit_text(ctx, 43, 43, "SCORE", UINT16_C(0xc6db), 1) ||
             !sp_emit_text(ctx, 363, 43, "BURST", UINT16_C(0xc6db), 1))) return false;
        if (!sp_emit_progress_bar(ctx, 88, 10, 146u, 14u, hp_fill,
                                  UINT16_C(0xb38f), UINT16_C(0xe535), parts) ||
            !sp_emit_progress_bar(ctx, 408, 10, 146u, 14u, xp_fill,
                                  UINT16_C(0x3516), UINT16_C(0x8e5b), parts) ||
            !sp_emit_progress_bar(ctx, 418, 43, 128u, 14u, cd_fill,
                                  snapshot->burst_cooldown == 0u ?
                                     UINT16_C(0xad91) : UINT16_C(0x3492),
                                  UINT16_C(0xb63a), parts)) return false;
        if (live) {
            sp_format_numbers(hp_text, sizeof(hp_text), "%u/%u",
                     (unsigned)snapshot->player_hp,
                     (unsigned)snapshot->player_max_hp);
            sp_format_numbers(xp_text, sizeof(xp_text), "%u%%",
                     (unsigned)(snapshot->experience_to_next == 0u ? 0u :
                     (uint32_t)((uint64_t)snapshot->experience * 100u /
                                snapshot->experience_to_next)));
            sp_format_numbers(score_text, sizeof(score_text), "%08u", (unsigned)snapshot->score);
            sp_format_numbers(graze_text, sizeof(graze_text), "GZ %04u", (unsigned)(snapshot->graze_count % 10000u));
            if (snapshot->burst_cooldown_total == 0u ||
                snapshot->burst_cooldown == 0u) {
                sp_format_numbers(cd_text, sizeof(cd_text), "READY");
            } else {
                sp_format_numbers(cd_text, sizeof(cd_text), "%u%%",
                         (unsigned)((uint64_t)cd_available * 100u /
                                    snapshot->burst_cooldown_total));
            }
            if (!sp_emit_text(ctx, 242, 13, hp_text, SP_COLOR_WHITE, 1) ||
                !sp_emit_text(ctx, 562, 13, xp_text, SP_COLOR_WHITE, 1) ||
                !sp_emit_text(ctx, 113, 41, score_text, SP_COLOR_WHITE, 2) ||
                !sp_emit_text(ctx, 224, 45, graze_text, UINT16_C(0x8E7F), 1) ||
                !sp_emit_text(ctx, 554, 45, cd_text,
                              snapshot->burst_cooldown == 0u ?
                                  UINT16_C(0xe535) : SP_COLOR_WHITE, 1)) return false;
            if (snapshot->bolt_mode != SP_BOLT_NORMAL || snapshot->drone_mode == SP_DRONE_HUNT) {
                const char *bolt_name = snapshot->bolt_mode == SP_BOLT_PIERCE ? "PIERCE" :
                                        snapshot->bolt_mode == SP_BOLT_BLAST ? "BLAST" : "NORMAL";
                if (!sp_emit_text(ctx, 230, 54, bolt_name, UINT16_C(0x7e39), 1)) return false;
                if (snapshot->drone_mode == SP_DRONE_HUNT &&
                    !sp_emit_text(ctx, 270, 54, "HUNT", UINT16_C(0xadd8), 1)) return false;
            }
        }
        {
            uint32_t seconds = snapshot->remaining_ticks / SP_GAME_TICK_HZ;
            char time_text[24], level_text[24];
            if (fixed && !sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                             &module, 648, 3, 304u, 58u)) return false;
            /* Boss 战时右侧模块由 sp_emit_boss_panel 整块接管。 */
            if (live && snapshot->boss_max_hp == 0u) {
                sp_format_numbers(time_text, sizeof(time_text), "%02u:%02u", (unsigned)(seconds/60u), (unsigned)(seconds%60u));
                sp_format_numbers(level_text, sizeof(level_text), "LEVEL %u", (unsigned)snapshot->player_level);
                if (!sp_emit_text(ctx, 665, 13, "SURVIVE", SP_COLOR_CYAN, 1) ||
                    !sp_emit_text(ctx, 800, 12, time_text, SP_COLOR_WHITE, 2) ||
                    !sp_emit_text(ctx, 665, 38, level_text, SP_COLOR_WHITE, 1)) return false;
            }
            if (fixed &&
                (!sp_emit_text(ctx, 780, 38, "Y / SHIFT  DASH", UINT16_C(0x8e7f), 1) ||
                 !sp_emit_text(ctx, 665, 50, "AUTO FIRE   X / SPACE  BURST", UINT16_C(0x8e7f), 1))) return false;
        }
        return true;
    }
}

static bool sp_emit_hud(sp_view_emit_context *ctx, const sp_game_snapshot *snapshot)
{
    uint32_t layer = ctx->config->assets.hud_static_asset;
    if (layer == 0u) return sp_emit_hud_parts(ctx, snapshot, SP_HUD_STATIC | SP_HUD_DYNAMIC);
    /* 静态层不透明地盖住整条 HUD，与逐条绘制时第一条底色的作用相同。 */
    return sp_emit_copy_region(ctx, layer, 0, 0, 0, 0,
                               ctx->config->framebuffer_width, SP_VIEW_HUD_STATIC_HEIGHT) &&
           sp_emit_hud_parts(ctx, snapshot, SP_HUD_DYNAMIC);
}

/* Tiered pixel-art damage vignette: deliberately thin so it does not cover
 * projectiles in a dense demonstration. No full-screen alpha overlay or
 * postprocessing ghost trail (which previously caused magenta outlines). */
static bool sp_emit_low_hp_warning(sp_view_emit_context *ctx,
                                   const sp_game_snapshot *snapshot)
{
    uint8_t state = sp_snapshot_low_hp_state(snapshot);
    int32_t top = (int32_t)ctx->config->hud_height;
    int32_t height = (int32_t)ctx->config->world_height;
    int32_t width = (int32_t)ctx->config->world_width;
    uint16_t dark = state == 2u ? UINT16_C(0x4000) : UINT16_C(0x3000);
    uint16_t bright = state == 2u ? UINT16_C(0xa083) : UINT16_C(0x6802);
    uint32_t phase = (uint32_t)(ctx->tick / (state == 2u ? 5u : 14u));
    int32_t thickness = state == 2u ? 5 : 3;
    uint32_t i;
    if (state == 0u) return true;
    if (!sp_emit_fill(ctx, 0, top, (uint32_t)width, 2u, dark) ||
        !sp_emit_fill(ctx, 0, top + height - 2, (uint32_t)width, 2u, dark) ||
        !sp_emit_fill(ctx, 0, top, 2u, (uint32_t)height, dark) ||
        !sp_emit_fill(ctx, width - 2, top, 2u, (uint32_t)height, dark)) return false;
    /* Pulse gently, never wash the center or flash the whole screen. */
    if ((phase & 1u) != 0u) {
        if (!sp_emit_fill(ctx, 2, top + 2, (uint32_t)(width - 4), (uint32_t)thickness, bright) ||
            !sp_emit_fill(ctx, 2, top + height - thickness - 2, (uint32_t)(width - 4), (uint32_t)thickness, bright) ||
            !sp_emit_fill(ctx, 2, top + 2, (uint32_t)thickness, (uint32_t)(height - 4), bright) ||
            !sp_emit_fill(ctx, width - thickness - 2, top + 2, (uint32_t)thickness, (uint32_t)(height - 4), bright)) return false;
    }
    /* Irregular 1-3px chips on the corners; stronger when critically low. */
    for (i = 0; i < (state == 2u ? 8u : 4u); ++i) {
        int32_t inset = 7 + (int32_t)i * 5;
        int32_t dot = (int32_t)((i * 11u + phase) % 3u);
        if (!sp_emit_fill(ctx, inset, top + 7 + dot, 4u, 2u, bright) ||
            !sp_emit_fill(ctx, width - inset - 4, top + 7 + dot, 4u, 2u, bright) ||
            !sp_emit_fill(ctx, inset, top + height - 9 - dot, 4u, 2u, bright) ||
            !sp_emit_fill(ctx, width - inset - 4, top + height - 9 - dot, 4u, 2u, bright)) return false;
    }
    return true;
}

/* Deterministic short-lived 2D splatter on screen edges after a real hit.
 * The core exposes a timer; no image, heap, RNG, or extra collision entity. */
static bool sp_emit_damage_splatter(sp_view_emit_context *ctx,
                                    const sp_game_snapshot *snapshot)
{
    uint32_t i;
    uint32_t age;
    int32_t width = (int32_t)ctx->config->world_width;
    int32_t height = (int32_t)ctx->config->world_height;
    int32_t top = (int32_t)ctx->config->hud_height;
    if (snapshot->player_blood_ticks == 0u || snapshot->demo_ghost_mode ||
        width < 120 || height < 120) return true;
    age = 30u - (snapshot->player_blood_ticks <= 30u ? snapshot->player_blood_ticks : 30u);
    for (i = 0u; i < 12u; ++i) {
        uint32_t hash = i * UINT32_C(15731) + (uint32_t)(ctx->tick - age) * UINT32_C(743);
        uint16_t color = (i % 3u == 0u) ? UINT16_C(0x9801) :
                         (i % 3u == 1u) ? UINT16_C(0x6000) : UINT16_C(0x4000);
        int32_t along = (int32_t)(hash % (uint32_t)(width - 80)) + 40;
        int32_t y = top + 8 + (int32_t)((hash >> 7) % 17u);
        uint32_t size = 2u + (hash % 3u);
        if (age >= 14u && (i % 3u) != 0u) continue;
        if (i % 4u == 0u) {
            if (!sp_emit_fill(ctx, along, y, size + 3u, size, color)) return false;
        } else if (i % 4u == 1u) {
            if (!sp_emit_fill(ctx, along, top + height - (y - top) - (int32_t)size,
                              size + 2u, size, color)) return false;
        } else {
            int32_t side_x = i % 4u == 2u ? 8 + (int32_t)(hash % 17u) :
                                                 width - 12 - (int32_t)(hash % 17u);
            int32_t side_y = top + 40 + (int32_t)((hash >> 5) % (uint32_t)(height - 80));
            if (!sp_emit_fill(ctx, side_x, side_y, size, size + 3u, color)) return false;
        }
    }
    return true;
}

/* V7F: true title animation. The 640x480 backdrop remains static, while
 * small frame-authored RGB565 sprites move independently above it. No frame
 * needs another full-screen copy or a new malloc allocation. */
static bool sp_emit_title_sprite(sp_view_emit_context *ctx, uint32_t row,
                                  uint32_t phase, int32_t cx, int32_t cy)
{
    sp_render_command c;
    const uint32_t side = 24u;
    memset(&c, 0, sizeof(c));
    c.op = SP_RENDER_KEY;
    c.src_asset_id = ctx->config->assets.title_ambient_fx_asset;
    c.src_x = (int32_t)((phase % 8u) * side);
    c.src_y = (int32_t)(row * side);
    c.dst_x = cx - 12;
    c.dst_y = cy - 12;
    c.width = side;
    c.height = side;
    c.color_key = ctx->config->assets.color_key;
    c.alpha = UINT8_MAX;
    return sp_emit(ctx, &c);
}

static bool sp_emit_title(sp_view_emit_context *ctx)
{
    static const struct { int16_t x, y; uint8_t kind; } positions[] = {
        {427,186,0}, {438,202,0}, {456,236,0}, {295,326,0}, {521,90,0},
        {305,180,1}, {550,140,1}, {376,292,1}, {91,116,1},
        {341,154,2}, {389,135,2}, {517,298,2}, {229,200,2}
    };
    sp_render_command c;
    uint32_t i;
    uint32_t frame = (uint32_t)(ctx->tick / 6u);
    memset(&c, 0, sizeof(c));
    c.op = SP_RENDER_COPY;
    c.src_asset_id = ctx->config->assets.title_background_asset;
    c.width = ctx->config->framebuffer_width; c.height = ctx->config->framebuffer_height;
    c.alpha = UINT8_MAX;
    if (!sp_emit(ctx, &c)) return false;
    for (i = 0u; i < sizeof(positions)/sizeof(positions[0]); ++i) {
        uint32_t phase = (frame + (i * 3u) % 8u) % 8u;
        if (!sp_emit_title_sprite(ctx, positions[i].kind, phase,
                                  positions[i].x * 3 / 2, (positions[i].y - 60) * 3 / 2)) return false;
    }
    if (!sp_emit_fill(ctx, 48, 238, 454, 204, UINT16_C(0x0843)) ||
        !sp_emit_fill(ctx, 48, 238, 454, 2, UINT16_C(0x4cda)) ||
        !sp_emit_text(ctx, 73, 265, "ENTER / A   START", SP_COLOR_WHITE, 3) ||
        !sp_emit_text(ctx, 73, 317, "SURVIVE 5 MINUTES. DEFEAT AEGIS-OMEGA.", SP_COLOR_CYAN, 1) ||
        !sp_emit_text(ctx, 73, 345, "WASD / D-PAD  MOVE", SP_COLOR_WHITE, 2) ||
        !sp_emit_text(ctx, 73, 376, "SHIFT / Y  DASH    SPACE / X  BURST", UINT16_C(0xadf7), 1) ||
        !sp_emit_text(ctx, 73, 402, "AUTOMATIC WEAPONS. CHOOSE YOUR UPGRADES.", UINT16_C(0xadf7), 1) ||
        !sp_emit_title_sprite(ctx, 3u, frame % 8u, 54, 275)) return false;

    return true;
}

/* V7D: small authored bitmap pictograms; no platform font dependencies.
 * Each 12x12 pattern is pixel art, not a large texture/alpha-blended overlay.
 * # is the primary accent and + the secondary highlight. */
static const char *const sp_upgrade_icons[8][12] = {
    { /* damage: target with a piercing projectile */
      ".....##.....", "....####....", "...##..##...", "..##....##..",
      ".##...+..##.", "##...+++..##", "##.++++++###", ".##...+..##.",
      "..##....##..", "...##..##...", "....####....", ".....##....." },
    { /* fire rate: repeat streaks */
      "...#....#...", "..##...##...", ".###..###...", "##########..",
      "..##...##...", "...#....#...", "............", "...#....#...",
      "..##...##...", ".###..###...", "##########..", "..##...##..." },
    { /* multi bolts: three separate projectiles */
      "...##..##...", "..###..###..", "...##..##...", "....#..#....",
      "............", "..##..##....", ".###..###...", "..##..##....",
      "...#..#.....", "............", ".##..##..##.", "..#..#...#.." },
    { /* health: recognizable heart + repair cross */
      "..###..###..", ".#####.#####", "############", "############",
      "#####+######", "####+++#####", ".###+++####.", "..###+###...",
      "...#####....", "....###.....", ".....#......", "............" },
    { /* speed: sprinting arrows */
      "#...........", "###.....#...", "#####..###..", "###########.",
      "#####..###..", "###.....#...", "#...........", "............",
      "...#........", "..###.......", ".#####......", "########...." },
    { /* magnet: horseshoe U with orb */
      "###......###", "###......###", "###..++..###", "###..++..###",
      "###......###", "###......###", "###......###", "###......###",
      ".###....###.", "..########..", "...######...", "............" },
    { /* drone: orbit ring and satellite */
      "....####....", "..##....##..", ".##......##.", "##.....++###",
      "#......++++#", "#......++###", "##........##", ".##......##.",
      "..##....##..", "....####....", ".....##.....", "............" },
    { /* wave: layered expanding shock rings */
      ".....##.....", "...##..##...", "..#......#..", ".#...##...#.",
      "#...#..#...#", "#..#++++#..#", "#..#++++#..#", "#...#..#...#",
      ".#...##...#.", "..#......#..", "...##..##...", ".....##....." }
};

static const char *sp_upgrade_label(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return "BOLT DAMAGE";
    case SP_UPGRADE_FIRE_RATE: return "FIRE RATE";
    case SP_UPGRADE_BOLT_COUNT: return "MULTI BOLT";
    case SP_UPGRADE_MAX_HP: return "MAX HEALTH";
    case SP_UPGRADE_MOVE_SPEED: return "MOVE SPEED";
    case SP_UPGRADE_PICKUP_RADIUS: return "XP MAGNET";
    case SP_UPGRADE_DRONE: return "DRONE POWER";
    case SP_UPGRADE_SHOCKWAVE: return "SHOCKWAVE";
    case SP_UPGRADE_PIERCE: return "PIERCE BOLT";
    case SP_UPGRADE_BLAST: return "BLAST BOLT";
    case SP_UPGRADE_HUNT_DRONE: return "HUNTER DRONE";
    case SP_UPGRADE_RAIL_SPIKE: return "RAIL SPIKE";
    case SP_UPGRADE_ARMOR_BREAKER: return "ARMOR BREAK";
    case SP_UPGRADE_CLUSTER_BURST: return "CLUSTER BOLT";
    case SP_UPGRADE_PLASMA_FIELD: return "PLASMA FIELD";
    case SP_UPGRADE_RAIL_LANCE: return "RAIL LANCE";
    case SP_UPGRADE_NOVA_CHAIN: return "NOVA CHAIN";
    default: return "UNKNOWN";
    }
}

/* Descriptions describe CURRENT mechanics, not imagined perks. */
static const char *sp_upgrade_hint_top(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return "STRONGER BOLTS";
    case SP_UPGRADE_FIRE_RATE: return "SHOOT FASTER";
    case SP_UPGRADE_BOLT_COUNT: return "MORE BOLTS";
    case SP_UPGRADE_MAX_HP: return "MORE HP";
    case SP_UPGRADE_MOVE_SPEED: return "MOVE FASTER";
    case SP_UPGRADE_PICKUP_RADIUS: return "COLLECT XP";
    case SP_UPGRADE_DRONE: return "DRONE HITS";
    case SP_UPGRADE_SHOCKWAVE: return "STRONGER WAVE";
    case SP_UPGRADE_PIERCE: return "THROUGH ENEMIES";
    case SP_UPGRADE_BLAST: return "AREA DAMAGE";
    case SP_UPGRADE_HUNT_DRONE: return "CHASE TARGETS";
    case SP_UPGRADE_RAIL_SPIKE: return "FASTER BULLETS";
    case SP_UPGRADE_ARMOR_BREAKER: return "SHIELD DAMAGE";
    case SP_UPGRADE_CLUSTER_BURST: return "THREE FRAGMENTS";
    case SP_UPGRADE_PLASMA_FIELD: return "LINGERING ZONE";
    case SP_UPGRADE_RAIL_LANCE: return "CHARGED STRIKE";
    case SP_UPGRADE_NOVA_CHAIN: return "CHAIN EXPLOSION";
    default: return "";
    }
}

static const char *sp_upgrade_hint_bottom(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return "+2 PER HIT";
    case SP_UPGRADE_FIRE_RATE: return "LESS WAIT";
    case SP_UPGRADE_BOLT_COUNT: return "PER VOLLEY";
    case SP_UPGRADE_MAX_HP: return "FULL HEAL";
    case SP_UPGRADE_MOVE_SPEED: return "+1 SPEED";
    case SP_UPGRADE_PICKUP_RADIUS: return "FROM FARTHER";
    case SP_UPGRADE_DRONE: return "+1 DAMAGE";
    case SP_UPGRADE_SHOCKWAVE: return "FASTER REUSE";
    case SP_UPGRADE_PIERCE: return "UP TO 3 HITS";
    case SP_UPGRADE_BLAST: return "ON IMPACT";
    case SP_UPGRADE_HUNT_DRONE: return "AUTO PURSUIT";
    case SP_UPGRADE_RAIL_SPIKE: return "UP TO 5 HITS";
    case SP_UPGRADE_ARMOR_BREAKER: return "HEAVY TARGETS";
    case SP_UPGRADE_CLUSTER_BURST: return "EXTRA HITS";
    case SP_UPGRADE_PLASMA_FIELD: return "4 DAMAGE PULSES";
    case SP_UPGRADE_RAIL_LANCE: return "EVERY 4TH SHOT";
    case SP_UPGRADE_NOVA_CHAIN: return "BOUNDED SPLASH";
    default: return "";
    }
}

typedef enum sp_upgrade_route {
    SP_ROUTE_CORE = 0,
    SP_ROUTE_PIERCE = 1,
    SP_ROUTE_BLAST = 2,
    SP_ROUTE_PLASMA = 3
} sp_upgrade_route;

static sp_upgrade_route sp_upgrade_route_of(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_PIERCE:
    case SP_UPGRADE_RAIL_SPIKE:
    case SP_UPGRADE_ARMOR_BREAKER:
    case SP_UPGRADE_RAIL_LANCE:
        return SP_ROUTE_PIERCE;
    case SP_UPGRADE_BLAST:
    case SP_UPGRADE_CLUSTER_BURST:
    case SP_UPGRADE_NOVA_CHAIN:
        return SP_ROUTE_BLAST;
    case SP_UPGRADE_PLASMA_FIELD:
        return SP_ROUTE_PLASMA;
    default:
        return SP_ROUTE_CORE;
    }
}

static const char *sp_upgrade_route_label(uint16_t id)
{
    switch (sp_upgrade_route_of(id)) {
    case SP_ROUTE_PIERCE: return "PIERCE";
    case SP_ROUTE_BLAST: return "BLAST";
    case SP_ROUTE_PLASMA: return "PLASMA";
    default: return "CORE";
    }
}

static uint16_t sp_upgrade_route_accent(uint16_t id, bool selected)
{
    switch (sp_upgrade_route_of(id)) {
    case SP_ROUTE_PIERCE: return selected ? UINT16_C(0xC55F) : UINT16_C(0x8BF8); /* bright / dim violet-blue */
    case SP_ROUTE_BLAST: return selected ? UINT16_C(0xFD68) : UINT16_C(0xFBE4); /* warm orange-red */
    case SP_ROUTE_PLASMA: return selected ? UINT16_C(0xA7FF) : UINT16_C(0x55FE); /* electric blue */
    default: return selected ? UINT16_C(0xB6FE) : UINT16_C(0x7C53); /* neutral cyan */
    }
}

static uint16_t sp_upgrade_route_fill(uint16_t id, bool selected)
{
    switch (sp_upgrade_route_of(id)) {
    case SP_ROUTE_PIERCE: return selected ? UINT16_C(0x18A6) : UINT16_C(0x1064);
    case SP_ROUTE_BLAST: return selected ? UINT16_C(0x28C4) : UINT16_C(0x1883);
    case SP_ROUTE_PLASMA: return selected ? UINT16_C(0x08A8) : UINT16_C(0x0866);
    default: return selected ? UINT16_C(0x10A7) : UINT16_C(0x0844);
    }
}

static uint16_t sp_upgrade_route_rule(uint16_t id, bool selected)
{
    switch (sp_upgrade_route_of(id)) {
    case SP_ROUTE_PIERCE: return selected ? UINT16_C(0x84DA) : UINT16_C(0x52B2);
    case SP_ROUTE_BLAST: return selected ? UINT16_C(0xFC66) : UINT16_C(0x9B04);
    case SP_ROUTE_PLASMA: return selected ? UINT16_C(0x4DDF) : UINT16_C(0x24D5);
    default: return selected ? UINT16_C(0x64B5) : UINT16_C(0x3187);
    }
}

static bool sp_emit_centered_text(sp_view_emit_context *ctx, int32_t center,
                                  int32_t y, const char *text,
                                  uint16_t color, uint32_t scale)
{
    size_t length = strlen(text);
    return sp_emit_text(ctx, center - (int32_t)(length * 3u * scale),
                        y, text, color, scale);
}

static bool sp_emit_upgrade_icon(sp_view_emit_context *ctx, uint16_t upgrade_id,
                                  int32_t x, int32_t y, uint16_t color)
{
    const char *const *icon;
    uint32_t row;
    (void)color;
    if (upgrade_id < SP_UPGRADE_BOLT_DAMAGE ||
        upgrade_id > SP_UPGRADE_NOVA_CHAIN) return true;
    if (ctx->config->assets.upgrade_icon_asset != 0u) {
        uint32_t index = (uint32_t)(upgrade_id - SP_UPGRADE_BOLT_DAMAGE);
        return sp_emit_copy_region(ctx, ctx->config->assets.upgrade_icon_asset,
                                   (int32_t)((index % 4u) * 48u),
                                   (int32_t)((index / 4u) * 48u),
                                   x, y, 48u, 48u);
    }
    if (upgrade_id > SP_UPGRADE_SHOCKWAVE) return true; /* no texture in unit-test fallback */
    icon = sp_upgrade_icons[upgrade_id - SP_UPGRADE_BOLT_DAMAGE];
    for (row = 0; row < 12u; ++row) {
        uint32_t column = 0;
        while (column < 12u) {
            uint32_t start = column;
            char pixel = icon[row][column];
            if (pixel == '.') { ++column; continue; }
            while (column < 12u && icon[row][column] == pixel) ++column;
            if (!sp_emit_fill(ctx, x + (int32_t)(start * 4u), y + (int32_t)(row * 4u),
                              (column - start) * 4u, 4u,
                              pixel == '+' ? SP_COLOR_WHITE : color)) return false;
        }
    }
    return true;
}

static bool sp_emit_upgrade(sp_view_emit_context *ctx, const sp_game *game,
                            const sp_game_snapshot *snapshot)
{
    sp_upgrade_option options[SP_GAME_UPGRADE_CHOICES];
    size_t count = 0, index;
    if (sp_game_get_upgrade_options(game, options, SP_GAME_UPGRADE_CHOICES,
                                    &count) != SP_GAME_OK) {
        ctx->status = SP_VIEW_GAME_ERROR;
        return false;
    }
    {
        static const sp_ui_patch card_idle = {48, 0, 48u, 48u, 8u, 8u, 8u, 8u};
        static const sp_ui_patch card_selected = {96, 0, 48u, 48u, 8u, 8u, 8u, 8u};
        static const sp_ui_patch slot_idle = {0, 48, 48u, 48u, 8u, 8u, 8u, 8u};
        static const sp_ui_patch slot_selected = {48, 48, 48u, 48u, 8u, 8u, 8u, 8u};
        if (!sp_emit_fill(ctx, 40, 85, 880u, 390u, UINT16_C(0x0842)) ||
            !sp_emit_fill(ctx, 40, 85, 880u, 2u, UINT16_C(0x4ba9)) ||
            !sp_emit_fill(ctx, 40, 473, 880u, 2u, UINT16_C(0x31e7)) ||
            !sp_emit_centered_text(ctx, 480, 111, "CHOOSE AN UPGRADE",
                                   SP_COLOR_WHITE, 3) ||
            !sp_emit_centered_text(ctx, 480, 443, "LEFT / RIGHT     ENTER / A SELECT",
                                   UINT16_C(0xadf7), 2)) return false;
        for (index = 0; index < count; ++index) {
            int32_t x = 70 + (int32_t)index * 280;
            int32_t center = x + 130;
            bool selected = index == snapshot->selected_upgrade;
            uint16_t accent = sp_upgrade_route_accent(options[index].id, selected);
            uint16_t badge_fill = sp_upgrade_route_fill(options[index].id, selected);
            uint16_t rule = sp_upgrade_route_rule(options[index].id, selected);
            char number[8];
            sp_format_numbers(number, sizeof(number), "0%u", (unsigned)index + 1u);
            if (!sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                    selected ? &card_selected : &card_idle,
                                    x, 165, 260u, 250u) ||
                !sp_emit_text(ctx, x + 15, 177, number, accent, 1) ||
                !sp_emit_fill(ctx, x + 197, 176, 48u, 12u, badge_fill) ||
                !sp_emit_text(ctx, x + 201, 179,
                              sp_upgrade_route_label(options[index].id),
                              selected ? SP_COLOR_WHITE : accent, 1) ||
                !sp_emit_fill(ctx, x + 13, 198, 234u, 1u, rule) ||
                !sp_emit_nine_patch(ctx, ctx->config->assets.ui_components_asset,
                                    selected ? &slot_selected : &slot_idle,
                                    center - 33, 211, 66u, 66u) ||
                !sp_emit_upgrade_icon(ctx, options[index].id,
                                      center - 24, 220, accent) ||
                !sp_emit_centered_text(ctx, center, 300,
                                       sp_upgrade_label(options[index].id),
                                       selected ? accent : SP_COLOR_WHITE, 2) ||
                !sp_emit_centered_text(ctx, center, 334,
                                       sp_upgrade_hint_top(options[index].id),
                                       UINT16_C(0xC618), 1) ||
                !sp_emit_centered_text(ctx, center, 354,
                                       sp_upgrade_hint_bottom(options[index].id),
                                       UINT16_C(0x9514), 1) ||
                !sp_emit_fill(ctx, x + 13, 379, 234u, 1u, rule) ||
                !sp_emit_centered_text(ctx, center, 393,
                                       selected ? "SELECTED" : "CHOOSE",
                                       accent, 1)) return false;
        }
    }
    return true;
}

static bool sp_emit_settlement(sp_view_emit_context *ctx,
                               const sp_game_snapshot *snapshot)
{
    const char *message = snapshot->player_hp == 0 ? "GAME OVER" : "MISSION CLEAR";
    if (!sp_emit_fill(ctx, 230, 170, 500, 200, SP_COLOR_PANEL)) return false;
    if (!sp_emit_centered_text(ctx, 480, 215, message,
                               snapshot->player_hp == 0 ? SP_COLOR_RED : SP_COLOR_GREEN, 4)) return false;
    return sp_emit_centered_text(ctx, 480, 306, "R / VIEW  RESTART", SP_COLOR_WHITE, 2);

}

/* A dash is instantaneous in game rules, but six artist-made blink frames
 * play near the departure and arrival points. Atlas rows are R/U/L/D. */
static bool sp_emit_player_dash_fx(sp_view_emit_context *ctx,
                                   const sp_game_snapshot *snapshot)
{
    static const uint8_t direction_row[4] = {3u,1u,2u,0u};
    uint32_t asset = ctx->config->assets.player_dash_fx_asset;
    uint32_t frame, row, i;
    int32_t px[2], py[2];
    if (snapshot->dash_fx_ticks == 0u || asset == UINT32_MAX || asset == 0u)
        return true;
    frame = (12u - (snapshot->dash_fx_ticks > 12u ? 12u : snapshot->dash_fx_ticks)) / 2u;
    if (frame > 5u) frame = 5u;
    row = direction_row[snapshot->dash_fx_dir % 4u];
    px[0] = snapshot->dash_fx_from_x / SP_GAME_FIXED_ONE;
    py[0] = snapshot->dash_fx_from_y / SP_GAME_FIXED_ONE;
    px[1] = snapshot->dash_fx_to_x / SP_GAME_FIXED_ONE;
    py[1] = snapshot->dash_fx_to_y / SP_GAME_FIXED_ONE;
    for (i=0u;i<2u;++i) {
        int32_t cx, cy;
        if (i==0u && frame > 2u) continue;  /* departure trail fades first */
        cx=px[i]-ctx->config->camera_x+ctx->config->world_shake_x;
        cy=py[i]-ctx->config->camera_y+(int32_t)ctx->config->hud_height+
           ctx->config->world_shake_y;
        if (!sp_emit_key_region(ctx,asset,(int32_t)(frame*64u),(int32_t)(row*64u),
                                cx-32,cy-32,64u,64u))return false;
    }
    return true;
}

static bool sp_emit_debug_text(sp_view_emit_context *ctx, int32_t x, int32_t y,
                               const char *text, uint16_t color)
{
    static const char alphabet[] = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ .-/";
    unsigned row = color == SP_COLOR_CYAN ? 1u : color == SP_COLOR_GREEN ? 2u : color == SP_COLOR_RED ? 3u : 0u;
    while (*text) {
        const char *glyph = alphabet;
        while (*glyph && *glyph != *text) ++glyph;
        if (!*glyph) { ctx->status = SP_VIEW_INVALID_ARGUMENT; return false; }
        if (*text != ' ' && !sp_emit_copy_region(ctx, ctx->config->assets.hud_font_asset,
                (int32_t)(glyph - alphabet) * 6, (int32_t)row * 8, x, y, 6, 8)) return false;
        x += 6;
        ++text;
    }
    return true;
}

static bool sp_emit_debug(sp_view_emit_context *ctx)
{
    const sp_view_debug_stats *d = &ctx->config->debug;
    char text[64];
    int32_t right = (int32_t)ctx->config->framebuffer_width;
    int32_t x = right - 280;
    if (!d->enabled) return true;
    /* 固定位置和背景，保持数字清楚且不遮住原有 HUD。 */
    if (!sp_emit_fill(ctx, right - 80, 8, 72, 18, UINT16_C(0x0841)) ||
        !sp_emit_fill(ctx, x - 8, 72, 280, 94, UINT16_C(0x0841))) return false;
    if (d->fps_x10)
        sp_format_numbers(text, sizeof(text), "FPS %u.%u", d->fps_x10 / 10u, d->fps_x10 % 10u);
    else
        sp_format_numbers(text, sizeof(text), "FPS --.-");
    if (!sp_emit_debug_text(ctx, right - 74, 13, text, SP_COLOR_CYAN)) return false;
    sp_format_numbers(text, sizeof(text), "CPU %u.%02u MS  VIEW %u.%02u MS",
                      d->logic_us / 1000u, (d->logic_us % 1000u) / 10u,
                      d->view_us / 1000u, (d->view_us % 1000u) / 10u);
    if (!sp_emit_debug_text(ctx, x, 79, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "DRAW %u.%02u MS  STEPS %u",
                      d->draw_us / 1000u, (d->draw_us % 1000u) / 10u, d->logic_steps);
    if (!sp_emit_debug_text(ctx, x, 91, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "SUB %u.%02u MS  WAIT %u.%02u MS",
                      d->submit_us / 1000u, (d->submit_us % 1000u) / 10u,
                      d->present_us / 1000u, (d->present_us % 1000u) / 10u);
    if (!sp_emit_debug_text(ctx, x, 103, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "BUF %u.%02u MS", d->buffer_us / 1000u, (d->buffer_us % 1000u) / 10u);
    if (!sp_emit_debug_text(ctx, x, 115, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "ENEMY %u  CMD %u", d->enemies, d->commands);
    if (!sp_emit_debug_text(ctx, x, 127, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "FRAME %u  REPEAT %u", d->presented_frames, d->repeat_frames);
    if (!sp_emit_debug_text(ctx, x, 139, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "UF %u  RD %u", d->underflow_frames, d->read_errors);
    return sp_emit_debug_text(ctx, x, 151, text,
                        d->underflow_frames || d->read_errors ? SP_COLOR_RED : SP_COLOR_GREEN);
}

static const char *sp_boss_spell_name(uint8_t attack)
{
    switch (attack) {
    case SP_BOSS_ATTACK_LOCKDOWN: return "RED LOCKDOWN";
    case SP_BOSS_ATTACK_SNIPER: return "STASIS SNIPE";
    case SP_BOSS_ATTACK_RAY: return "AEGIS RAY";
    case SP_BOSS_ATTACK_HELIX: return "DUAL HELIX";
    case SP_BOSS_ATTACK_PULSE: return "PULSE RING";
    case SP_BOSS_ATTACK_TWIN_RAY: return "TWIN RAIL";
    case SP_BOSS_ATTACK_CROSS: return "CROSS JUDGMENT";
    case SP_BOSS_ATTACK_BLOOM: return "STAR BLOOM";
    case SP_BOSS_ATTACK_METEOR: return "METEOR RAIN";
    case SP_BOSS_ATTACK_LAST_STAND: return "OMEGA OVERLOAD";
    case SP_BOSS_ATTACK_CORE: return "CORE EXPOSED";
    default: return "";
    }
}

/* Boss 面板占用 HUD 右侧模块的内框（288x42），盖住生存模式的计时与操作提示，
 * 不遮挡战斗区。血条上的三条刻度画在三条阶段线上，已越过的变暗；
 * 血条下方细条是当前招式进度；第三行左侧招式名，右侧是护盾、破甲或倒计时。 */
static bool sp_emit_boss_panel(sp_view_emit_context *ctx, const sp_game_snapshot *s)
{
    static const uint16_t marks[3] = {SP_BOSS_HP_FLOOR2, SP_BOSS_HP_FLOOR3, SP_BOSS_HP_FLOOR4};
    const int32_t x = 656, y = 11;
    const uint32_t bar_w = 280u;
    uint32_t hp_w = s->boss_max_hp == 0u ? 0u : (uint32_t)s->boss_hp * bar_w / s->boss_max_hp;
    bool blink = ((ctx->tick / 6u) & 1u) != 0u;
    const char *tag = s->boss_phase >= 4u ? "LAST STAND" :
                      s->boss_phase == 3u ? "PHASE 3/3" :
                      s->boss_phase == 2u ? "PHASE 2/3" : "PHASE 1/3";
    uint16_t hp_color = s->boss_phase >= 4u ? (blink ? UINT16_C(0xF800) : UINT16_C(0xFBE4)) :
                        s->boss_phase == 3u ? UINT16_C(0xE8A4) :
                        s->boss_phase == 2u ? UINT16_C(0xB33F) : UINT16_C(0xFCA4);
    const char *spell;
    char info[24];
    uint16_t info_color = UINT16_C(0xfd68);
    uint32_t i;
    if (hp_w > bar_w) hp_w = bar_w;
    info[0] = '\0';
    /* 多盖 5px：静态层的操作提示文字压在模块下边框上方。 */
    if (!sp_emit_fill(ctx, x, y, 288u, 47u, UINT16_C(0x08E5)) ||
        !sp_emit_text(ctx, x + 4, y + 2, "AEGIS-OMEGA", UINT16_C(0xfca4), 1u) ||
        !sp_emit_text(ctx, x + 284 - (int32_t)strlen(tag) * 6, y + 2, tag,
                      s->boss_phase >= 4u ? SP_COLOR_RED : UINT16_C(0x7dff), 1u)) return false;
    /* 血条外框：护盾期间换成闪烁的青色框。 */
    if (!sp_emit_fill(ctx, x + 2, y + 12, bar_w + 4u, 11u,
                      s->boss_shielded && blink ? UINT16_C(0x07FF) : UINT16_C(0x18C3)) ||
        !sp_emit_fill(ctx, x + 3, y + 13, bar_w + 2u, 9u, SP_COLOR_BLACK)) return false;
    if (hp_w > 0u &&
        (!sp_emit_fill(ctx, x + 4, y + 14, hp_w, 7u, hp_color) ||
         !sp_emit_fill(ctx, x + 4, y + 14, hp_w, 1u, SP_COLOR_WHITE))) return false;
    for (i = 0u; i < 3u; ++i) {
        int32_t mx = x + 4 + (int32_t)(s->boss_max_hp == 0u ? 0u : bar_w * marks[i] / s->boss_max_hp);
        bool passed = s->boss_phase > i + 1u;
        if (!sp_emit_fill(ctx, mx - 1, y + 11, 2u, 13u,
                          passed ? UINT16_C(0x4208) : UINT16_C(0xFFE0))) return false;
    }
    if (s->boss_attack_length != 0u) {
        uint32_t done = s->boss_attack_ticks >= s->boss_attack_length ? bar_w :
                        (uint32_t)s->boss_attack_ticks * bar_w / s->boss_attack_length;
        if (!sp_emit_fill(ctx, x + 4, y + 25, bar_w, 2u, UINT16_C(0x2104)) ||
            (done > 0u && !sp_emit_fill(ctx, x + 4, y + 25, done, 2u, UINT16_C(0x8E7F)))) return false;
    }
    if (s->boss_death_ticks != 0u) spell = "SYSTEM FAILURE";
    else if (s->boss_entry_ticks != 0u) spell = "APPROACHING";
    else if (s->boss_transition_ticks != 0u) spell = "PHASE SHIFT";
    else spell = sp_boss_spell_name(s->boss_attack);
    if (!sp_emit_text(ctx, x + 4, y + 31, spell,
                      s->boss_attack == SP_BOSS_ATTACK_CORE ? UINT16_C(0x65ff) : UINT16_C(0xb6fe), 1u))
        return false;
    if (s->boss_death_ticks != 0u) {
        /* 死亡演出不再显示附加信息。 */
    } else if (s->boss_phase >= 4u && s->boss_overload_ticks != 0u) {
        uint32_t tenths = (uint32_t)s->boss_overload_ticks / 6u;
        sp_format_numbers(info, sizeof(info), "OVERLOAD %u.%u", (unsigned)(tenths / 10u),
                          (unsigned)(tenths % 10u));
        info_color = blink ? SP_COLOR_RED : UINT16_C(0xfbe4);
    } else if (s->boss_shielded) {
        if (blink) sp_format_numbers(info, sizeof(info), "SHIELD");
        info_color = UINT16_C(0x07ff);
    } else if (s->boss_armor_q8 > 256u) {
        sp_format_numbers(info, sizeof(info), "BREAK +%u%%",
                          (unsigned)(((uint32_t)s->boss_armor_q8 - 256u) * 100u / 256u));
    } else if (s->boss_attack == SP_BOSS_ATTACK_CORE) {
        sp_format_numbers(info, sizeof(info), "DMG +50%%");
        info_color = UINT16_C(0x65ff);
    }
    if (info[0] != '\0' &&
        !sp_emit_text(ctx, x + 284 - (int32_t)strlen(info) * 6, y + 31, info, info_color, 1u))
        return false;
    return true;
}

/* 战斗区中部横幅：从中心向两侧展开的暗色底带加上下光边，标题 3 倍字。 */
static bool sp_emit_boss_banner(sp_view_emit_context *ctx, uint32_t age, uint32_t left,
                                const char *title, uint16_t title_color,
                                const char *subtitle, uint16_t glow)
{
    int32_t center = (int32_t)ctx->config->world_width / 2;
    int32_t y = (int32_t)ctx->config->hud_height + 150;
    uint32_t open = age < left ? age : left;
    uint32_t width = open * 80u;
    if (width > ctx->config->world_width) width = ctx->config->world_width;
    if (width < 8u) return true;
    if (!sp_emit_fill(ctx, center - (int32_t)(width / 2u), y, width, 54u, UINT16_C(0x0843)) ||
        !sp_emit_fill(ctx, center - (int32_t)(width / 2u), y, width, 2u, glow) ||
        !sp_emit_fill(ctx, center - (int32_t)(width / 2u), y + 52, width, 2u, glow)) return false;
    if (open < 6u) return true;
    return sp_emit_centered_text(ctx, center, y + 9, title, title_color, 3u) &&
           sp_emit_centered_text(ctx, center, y + 38, subtitle, UINT16_C(0xc6db), 1u);
}

/* 入场 WARNING：上下两条滚动警示条，中间红色大字闪烁。 */
static bool sp_emit_boss_warning(sp_view_emit_context *ctx, uint32_t age)
{
    int32_t y = (int32_t)ctx->config->hud_height + 140;
    int32_t w = (int32_t)ctx->config->world_width;
    int32_t center = w / 2;
    int32_t offset = (int32_t)((ctx->tick * 2u) % 48u);
    int32_t bx;
    if (age < 4u) return true;
    if (!sp_emit_fill(ctx, 0, y, (uint32_t)w, 10u, UINT16_C(0x2104)) ||
        !sp_emit_fill(ctx, 0, y + 64, (uint32_t)w, 10u, UINT16_C(0x2104)) ||
        !sp_emit_fill(ctx, center - 130, y + 14, 260u, 46u, UINT16_C(0x0843))) return false;
    for (bx = offset - 48; bx < w; bx += 48) {
        int32_t x0 = bx < 0 ? 0 : bx;
        int32_t x1 = bx + 24 > w ? w : bx + 24;
        int32_t r0 = w - x1, r1 = w - x0;   /* 下条反向滚动 */
        if (x1 <= x0) continue;
        if (!sp_emit_fill(ctx, x0, y + 2, (uint32_t)(x1 - x0), 6u, UINT16_C(0xFFE0)) ||
            !sp_emit_fill(ctx, r0, y + 66, (uint32_t)(r1 - r0), 6u, UINT16_C(0xFFE0))) return false;
    }
    return sp_emit_centered_text(ctx, center, y + 17, "WARNING",
                                 ((ctx->tick / 8u) & 1u) != 0u ? SP_COLOR_RED : UINT16_C(0xfbe4), 4u) &&
           sp_emit_centered_text(ctx, center, y + 49, "AEGIS-OMEGA APPROACHING", UINT16_C(0xc6db), 1u);
}

/* Boss 战全部覆盖层：死亡终爆白闪、入场警告、转场横幅、击破横幅、HUD 面板。 */
static bool sp_emit_boss_overlays(sp_view_emit_context *ctx, const sp_game_snapshot *s)
{
    bool running = s->phase == SP_GAME_PHASE_RUNNING;
    if (s->boss_max_hp == 0u) return true;
    if (running && s->boss_death_ticks != 0u) {
        uint32_t left = s->boss_death_ticks;
        if (left == 48u || left == 47u) {
            if (!sp_emit_fill(ctx, 0, (int32_t)ctx->config->hud_height, ctx->config->world_width,
                              ctx->config->world_height, SP_COLOR_WHITE)) return false;
        } else if (left < 44u &&
                   !sp_emit_boss_banner(ctx, 44u - left, left, "TARGET DESTROYED", UINT16_C(0xffe0),
                                        "AEGIS-OMEGA  //  SIGNAL LOST", UINT16_C(0xFFE0))) {
            return false;
        }
    } else if (running && s->boss_entry_ticks != 0u) {
        if (!sp_emit_boss_warning(ctx, 96u - (s->boss_entry_ticks > 96u ? 96u : s->boss_entry_ticks)))
            return false;
    } else if (running && s->boss_transition_ticks != 0u) {
        uint32_t total = s->boss_phase >= 4u ? 90u : 120u;
        uint32_t left = s->boss_transition_ticks > total ? total : s->boss_transition_ticks;
        bool last = s->boss_phase >= 4u;
        const char *title = last ? "LAST STAND" : s->boss_phase == 3u ? "PHASE 03" : "PHASE 02";
        const char *subtitle = last ? "CORE OVERLOAD  //  DESTROY IT IN 15 SECONDS" :
                               s->boss_phase == 3u ? "AEGIS-OMEGA  //  JUDGMENT PROTOCOL" :
                                                     "AEGIS-OMEGA  //  SPIRAL ARRAY";
        uint16_t color = last ? (((ctx->tick / 6u) & 1u) != 0u ? SP_COLOR_RED : SP_COLOR_WHITE) :
                         s->boss_phase == 3u ? UINT16_C(0xfca4) : UINT16_C(0x7dff);
        uint16_t glow = last ? UINT16_C(0xF800) : s->boss_phase == 3u ? UINT16_C(0xFC88) : UINT16_C(0x6CFF);
        if (!sp_emit_boss_banner(ctx, total - left, left, title, color, subtitle, glow)) return false;
    }
    return sp_emit_boss_panel(ctx, s);
}

sp_view_status sp_game_view_emit(const sp_game *game,
                                 const sp_game_snapshot *snapshot,
                                 const sp_view_config *config,
                                 sp_view_command_sink sink, void *user)
{
    sp_view_emit_context ctx;
    uint8_t layer;
    if (game == NULL || snapshot == NULL || config == NULL || sink == NULL ||
        config->framebuffer_width == 0 || config->framebuffer_height == 0 ||
        config->world_width == 0 || config->world_height == 0 ||
        (uint32_t)config->world_height + config->hud_height > config->framebuffer_height) {
        return SP_VIEW_INVALID_ARGUMENT;
    }
    memset(&ctx, 0, sizeof(ctx));
    ctx.config = config;
    ctx.sink = sink;
    ctx.user = user;
    ctx.tick = snapshot->phase == SP_GAME_PHASE_TITLE ?
        (uint32_t)config->title_animation_tick : (uint32_t)snapshot->tick;
    if (sp_game_get_world_size(game, &ctx.map_width, &ctx.map_height) != SP_GAME_OK)
        return SP_VIEW_GAME_ERROR;
    ctx.run_animation = (snapshot->phase == SP_GAME_PHASE_RUNNING);
    ctx.snapshot = snapshot;
    ctx.status = SP_VIEW_OK;
    if (snapshot->phase == SP_GAME_PHASE_TITLE) {
        sp_emit_title(&ctx);
        if (ctx.status == SP_VIEW_OK) sp_emit_debug(&ctx);
        return ctx.status;
    }
    if (!sp_emit_background(&ctx)) return ctx.status;
    /* 实体槽只遍历一遍：按槽号升序挂到各图层链上，再逐层输出，
     * 输出顺序与原来逐层各遍历一次相同（原做法每帧把 2048 个 96 字节槽读 8 遍）。 */
    for (layer = 0; layer < 8u; ++layer) sp_layer_buckets.head[layer] = UINT16_MAX;
    sp_layer_buckets.count = 0;
    if (sp_game_visit_entities(game, sp_bucket_entity, &sp_layer_buckets) != SP_GAME_OK) {
        return SP_VIEW_GAME_ERROR;
    }
    for (layer = 0; layer < 8 && ctx.status == SP_VIEW_OK; ++layer) {
        uint16_t n;
        ctx.layer = layer;
        for (n = sp_layer_buckets.head[layer]; n != UINT16_MAX; n = sp_layer_buckets.next[n])
            if (!sp_emit_entity(sp_layer_buckets.views[n], &ctx)) break;
    }
    if (ctx.status != SP_VIEW_OK || !sp_emit_player_dash_fx(&ctx, snapshot)) return ctx.status;
    if (ctx.status != SP_VIEW_OK || !sp_emit_low_hp_warning(&ctx, snapshot) ||
        !sp_emit_damage_splatter(&ctx, snapshot)) return ctx.status;
    /* Draw HUD last so large attack sprites cannot cover HP/XP bars. */
    if (ctx.status != SP_VIEW_OK || !sp_emit_hud(&ctx, snapshot)) return ctx.status;
    if (!sp_emit_boss_overlays(&ctx, snapshot)) return ctx.status;
    if (snapshot->phase == SP_GAME_PHASE_UPGRADE) sp_emit_upgrade(&ctx, game, snapshot);
    if (snapshot->phase == SP_GAME_PHASE_PAUSED) {
        sp_emit_fill(&ctx, 330, 210, 300, 120, SP_COLOR_PANEL);
        sp_emit_text(&ctx, 405, 240, "PAUSED", SP_COLOR_YELLOW, 4);
    }
    if (snapshot->phase == SP_GAME_PHASE_SETTLEMENT &&
        !(snapshot->player_hp == 0 && config->player_death_intro != 0u &&
          config->title_animation_tick < 32u))
        sp_emit_settlement(&ctx, snapshot);
    if (ctx.status == SP_VIEW_OK) sp_emit_debug(&ctx);
    return ctx.status;
}

static bool sp_list_sink(const sp_render_command *command, void *user)
{
    return sp_render_list_append((sp_render_list *)user, command) == SP_RENDER_OK;
}

sp_view_status sp_game_view_build(const sp_game *game,
                                  const sp_game_snapshot *snapshot,
                                  const sp_view_config *config,
                                  sp_render_list *out_commands)
{
    if (out_commands == NULL) return SP_VIEW_INVALID_ARGUMENT;
    sp_render_list_reset(out_commands);
    return sp_game_view_emit(game, snapshot, config, sp_list_sink, out_commands);
}

sp_view_status sp_game_view_build_hud_static(const sp_view_config *config,
                                             sp_render_list *out_commands)
{
    /* 静态部分不读游戏状态；全零快照只用于共用 HUD 的布局计算。 */
    static const sp_game_snapshot unused;
    sp_view_emit_context ctx;
    if (config == NULL || out_commands == NULL || config->framebuffer_width == 0u)
        return SP_VIEW_INVALID_ARGUMENT;
    sp_render_list_reset(out_commands);
    memset(&ctx, 0, sizeof(ctx));
    ctx.config = config;
    ctx.sink = sp_list_sink;
    ctx.user = out_commands;
    ctx.status = SP_VIEW_OK;
    (void)sp_emit_hud_parts(&ctx, &unused, SP_HUD_STATIC);
    return ctx.status;
}
