#include "sp/game_view.h"
#include "sp/armored_ray.h"
#include "sp/pixel_font.h"
#include "sp/huishi_r4_layout.h"
#include "sp/huishi_r4_timing.h"
#include "sp/gushu_labels.h"
#include "sp/boss_jade_art.h"
#include "sp/session_menu_art.h"
#include "sp/map_layout.h"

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
#define SP_COLOR_GOLD UINT16_C(0xd58d)

typedef struct sp_scenery_occluder {
    int32_t x, y;
    uint32_t kind;
} sp_scenery_occluder;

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
    /* 960x476视野最多六个地图区块；每帧复用摆件位置，角色不再计算地图哈希。 */
    sp_scenery_occluder scenery[6];
    unsigned scenery_count;
} sp_view_emit_context;

static SP_HOT_RENDER bool sp_emit(sp_view_emit_context *ctx, const sp_render_command *command)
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



static bool sp_emit_huishi_r4_patch(sp_view_emit_context *ctx, uint32_t asset,
    const sp_huishi_r4_region *r,int32_t cx,int32_t cy,uint8_t opacity)
{
    sp_render_command c;int32_t cut;
    const int32_t top=ctx->config->hud_height, right=ctx->config->world_width;
    const int32_t bottom=top+ctx->config->world_height;
    unsigned a=((unsigned)r->alpha*opacity+127u)/255u;
    if(!a)return true;
    memset(&c,0,sizeof(c));c.src_asset_id=asset;c.src_x=r->sx;c.src_y=r->sy;
    c.dst_x=cx-96+r->dx;c.dst_y=cy-96+r->dy;c.width=r->w;c.height=r->h;
    if(c.dst_x<0){cut=-c.dst_x;if(cut>=(int32_t)c.width)return true;
        c.dst_x+=cut;c.src_x+=cut;c.width-=(uint32_t)cut;}
    if(c.dst_y<top){cut=top-c.dst_y;if(cut>=(int32_t)c.height)return true;
        c.dst_y+=cut;c.src_y+=cut;c.height-=(uint32_t)cut;}
    if(c.dst_x>=right||c.dst_y>=bottom)return true;
    if(c.dst_x+(int32_t)c.width>right)c.width=(uint32_t)(right-c.dst_x);
    if(c.dst_y+(int32_t)c.height>bottom)c.height=(uint32_t)(bottom-c.dst_y);
    c.op=a==255u?SP_RENDER_KEY:SP_RENDER_ALPHA;
    c.flags=a==255u?0u:SP_RENDER_FLAG_KEY_ENABLE;
    c.alpha=(uint8_t)a;c.color_key=ctx->config->assets.color_key;
    return sp_emit(ctx,&c);
}

static bool sp_emit_huishi_r4_sector(sp_view_emit_context *ctx,uint32_t asset,
    const sp_huishi_r4_region *r,int32_t cx,int32_t cy,uint8_t opacity,int32_t gap)
{
    unsigned qx,qy;
    if(!gap)return sp_emit_huishi_r4_patch(ctx,asset,r,cx,cy,opacity);
    for(qy=0;qy<2u;++qy)for(qx=0;qx<2u;++qx) {
        sp_huishi_r4_region part=*r;
        int32_t left=r->dx,top=r->dy,right=left+r->w,bottom=top+r->h;
        const int32_t qleft=(int32_t)qx*96,qtop=(int32_t)qy*96;
        if(left<qleft)left=qleft;
        if(top<qtop)top=qtop;
        if(right>qleft+96)right=qleft+96;
        if(bottom>qtop+96)bottom=qtop+96;
        if(left>=right||top>=bottom)continue;
        part.sx=(uint16_t)(r->sx+left-r->dx);part.sy=(uint16_t)(r->sy+top-r->dy);
        part.dx=(int16_t)left;part.dy=(int16_t)top;
        part.w=(uint16_t)(right-left);part.h=(uint16_t)(bottom-top);
        if(!sp_emit_huishi_r4_patch(ctx,asset,&part,cx+(qx?gap:-gap),
                                   cy+(qy?gap:-gap),opacity))return false;
    }
    return true;
}

static bool sp_emit_huishi_r4_frame(sp_view_emit_context *ctx,uint8_t frame,
                                    const uint8_t opacity[4],int32_t cx,int32_t cy)
{
    const sp_view_asset_map *a=&ctx->config->assets;
    const uint32_t assets[4]={a->boss_r4_mist_asset,a->boss_r4_arcs_asset,
                              a->boss_r4_body_asset,a->boss_r4_glow_asset};
    unsigned li,k;
    if(frame>=60u){ctx->status=SP_VIEW_RENDER_ERROR;return false;}
    for(li=0;li<4u;li++){
        const sp_huishi_r4_range *range=&sp_huishi_r4_frames[frame][li];
        int32_t layer_x=cx,layer_y=cy;
        if(ctx->snapshot && ctx->snapshot->boss_visual_clock_valid) {
            if(li==0u) {
                layer_x+=ctx->snapshot->boss_mist_offset_x/SP_GAME_FIXED_ONE;
                layer_y+=ctx->snapshot->boss_mist_offset_y/SP_GAME_FIXED_ONE;
            } else if(li==1u) {
                layer_x+=ctx->snapshot->boss_ring_offset_x/SP_GAME_FIXED_ONE;
                layer_y+=ctx->snapshot->boss_ring_offset_y/SP_GAME_FIXED_ONE;
            }
        }
        for(k=0;k<range->count;k++) {
            const sp_huishi_r4_region *region=&sp_huishi_r4_regions[range->start+k];
            int32_t gap=li==1u && ctx->snapshot && ctx->snapshot->boss_assembly_active ?
                sp_boss_ring_assembly_gap(ctx->snapshot->boss_entry_elapsed):0;
            if(!sp_emit_huishi_r4_sector(ctx,assets[li],region,layer_x,layer_y,opacity[li],gap))return false;
        }
    }
    return true;
}

static bool sp_emit_huishi_r4(sp_view_emit_context *ctx,const sp_entity_view *view,
                              int32_t cx,int32_t cy)
{
    sp_huishi_r4_pose pose=sp_huishi_r4_select(ctx->snapshot,view,ctx->tick);
    return sp_emit_huishi_r4_frame(ctx,pose.frame,pose.opacity,cx,cy);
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
static SP_HOT_RENDER bool sp_emit_ray_sprite(sp_view_emit_context *ctx, uint32_t asset,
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
static bool sp_emit_boss_lasers(sp_view_emit_context *ctx,const sp_entity_view *view,int32_t cx,int32_t cy)
{
    bool rear=(view->reserved&0x80u)!=0u;
    bool warning=view->sprite_id==1u;
    int32_t top=ctx->config->hud_height,bottom=top+ctx->config->world_height;
    if(view->sprite_id!=1u && view->sprite_id!=2u)return true;
    if(rear)bottom=cy<bottom?cy:bottom;else top=cy>top?cy:top;
    if(top<bottom && !sp_emit_boss_laser_vertical(ctx,cx,cy,top,bottom,warning,rear))return false;
    if((view->reserved&0x7fu)==3u && !sp_emit_boss_laser_horizontal(ctx,cx,cy,0,ctx->config->world_width,warning))return false;
    return true;
}



/* 阶段线护盾：8 枚护盾节点绕 Boss 旋转（半径 58px，16 个方位的 Q8 单位圆表），
 * 节点之间每隔一个点亮，护盾吸收命中时整体换成白色闪一下。 */


static uint32_t sp_visual_direction8(sp_fixed vx,sp_fixed vy)
{
    int64_t x=vx,y=vy,ax=x<0?-x:x,ay=y<0?-y:y;
    if(ay*256<=ax*106)return x<0?4u:0u;
    if(ax*256<=ay*106)return y<0?6u:2u;
    return y<0?(x<0?5u:7u):(x<0?3u:1u);
}

static const sp_scenery_occluder *sp_actor_under_scenery(
    const sp_view_emit_context *ctx, int32_t x, int32_t y)
{
    for (unsigned i = 0; i < ctx->scenery_count; ++i) {
        const sp_scenery_occluder *p = &ctx->scenery[i];
        if (y + 12 >= p->y + 35 && y + 12 < p->y + 145 &&
            x >= p->x + 12 && x <= p->x + 150) return p;
    }
    return NULL;
}

static bool sp_emit_scenery_occlusion(sp_view_emit_context *ctx,
    const sp_scenery_occluder *p, int32_t x, int32_t y, bool enemy);

static SP_HOT_RENDER bool sp_emit_entity(const sp_entity_view *view, void *user)
{
    sp_view_emit_context *ctx = (sp_view_emit_context *)user;
    sp_render_command command;
    uint32_t asset;
    int32_t center_x;
    int32_t center_y;
    const sp_scenery_occluder *occluder = NULL;
    if (view->layer != ctx->layer) return true;
    if (ctx->config->reduce_minor_fx && view->kind == SP_ENTITY_EXPLOSION &&
        (view->handle.index & 1u) != 0u &&
        (view->sprite_id == SP_SPRITE_BOLT_IMPACT ||
         view->sprite_id == SP_SPRITE_DRONE_IMPACT ||
         view->sprite_id == SP_SPRITE_ENEMY_DEATH)) return true;
    asset = sp_asset_for_kind(&ctx->config->assets, view->kind);
    center_x = view->x / SP_GAME_FIXED_ONE - ctx->config->camera_x +
               ctx->config->world_shake_x;
    center_y = view->y / SP_GAME_FIXED_ONE - ctx->config->camera_y +
               ctx->config->hud_height + ctx->config->world_shake_y;
    /* 古蜀四种 16px 弹形：八方向均已离线预绘。 */
    if (view->kind == SP_ENTITY_BOSS_BULLET) {
        uint32_t frame=(ctx->tick/5u+view->handle.index)&1u;
        sp_huishi_r4_region region={0,0,24,24,84,84,255};
        region.sx=(uint16_t)(frame*24u);
        region.sy=(uint16_t)(sp_boss_jade_row((uint8_t)view->reserved,
                                             (uint8_t)(view->reserved>>8))*24u);
        return sp_emit_huishi_r4_patch(ctx,ctx->config->assets.boss_bullet_asset,
            &region,center_x,center_y,(view->flags&SP_ENTITY_BULLET_ARMING)?160u:255u);
    }
    if(view->kind==SP_ENTITY_DRONE && ctx->snapshot->drone_switch_ticks) {
        int32_t radius=13+(18-(int32_t)ctx->snapshot->drone_switch_ticks)/3;
        if(!sp_emit_fill(ctx,center_x-radius,center_y-1,3,2,UINT16_C(0x87f8)) ||
           !sp_emit_fill(ctx,center_x+radius-2,center_y-1,3,2,SP_COLOR_GOLD))return false;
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
             age > 17u ? UINT16_C(0xfca4) : SP_COLOR_GOLD);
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
    if (view->kind == SP_ENTITY_BOSS)
        return sp_emit_huishi_r4(ctx,view,center_x,center_y);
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
        if(view->kind==SP_ENTITY_CHASER || view->kind==SP_ENTITY_SPRINTER)
            command.src_x=(int32_t)((frame+((view->reserved&SP_ENEMY_FACING_LEFT)?4u:0u))*32u);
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
                command.src_x = (int32_t)((frame+((view->reserved&SP_ENEMY_FACING_LEFT)?4u:0u))*40u);
            } else {
                uint32_t stealth_frame = (uint32_t)(((ctx->tick / 6u) + view->handle.index) % 4u);
                command.src_asset_id = ctx->config->assets.stealth_states_asset;
                command.src_x = (int32_t)((stealth_frame+((view->reserved&SP_ENEMY_FACING_LEFT)?4u:0u))*40u);
                /* Pulse two opaque poses in one draw; never use the cloaked row. */
                command.src_y = ((ctx->tick / 6u) & 1u) != 0u ? 80 : 0;
            }
        }
    }
    /* Attacks and impact flashes use real RGB565 sprite sheets, no geometry
     * approximations. Source coordinates select the exact animation frame.
     * The source image is never scaled by the renderer. */
    if (view->kind == SP_ENTITY_BOLT) {
        uint32_t frame=(ctx->tick/3u+view->handle.index)%6u;
        uint32_t side=24u,direction=sp_visual_direction8(view->vx,view->vy);
        if(view->sprite_id==SP_SPRITE_DIVINE_FEATHER)command.src_asset_id=ctx->config->assets.divine_feather_asset;
        else if(view->sprite_id==SP_BOLT_PIERCE){command.src_asset_id=ctx->config->assets.bolt_pierce_asset;side=36u;}
        else if(view->sprite_id==SP_BOLT_BLAST){command.src_asset_id=ctx->config->assets.bolt_blast_asset;side=36u;}
        command.width=side;command.height=side;
        command.dst_x=center_x-(int32_t)side/2;command.dst_y=center_y-(int32_t)side/2;
        command.src_x=(int32_t)(frame*side);command.src_y=(int32_t)(direction*side);
    } else if (view->kind == SP_ENTITY_DRONE) {
        uint32_t frame=(ctx->tick/3u+view->handle.index)%8u;
        command.width=24;command.height=24;command.dst_x=center_x-12;command.dst_y=center_y-12;
        command.src_x=(int32_t)(24u*frame);command.src_y=(view->sprite_id&1u)?24:0;
    } else if (view->kind == SP_ENTITY_SHOCKWAVE) {
        /* 320px centered emergency burst: a real eight-frame RGB565 sheet. */
        command.src_asset_id = ctx->config->assets.burst_wave_asset;
        command.op=SP_RENDER_KEY;command.flags=0u;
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
        if((view->sprite_id==SP_SPRITE_STEALTH_CLOAK_IN || view->sprite_id==SP_SPRITE_STEALTH_CLOAK_OUT) && (view->reserved&SP_ENEMY_FACING_LEFT))command.src_x+=(int32_t)(6u*side);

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
    if ((view->flags & SP_ENTITY_DYING) == 0u &&
        (view->kind == SP_ENTITY_PLAYER || view->kind == SP_ENTITY_CHASER ||
         view->kind == SP_ENTITY_SPRINTER || view->kind == SP_ENTITY_ARMORED ||
         view->kind == SP_ENTITY_STEALTH)) {
        occluder = sp_actor_under_scenery(ctx, center_x, center_y);
        if (occluder && view->kind != SP_ENTITY_PLAYER && command.alpha > 198u)
            command.alpha = 198u;
    }
    if((view->kind==SP_ENTITY_PLAYER || occluder) && command.alpha<255u) {
        command.op=SP_RENDER_ALPHA;command.flags=SP_RENDER_FLAG_KEY_ENABLE;
    }
    if (!sp_emit(ctx, &command)) return false;
    if (occluder && !sp_emit_scenery_occlusion(ctx, occluder, center_x, center_y,
                                              view->kind != SP_ENTITY_PLAYER)) return false;
    if ((view->flags & SP_ENTITY_SHIELDED) != 0) {
        return sp_emit_fx_frame(ctx, ctx->config->assets.armored_shield_fx_asset,
                                6u, 32u, center_x, center_y,
                                (uint32_t)view->handle.index, 216u);
    }
    return true;
}

static const sp_gushu_label *sp_find_label(const char *text,uint32_t scale)
{
    for(size_t i=0;i<SP_GUSHU_LABEL_COUNT;++i)
        if(sp_gushu_labels[i].scale==scale && strcmp(sp_gushu_labels[i].text,text)==0)return &sp_gushu_labels[i];
    return NULL;
}

static bool sp_emit_text(sp_view_emit_context *ctx, int32_t x, int32_t y,
                         const char *text, uint16_t color, uint32_t scale)
{
    if((unsigned char)*text>=128u) {
        const sp_gushu_label *label=sp_find_label(text,scale);
        sp_render_command cmd={0};
        if(!label){ctx->status=SP_VIEW_MISSING_ASSET;return false;}
        cmd.op=SP_RENDER_KEY;cmd.src_asset_id=ctx->config->assets.gushu_labels_asset;
        cmd.src_x=label->x;cmd.src_y=label->y;cmd.dst_x=x;cmd.dst_y=y;
        cmd.width=label->w;cmd.height=label->h;cmd.color_key=ctx->config->assets.color_key;
        return sp_emit(ctx,&cmd);
    }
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


/* 无限地图按绝对世界坐标绘制地板、图腾与摆件；所有地图装饰均无碰撞。 */
#define SP_MAP_TILE 512
#define SP_MAP_TILE_SHIFT 9

/* 向下取整除以 2^shift，不用 64 位除法（RV32 上是 libgcc 慢调用）且不依赖负数右移。 */
static int64_t sp_map_floor_div(int64_t n, unsigned shift)
{
    return n >= 0 ? (int64_t)((uint64_t)n >> shift) : -(int64_t)(((uint64_t)(-(n + 1)) >> shift) + 1u);
}

/* 源与目标同步裁剪到战斗区：不覆盖 HUD，也不读出图集边界。 */
static bool sp_emit_map_piece(sp_view_emit_context *ctx, uint32_t asset,
                              int32_t sx, int32_t sy, int64_t dx, int64_t dy,
                              uint32_t w, uint32_t h, bool keyed, uint8_t alpha)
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
    cmd.op = alpha < UINT8_MAX ? SP_RENDER_ALPHA : (keyed ? SP_RENDER_KEY : SP_RENDER_COPY);
    cmd.flags = (alpha < UINT8_MAX && keyed) ? SP_RENDER_FLAG_KEY_ENABLE : 0u;
    cmd.src_asset_id = asset;
    cmd.src_x = (int32_t)sx0; cmd.src_y = (int32_t)sy0;
    cmd.dst_x = (int32_t)dx; cmd.dst_y = (int32_t)dy;
    cmd.width = (uint32_t)(rx - dx); cmd.height = (uint32_t)(by - dy);
    cmd.color_key = ctx->config->assets.color_key;
    cmd.alpha = alpha;
    return sp_emit(ctx, &cmd);
}

/* 与11.01参考版一致：只补画角色重叠的32px区域，保留角色可见度。 */
static bool sp_emit_scenery_occlusion(sp_view_emit_context *ctx,
    const sp_scenery_occluder *p, int32_t x, int32_t y, bool enemy)
{
    int32_t left, top, right, bottom;
    if (x < p->x + 14 || x > p->x + 148) return true;
    left = x - 16 > p->x ? x - 16 : p->x;
    top = y - 16 > p->y ? y - 16 : p->y;
    right = x + 16 < p->x + 160 ? x + 16 : p->x + 160;
    bottom = y + 16 < p->y + 160 ? y + 16 : p->y + 160;
    if (left >= right || top >= bottom) return true;
    return sp_emit_map_piece(ctx, ctx->config->assets.scenery_asset,
        (int32_t)(p->kind * SP_MAP_DECOR_SIZE) + left - p->x, top - p->y,
        left, top, (uint32_t)(right - left), (uint32_t)(bottom - top), true,
        enemy ? 112u : 148u);
}

static bool sp_emit_endless_map(sp_view_emit_context *ctx)
{
    const sp_view_config *c = ctx->config;
    const int64_t cam_x = c->map_origin_x + c->camera_x - c->world_shake_x;
    const int64_t cam_y = c->map_origin_y + c->camera_y - c->world_shake_y;
    const int64_t top = c->hud_height;
    const int64_t first_x = sp_map_floor_div(cam_x, SP_MAP_TILE_SHIFT);
    const int64_t first_y = sp_map_floor_div(cam_y, SP_MAP_TILE_SHIFT);
    const int64_t last_x = sp_map_floor_div(cam_x + c->world_width - 1, SP_MAP_TILE_SHIFT);
    const int64_t last_y = sp_map_floor_div(cam_y + c->world_height - 1, SP_MAP_TILE_SHIFT);
    int64_t tx, ty;
    /* 960x476 视野最多 3x2 块地板，像素量与原整屏背景复制相同。 */
    for (ty = first_y; ty <= last_y; ++ty)
        for (tx = first_x; tx <= last_x; ++tx)
            if (!sp_emit_map_piece(ctx, c->assets.floor_tile_asset, 0, 0,
                                   tx * SP_MAP_TILE - cam_x, ty * SP_MAP_TILE - cam_y + top,
                                   SP_MAP_TILE, SP_MAP_TILE, false, UINT8_MAX)) return false;
    /* 图腾、摆件和阴影均在各自的512px区块内，只需遍历可见区块。 */
    for (ty = first_y; ty <= last_y; ++ty) {
        for (tx = first_x; tx <= last_x; ++tx) {
            sp_map_place mark;
            if (!sp_map_totem_at(tx, ty, &mark)) continue;
            if (!sp_emit_map_piece(ctx, c->assets.map_totem_asset,
                                   (int32_t)(mark.kind * SP_MAP_DECOR_SIZE), 0,
                                   mark.x - cam_x, mark.y - cam_y + top,
                                   SP_MAP_DECOR_SIZE, SP_MAP_DECOR_SIZE, true, UINT8_MAX)) return false;
        }
    }
    for (ty = first_y; ty <= last_y; ++ty) {
        for (tx = first_x; tx <= last_x; ++tx) {
            sp_map_place prop;
            if (!sp_map_scenery_at(tx, ty, &prop)) continue;
            if (prop.kind != 5u && prop.x + 160 > cam_x && prop.x < cam_x + c->world_width &&
                prop.y + 160 > cam_y && prop.y < cam_y + c->world_height) {
                if (ctx->scenery_count == sizeof(ctx->scenery) / sizeof(ctx->scenery[0])) {
                    ctx->status = SP_VIEW_CAPACITY; return false;
                }
                ctx->scenery[ctx->scenery_count++] = (sp_scenery_occluder){
                    (int32_t)(prop.x - cam_x), (int32_t)(prop.y - cam_y + top), prop.kind};
            }
            if (prop.kind != 5u &&
                !sp_emit_map_piece(ctx, c->assets.scenery_shadow_asset, 32, 0,
                                   prop.x - cam_x + 62, prop.y - cam_y + top + 120,
                                   192u, 112u, true, 162u)) return false;
            if (!sp_emit_map_piece(ctx, c->assets.scenery_asset,
                                   (int32_t)(prop.kind * SP_MAP_DECOR_SIZE), 0,
                                   prop.x - cam_x, prop.y - cam_y + top,
                                   SP_MAP_DECOR_SIZE, SP_MAP_DECOR_SIZE, true, UINT8_MAX)) return false;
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







/* HUD 拆成静态与动态两部分。两者一起画时命令顺序与原来完全相同；平台预渲染
 * 静态层后，每帧只画动态部分。动态部分与后画的静态内容在屏幕上互不重叠
 * （动态文字都在第 3 块面板左侧），进度条填充后补画被盖住的刻度，所以叠在静态层
 * 上与逐条绘制逐像素一致（tests/test_hud_static.c 对照验证）。 */
/* 面板由原生矩形组成，文字区没有预画的横线或图案。 */
static bool sp_emit_bronze_panel(sp_view_emit_context *ctx,int32_t x,int32_t y,uint32_t w,uint32_t h,bool selected)
{
    uint16_t edge=selected?SP_COLOR_GOLD:UINT16_C(0x3aa9);
    uint32_t inset=selected?2u:1u;
    if(!sp_emit_fill(ctx,x+(int32_t)inset,y+(int32_t)inset,w-2u*inset,h-2u*inset,
                     selected?UINT16_C(0x0965):UINT16_C(0x0082)) ||
       !sp_emit_fill(ctx,x,y,w,inset,edge) || !sp_emit_fill(ctx,x,y+(int32_t)(h-inset),w,inset,edge) ||
       !sp_emit_fill(ctx,x,y+(int32_t)inset,inset,h-2u*inset,edge) ||
       !sp_emit_fill(ctx,x+(int32_t)(w-inset),y+(int32_t)inset,inset,h-2u*inset,edge))return false;
    for(unsigned corner=0;corner<4;++corner) {
        int32_t px=x+(corner&1u?(int32_t)w-17:5),py=y+(corner&2u?(int32_t)h-6:5);
        int32_t vx=x+(corner&1u?(int32_t)w-6:5),vy=y+(corner&2u?(int32_t)h-17:5);
        if(!sp_emit_fill(ctx,px,py,12,1,edge) || !sp_emit_fill(ctx,vx,vy,1,12,edge))return false;
    }
    return true;
}

static uint32_t sp_numeric_scale(const char *text,uint32_t width,uint32_t scale)
{
    uint32_t base=(uint32_t)(strlen(text)?strlen(text)*6u-1u:0u);
    while(scale>1u && base*scale>width)--scale;
    return scale;
}

#define SP_HUD_STATIC 1u
#define SP_HUD_DYNAMIC 2u



static bool sp_emit_hud_parts(sp_view_emit_context *ctx,const sp_game_snapshot *s,unsigned parts)
{
    char number[32];
    if(parts&SP_HUD_STATIC) {
        if(!sp_emit_copy_region(ctx,ctx->config->assets.gushu_hud_asset,0,0,0,0,960,64))return false;
    }
    if(!(parts&SP_HUD_DYNAMIC))return true;
    uint32_t hp=s->player_max_hp?(uint32_t)s->player_hp*230u/s->player_max_hp:0u;
    uint32_t xp=s->experience_to_next?(uint32_t)((uint64_t)s->experience*230u/s->experience_to_next):0u;
    if(hp>230u)hp=230u;
    if(xp>230u)xp=230u;
    if(!sp_emit_fill(ctx,154,10,232,18,UINT16_C(0x39a7)) ||
       !sp_emit_fill(ctx,155,11,230,16,UINT16_C(0x0843)) ||
       !sp_emit_fill(ctx,155,11,hp,16,UINT16_C(0x8b67)) ||
       !sp_emit_fill(ctx,154,39,232,13,UINT16_C(0x39a7)) ||
       !sp_emit_fill(ctx,155,40,230,11,UINT16_C(0x0843)) ||
       !sp_emit_fill(ctx,155,40,xp,11,UINT16_C(0x3b72)))return false;
    sp_format_numbers(number,sizeof(number),"%u/%u",(unsigned)s->player_hp,(unsigned)s->player_max_hp);
    if(!sp_emit_text(ctx,160,12,number,SP_COLOR_WHITE,2))return false;
    sp_format_numbers(number,sizeof(number),"%u",(unsigned)s->score);
    if(!sp_emit_text(ctx,446,12,number,SP_COLOR_WHITE,2))return false;
    uint32_t seconds=(s->remaining_ticks+59u)/60u;
    sp_format_numbers(number,sizeof(number),"%02u:%02u",(unsigned)(seconds/60u),(unsigned)(seconds%60u));
    if(!sp_emit_text(ctx,446,37,number,SP_COLOR_WHITE,2))return false;
    sp_format_numbers(number,sizeof(number),"%u",(unsigned)ctx->config->debug.sprites);
    uint32_t sprite_scale=sp_numeric_scale(number,96u,2u);
    if(!sp_emit_text(ctx,570,37+(int32_t)(14u-7u*sprite_scale)/2,number,SP_COLOR_WHITE,sprite_scale))return false;
    sp_format_numbers(number,sizeof(number),"%u",(unsigned)s->player_level);
    uint32_t level_scale=sp_numeric_scale(number,30u,2u);
    int32_t level_width=(int32_t)(strlen(number)*6u-1u)*(int32_t)level_scale;
    if(!sp_emit_text(ctx,85-level_width/2,45+(int32_t)(14u-7u*level_scale)/2,number,SP_COLOR_GOLD,level_scale))return false;
    if(s->phase==SP_GAME_PHASE_SETTLEMENT)return true;
    /* 玉符美术完整保留，名称在上方独立签条中，数值落在原图留白。 */
    const int32_t left=((int32_t)ctx->config->framebuffer_width-544)/2;
    const int32_t y=(int32_t)ctx->config->framebuffer_height-54;
    if(!sp_emit_key_region(ctx,ctx->config->assets.talismans_asset,0,0,left,y,544,48))return false;
    const char *weapon=s->bolt_mode==SP_BOLT_PIERCE?"穿刺":s->bolt_mode==SP_BOLT_BLAST?"爆裂":"弩矢";
    const char *names[4]={weapon,"神鸟","冲击波","冲刺"};
    for(unsigned i=0;i<4;++i) {
        int32_t x=left+(int32_t)i*136;
        const sp_gushu_label *label=sp_find_label(names[i],1);
        if(!label){ctx->status=SP_VIEW_MISSING_ASSET;return false;}
        if(!sp_emit_bronze_panel(ctx,x+26,y-20,84,18,false) ||
           !sp_emit_text(ctx,x+68-(int32_t)label->w/2,y-17,names[i],SP_COLOR_WHITE,1))return false;
        if(i==0)sp_format_numbers(number,sizeof(number),"LV %u",(unsigned)(s->evolution_stage+1u));
        else if(i==1) {
            if(!sp_emit_text(ctx,x+70,y+11,s->drone_mode==SP_DRONE_HUNT?"追猎":"环绕",SP_COLOR_WHITE,1))return false;
            if(s->drone_hunt_unlocked && !sp_emit_text(ctx,x+108,y+11,"B",SP_COLOR_GOLD,1))return false;
            continue;
        } else {
            uint32_t ticks=i==2?s->burst_cooldown:s->dash_cooldown;
            if(ticks==0) {
                if(!sp_emit_text(ctx,x+70,y+11,"准备",SP_COLOR_WHITE,1))return false;
                continue;
            }
            sp_format_numbers(number,sizeof(number),"%u.%u",(unsigned)(ticks/60u),(unsigned)(ticks%60u/6u));
        }
        if(!sp_emit_text(ctx,x+70,y+15,number,i==0?SP_COLOR_GOLD:SP_COLOR_WHITE,1))return false;
    }
    return true;
}

static bool sp_emit_performance(sp_view_emit_context *ctx)
{
    char number[24];uint32_t scale;int32_t width;
    const sp_view_debug_stats *d=&ctx->config->debug;
    if(d->presented_frames)sp_format_numbers(number,sizeof(number),"%u.%u",d->fps_x10/10u,d->fps_x10%10u);
    else sp_format_numbers(number,sizeof(number),"--.-");
    scale=sp_numeric_scale(number,72u,2u);width=(int32_t)(strlen(number)*6u-1u)*(int32_t)scale;
    if(!sp_emit_text(ctx,644,15,"FPS",SP_COLOR_GOLD,1) ||
       !sp_emit_text(ctx,748-width,12+(int32_t)(14u-7u*scale)/2,number,SP_COLOR_WHITE,scale))return false;
    if(d->presented_frames)sp_format_numbers(number,sizeof(number),"%u.%02u",d->draw_us/1000u,(d->draw_us%1000u)/10u);
    else sp_format_numbers(number,sizeof(number),"--.--");
    scale=sp_numeric_scale(number,72u,2u);width=(int32_t)(strlen(number)*6u-1u)*(int32_t)scale;
    return sp_emit_text(ctx,644,40,"DRAW",SP_COLOR_GOLD,1) &&
        sp_emit_text(ctx,748-width,37+(int32_t)(14u-7u*scale)/2,number,SP_COLOR_WHITE,scale) &&
        sp_emit_text(ctx,754,40,"MS",SP_COLOR_GOLD,1);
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

/* 封面使用现有图像局部采样：瀑布流动、水面起伏和神树光晕。
 * 所有动效按既有标题时钟推进，240步循环，不改变核心状态或资源包。 */
static bool sp_emit_title_patch(sp_view_emit_context *ctx, uint32_t asset,
    int32_t sx,int32_t sy,int32_t x,int32_t y,uint32_t w,uint32_t h,uint8_t alpha)
{
    sp_render_command c={0};
    if(!alpha)return true;
    c.op=SP_RENDER_ALPHA;c.src_asset_id=asset;c.src_x=sx;c.src_y=sy;
    c.dst_x=x;c.dst_y=y;c.width=w;c.height=h;c.alpha=alpha;
    return sp_emit(ctx,&c);
}

static unsigned sp_title_breathe(uint32_t phase)
{
    static const uint8_t curve[16]={0,10,37,79,128,176,218,245,255,245,218,176,128,79,37,10};
    unsigned index=(phase%240u)/15u, fraction=phase%15u;
    return (curve[index]*(15u-fraction)+curve[(index+1u)%16u]*fraction+7u)/15u;
}

/* 32 步正弦表，幅度 ±2 像素：水面与光点的摆动每步最多变化 1 像素，避免跳动。 */
static const int8_t sp_title_wave[32]={
    0,0,1,1,1,2,2,2,2,2,2,2,1,1,1,0,0,0,-1,-1,-1,-2,-2,-2,-2,-2,-2,-2,-1,-1,-1,0};

/* 字库3倍连字符中有15x3的纯金色矩形，封面光晕、光点与提示线都从这里取色，
 * 不需要新增光效纹理。 */
static bool sp_title_gold_patch(sp_view_emit_context *ctx,int32_t *sx,int32_t *sy)
{
    static const char alphabet[]=SP_FONT_ALPHABET;
    static const uint16_t colors[]=SP_FONT_COLORS;
    const char *dash=alphabet;
    unsigned color=0;
    while(*dash && *dash!='-')++dash;
    while(color<sizeof(colors)/sizeof(colors[0]) && colors[color]!=UINT16_C(0xfd68))++color;
    if(!*dash || color==sizeof(colors)/sizeof(colors[0])){
        ctx->status=SP_VIEW_MISSING_ASSET;return false;
    }
    *sx=(int32_t)(dash-alphabet)*15;
    *sy=(int32_t)(SP_FONT_DEBUG_HEIGHT+color*SP_FONT_COLOR_HEIGHT+21u+9u);
    return true;
}

static bool sp_emit_title_waterfalls(sp_view_emit_context *ctx)
{
    /* 坐标按当前宽屏封面的亮蓝水柱实测：{x,y,宽,高}。
     * 两层错相位的下移副本交替淡入淡出（流动贴图法）：每层只下移 0..11 像素，
     * 在自身不透明度为 0 时归位，因此既无循环接缝也无整块跳动。
     * 顶部 12 行（瀑布落水口）保持静止，第一层为整块复制，不读帧缓冲。 */
    static const int16_t falls[6][4]={
        {103,252,11,38},{158,260,19,46},{295,297,8,30},
        {359,371,11,27},{905,136,24,80},{929,310,15,68}};
    const uint32_t asset=ctx->config->assets.title_background_asset;
    const unsigned span=12u;
    unsigned i;
    for(i=0;i<6u;++i){
        unsigned a=(ctx->tick+i*5u)%span,b=(a+span/2u)%span;
        unsigned weight=(a>span/2u?a-span/2u:span/2u-a)*255u/(span/2u);
        int32_t x=falls[i][0],top=falls[i][1]+(int32_t)span;
        uint32_t w=(uint32_t)falls[i][2],h=(uint32_t)falls[i][3]-span;
        if(!sp_emit_copy_region(ctx,asset,x,top-(int32_t)a,x,top,w,h) ||
           !sp_emit_title_patch(ctx,asset,x,top-(int32_t)b,x,top,w,h,(uint8_t)weight))
            return false;
    }
    return true;
}

static bool sp_emit_title_water(sp_view_emit_context *ctx)
{
    /* 只在纯水面矩形内做 2 像素高的横向错位，避开石块、灌木与桥面。
     * 位移随行号与时间按正弦推进，形成缓慢向下传播的细碎波纹。 */
    static const int16_t lakes[4][4]={
        {76,404,244,34},{200,394,170,10},{640,420,188,52},{856,420,104,22}};
    const uint32_t asset=ctx->config->assets.title_background_asset;
    unsigned i,row;
    for(i=0;i<4u;++i)for(row=0;row<(unsigned)lakes[i][3];row+=2u){
        int32_t y=lakes[i][1]+(int32_t)row;
        int32_t shift=sp_title_wave[((unsigned)y*3u/2u-ctx->tick/4u)%32u];
        int32_t x=lakes[i][0],w=lakes[i][2];
        if(!shift)continue;
        /* 向右移时左缘留一列原图，避免读到矩形外的岸边像素。 */
        if(!sp_emit_copy_region(ctx,asset,x+(shift<0?-shift:0),y,x+(shift>0?shift:0),y,
            (uint32_t)(w-(shift<0?-shift:shift)),2u))return false;
    }
    return true;
}

static bool sp_emit_title_tree_light(sp_view_emit_context *ctx,int32_t sx,int32_t sy)
{
    /* 4 秒一次的缓慢呼吸，峰值较低：只让神树周围微微发亮，不把门洞整体刷平。 */
    unsigned row,col,strength=10u+sp_title_breathe(ctx->tick%240u)*44u/255u;
    for(row=0;row<24u;++row)for(col=0;col<14u;++col){
        int32_t nx=(int32_t)col*2-13,ny=(int32_t)row*2-23;
        unsigned distance=(unsigned)(nx*nx*3+ny*ny);
        unsigned weight,alpha;
        if(distance>=576u)continue;
        weight=576u-distance;alpha=weight*weight*strength/(576u*576u);
        if(!sp_emit_title_patch(ctx,ctx->config->assets.hud_font_asset,sx,sy,
            618+(int32_t)col*10,274+(int32_t)row*3,10u,3u,(uint8_t)alpha))return false;
    }
    return true;
}

static bool sp_emit_title_torches(sp_view_emit_context *ctx,int32_t sx,int32_t sy)
{
    /* 火把与桥头小灯：{火焰中心x,y,光晕半径,相位}。亮度取不规则表并逐帧线性插值，
     * 各灯相位错开，避免整齐的同步脉动；光晕由 6x3 金色小块按圆形衰减拼成。 */
    static const uint8_t flicker[16]={
        180,226,150,240,196,128,212,252,168,232,140,204,246,158,218,186};
    static const int16_t torches[3][4]={{600,343,16,0},{737,360,16,7},{707,411,9,12}};
    const uint32_t font=ctx->config->assets.hud_font_asset;
    unsigned i;
    for(i=0;i<3u;++i){
        uint32_t t=ctx->tick+(uint32_t)torches[i][3]*13u;
        unsigned k=(t/5u)%16u,f=t%5u;
        unsigned level=(flicker[k]*(5u-f)+flicker[(k+1u)%16u]*f)/5u;
        int32_t cx=torches[i][0],cy=torches[i][1],r=torches[i][2];
        unsigned r2=(unsigned)(r*r),strength=14u+level*34u/255u;
        int32_t bx,by;
        /* 金色取色块只有 3 行高，光晕块与火焰叠加都不能超过 3 行，否则会读到色键洋红。 */
        for(by=-r;by<r;by+=3)for(bx=-r;bx<r;bx+=6){
            int32_t dx=bx+3,dy=by+1;
            unsigned d2=(unsigned)(dx*dx+dy*dy),w;
            if(d2>=r2)continue;
            w=r2-d2;
            if(!sp_emit_title_patch(ctx,font,sx,sy,cx+bx,cy+by,6u,3u,
                (uint8_t)(w*w*strength/(r2*r2))))return false;
        }
        /* 火焰本体随亮度略微增亮，暗时几乎看不出叠加。 */
        for(by=-5;by<4;by+=3)
            if(!sp_emit_title_patch(ctx,font,sx,sy,cx-3,cy+by,6u,3u,(uint8_t)(level*level/1024u)))
                return false;
    }
    return true;
}

static bool sp_emit_title_ambient(sp_view_emit_context *ctx)
{
    /* 金色萤火：从水面与台阶缓慢升起，左右正弦轻摆，淡入淡出，各自错开相位。 */
    static const int16_t motes[10][2]={
        {464,409},{512,380},{566,348},{628,362},{665,324},
        {703,365},{742,330},{786,378},{831,326},{866,388}};
    const uint32_t font=ctx->config->assets.hud_font_asset;
    int32_t sx,sy;
    unsigned i;
    if(!sp_title_gold_patch(ctx,&sx,&sy) || !sp_emit_title_waterfalls(ctx) ||
       !sp_emit_title_water(ctx) || !sp_emit_title_tree_light(ctx,sx,sy) ||
       !sp_emit_title_torches(ctx,sx,sy))return false;
    for(i=0;i<10u;++i){
        unsigned age=(ctx->tick+i*53u)%360u;
        unsigned fade=age<60u?age:age>300u?360u-age:60u;
        unsigned alpha=fade*fade*200u/3600u;
        int32_t x=motes[i][0]+sp_title_wave[(age/6u+i*7u)%32u];
        int32_t y=motes[i][1]-(int32_t)(age/5u);
        if(!sp_emit_title_patch(ctx,font,sx,sy,x-1,y-1,4u,3u,(uint8_t)(alpha/4u)) ||
           !sp_emit_title_patch(ctx,font,sx,sy,x,y+2,2u,1u,(uint8_t)(alpha/4u)) ||
           !sp_emit_title_patch(ctx,font,sx,sy,x,y,2u,2u,(uint8_t)alpha))return false;
    }
    return true;
}

/* 过渡进度 step/total 的平滑曲线（两端缓动），返回 0..255 的不透明度。 */
static uint8_t sp_title_fade_alpha(uint32_t step,uint32_t total)
{
    uint32_t p=step>=total?256u:step*256u/total;
    uint32_t a=p*p*(768u-2u*p)/65536u;
    return (uint8_t)(a>255u?255u:a);
}

static bool sp_emit_title(sp_view_emit_context *ctx)
{
    const sp_gushu_label *label=sp_find_label("开始探险",2u);
    const sp_gushu_label *modes[2]={sp_find_label("正常模式",2u),sp_find_label("演示模式",2u)};
    sp_render_command prompt={0};
    unsigned glint=sp_title_breathe(ctx->tick%240u);
    int32_t sx,sy,x,selected_x=ctx->snapshot->play_mode==SP_PLAY_DEMO?200:72;
    if(!label || !modes[0] || !modes[1]){ctx->status=SP_VIEW_MISSING_ASSET;return false;}
    if(ctx->tick<SP_VIEW_TITLE_ENTER_FADE){
        /* 开机或重开时由黑淡入：只画黑底和半透明封面，淡入完成后再出现动效与菜单。 */
        return sp_emit_fill(ctx,0,0,960u,540u,0u) &&
            sp_emit_title_patch(ctx,ctx->config->assets.title_background_asset,0,0,0,0,960u,540u,
                sp_title_fade_alpha(ctx->tick,SP_VIEW_TITLE_ENTER_FADE));
    }
    if(!sp_emit_copy_region(ctx,ctx->config->assets.title_background_asset,0,0,0,0,960,540) ||
       !sp_emit_title_ambient(ctx) || !sp_title_gold_patch(ctx,&sx,&sy))return false;
    prompt.op=SP_RENDER_ALPHA;prompt.flags=SP_RENDER_FLAG_KEY_ENABLE;
    prompt.src_asset_id=ctx->config->assets.gushu_labels_asset;
    prompt.src_x=label->x;prompt.src_y=label->y;prompt.width=label->w;prompt.height=label->h;
    prompt.dst_x=72;prompt.dst_y=258;prompt.color_key=ctx->config->assets.color_key;
    prompt.alpha=(uint8_t)(224u+glint/8u);
    if(!sp_emit(ctx,&prompt))return false;
    for(unsigned i=0;i<2u;++i){
        prompt.src_x=modes[i]->x;prompt.src_y=modes[i]->y;
        prompt.width=modes[i]->w;prompt.height=modes[i]->h;
        prompt.dst_x=72+(int32_t)i*128;prompt.dst_y=292;
        prompt.alpha=(uint8_t)(i==ctx->snapshot->play_mode?240u:112u);
        if(!sp_emit(ctx,&prompt))return false;
    }
    /* 提示下划线：淡金底线常驻，高光沿缓动曲线往返，两端减速，不再从头跳回。 */
    for(x=selected_x;x<selected_x+96;x+=16)
        if(!sp_emit_title_patch(ctx,ctx->config->assets.hud_font_asset,sx,sy,
            x,318,16u,1u,56u))return false;
    return sp_emit_title_patch(ctx,ctx->config->assets.hud_font_asset,sx,sy,
            selected_x+(int32_t)(glint*80u/255u),318,16u,1u,(uint8_t)(120u+glint/3u)) &&
        sp_emit_text(ctx,72,323,"ENTER / A",SP_COLOR_GOLD,2) &&
        sp_emit_text(ctx,200,327,"LEFT / RIGHT",SP_COLOR_GOLD,1) &&
        sp_emit_text(ctx,72,355,"移动",SP_COLOR_WHITE,2) &&
        sp_emit_text(ctx,162,360,"WASD / D-PAD",SP_COLOR_WHITE,2) &&
        sp_emit_text(ctx,72,387,"冲刺",SP_COLOR_WHITE,2) &&
        sp_emit_text(ctx,162,392,"SHIFT / Y",SP_COLOR_WHITE,2) &&
        sp_emit_text(ctx,72,419,"冲击波",SP_COLOR_WHITE,2) &&
        sp_emit_text(ctx,162,424,"SPACE / X",SP_COLOR_WHITE,2);
}

/* V7D: small authored bitmap pictograms; no platform font dependencies.
 * Each 12x12 pattern is pixel art, not a large texture/alpha-blended overlay.
 * # is the primary accent and + the secondary highlight. */
static const char *sp_upgrade_label(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return "弩威精进";
    case SP_UPGRADE_FIRE_RATE: return "连发疾射";
    case SP_UPGRADE_BOLT_COUNT: return "三矢齐发";
    case SP_UPGRADE_MAX_HP: return "命元充盈";
    case SP_UPGRADE_MOVE_SPEED: return "神行迅影";
    case SP_UPGRADE_PICKUP_RADIUS: return "灵息牵引";
    case SP_UPGRADE_DRONE: return "神鸟强化";
    case SP_UPGRADE_SHOCKWAVE: return "震荡灵环";
    case SP_UPGRADE_PIERCE: return "破障穿云";
    case SP_UPGRADE_BLAST: return "炎爆裂矢";
    case SP_UPGRADE_HUNT_DRONE: return "逐影神鸟";
    case SP_UPGRADE_RAIL_SPIKE: return "贯甲青锥";
    case SP_UPGRADE_ARMOR_BREAKER: return "裂甲重锥";
    case SP_UPGRADE_CLUSTER_BURST: return "散华连矢";
    case SP_UPGRADE_PLASMA_FIELD: return "灵场余辉";
    case SP_UPGRADE_RAIL_LANCE: return "贯日长矛";
    case SP_UPGRADE_NOVA_CHAIN: return "星辉连锁";
    default: return "未知";
    }
}

/* Descriptions describe CURRENT mechanics, not imagined perks. */
static const char *sp_upgrade_hint_top(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return "弩矢威力提升";
    case SP_UPGRADE_FIRE_RATE: return "缩短射击间隔";
    case SP_UPGRADE_BOLT_COUNT: return "每轮增加弩矢";
    case SP_UPGRADE_MAX_HP: return "增加生命上限";
    case SP_UPGRADE_MOVE_SPEED: return "提高移动速度";
    case SP_UPGRADE_PICKUP_RADIUS: return "扩大拾取范围";
    case SP_UPGRADE_DRONE: return "提升神鸟伤害";
    case SP_UPGRADE_SHOCKWAVE: return "增强冲击波威力";
    case SP_UPGRADE_PIERCE: return "弩矢穿透敌人";
    case SP_UPGRADE_BLAST: return "命中造成爆炸";
    case SP_UPGRADE_HUNT_DRONE: return "神鸟自动追敌";
    case SP_UPGRADE_RAIL_SPIKE: return "弩矢速度增强";
    case SP_UPGRADE_ARMOR_BREAKER: return "对重甲额外破防";
    case SP_UPGRADE_CLUSTER_BURST: return "弹矢分裂三枚";
    case SP_UPGRADE_PLASMA_FIELD: return "形成持续灵场";
    case SP_UPGRADE_RAIL_LANCE: return "蓄势强化贯击";
    case SP_UPGRADE_NOVA_CHAIN: return "引发连环爆裂";
    default: return "";
    }
}

static const char *sp_upgrade_hint_bottom(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return "单次伤害+2";
    case SP_UPGRADE_FIRE_RATE: return "更快连续发射";
    case SP_UPGRADE_BOLT_COUNT: return "一次射出更多";
    case SP_UPGRADE_MAX_HP: return "立即恢复生命";
    case SP_UPGRADE_MOVE_SPEED: return "移动速度+1";
    case SP_UPGRADE_PICKUP_RADIUS: return "远处吸取经验";
    case SP_UPGRADE_DRONE: return "每次伤害+1";
    case SP_UPGRADE_SHOCKWAVE: return "冷却时间缩短";
    case SP_UPGRADE_PIERCE: return "最多命中三次";
    case SP_UPGRADE_BLAST: return "命中触发范围伤";
    case SP_UPGRADE_HUNT_DRONE: return "主动追击目标";
    case SP_UPGRADE_RAIL_SPIKE: return "最多命中五次";
    case SP_UPGRADE_ARMOR_BREAKER: return "重甲目标克星";
    case SP_UPGRADE_CLUSTER_BURST: return "附加多段伤害";
    case SP_UPGRADE_PLASMA_FIELD: return "持续四次脉冲";
    case SP_UPGRADE_RAIL_LANCE: return "每四发蓄力一次";
    case SP_UPGRADE_NOVA_CHAIN: return "范围连锁爆炸";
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
    case SP_ROUTE_PIERCE: return "穿刺";
    case SP_ROUTE_BLAST: return "爆裂";
    case SP_ROUTE_PLASMA: return "灵场";
    default: return "通用";
    }
}







static bool sp_emit_centered_text(sp_view_emit_context *ctx,int32_t center,int32_t y,const char *text,uint16_t color,uint32_t scale)
{
    const sp_gushu_label *label=(unsigned char)*text>=128u?sp_find_label(text,scale):NULL;
    int32_t width=label?label->w:(int32_t)((strlen(text)?strlen(text)*6u-1u:0u)*scale);
    return sp_emit_text(ctx,center-width/2,y,text,color,scale);
}



static bool sp_emit_upgrade(sp_view_emit_context *ctx,const sp_game *game,const sp_game_snapshot *snapshot)
{
    sp_upgrade_option options[SP_GAME_UPGRADE_CHOICES];size_t count=0;
    if(sp_game_get_upgrade_options(game,options,SP_GAME_UPGRADE_CHOICES,&count)!=SP_GAME_OK) {
        ctx->status=SP_VIEW_GAME_ERROR;return false;
    }
    /* 不用整块不透明底板：保留场景、卡面纹样、图标底座和下方玉符。 */
    if(!sp_emit_key_region(ctx,ctx->config->assets.upgrade_relic_asset,16,193,384,82,192,32) ||
       !sp_emit_centered_text(ctx,480,86,"选择升级",SP_COLOR_WHITE,2))return false;
    for(size_t i=0;i<count;++i) {
        bool selected=i==snapshot->selected_upgrade;
        int32_t x=104+(int32_t)i*264,y=selected?122:126;char level[32];
        unsigned index=(unsigned)options[i].id-1u;
        if(!sp_emit_key_region(ctx,ctx->config->assets.upgrade_relic_asset,selected?224:0,0,x,y,224,304) ||
           !sp_emit_key_region(ctx,ctx->config->assets.upgrade_relic_asset,
            (int32_t)(index%4u)*64,304+(int32_t)(index/4u)*64,x+80,y+98,64,64) ||
           !sp_emit_centered_text(ctx,x+112,y+23,sp_upgrade_route_label(options[i].id),SP_COLOR_WHITE,1) ||
           !sp_emit_centered_text(ctx,x+112,y+198,sp_upgrade_label(options[i].id),SP_COLOR_WHITE,2) ||
           !sp_emit_centered_text(ctx,x+112,y+236,sp_upgrade_hint_top(options[i].id),SP_COLOR_WHITE,1) ||
           !sp_emit_centered_text(ctx,x+112,y+254,sp_upgrade_hint_bottom(options[i].id),SP_COLOR_WHITE,1))return false;
        sp_format_numbers(level,sizeof(level),"LV %u / %u",(unsigned)options[i].level_before,(unsigned)options[i].level_after);
        if(!sp_emit_centered_text(ctx,x+112,y+285,level,SP_COLOR_GOLD,1))return false;
    }
    return sp_emit_text(ctx,280,445,"左右选择",SP_COLOR_WHITE,1) &&
        sp_emit_text(ctx,344,444,"WASD / D-PAD",SP_COLOR_WHITE,2) &&
        sp_emit_text(ctx,536,445,"确认升级",SP_COLOR_WHITE,1) &&
        sp_emit_text(ctx,600,444,"ENTER / A",SP_COLOR_WHITE,2);
}


static bool sp_emit_jade_ui(sp_view_emit_context *ctx,int32_t sx,int32_t sy,
                            int32_t x,int32_t y,uint32_t w,uint32_t h)
{
    sp_render_command c={0};
    c.op=SP_RENDER_KEY;c.src_asset_id=ctx->config->assets.boss_ui_asset;
    c.src_x=sx;c.src_y=sy;c.dst_x=x;c.dst_y=y;c.width=w;c.height=h;
    c.color_key=ctx->config->assets.color_key;
    return sp_emit(ctx,&c);
}

static void sp_session_u64(char *out,size_t capacity,uint64_t value)
{
    char digits[24];size_t n=0,i=0;
    do {digits[n++]=(char)('0'+value%10u);value/=10u;} while(value);
    while(n && i+1u<capacity)out[i++]=digits[--n];
    if(capacity)out[i]='\0';
}

static void sp_session_stat_text(const sp_game_snapshot *s,unsigned field,uint32_t sprites,
                                  char *out,size_t capacity)
{
    uint64_t seconds=s->tick/SP_GAME_TICK_HZ;
    if(field==1u) {
        size_t n;
        sp_session_u64(out,capacity,seconds/60u);
        n=strlen(out);
        if(n==1u && capacity>1u) {out[1]=out[0];out[0]='0';out[2]='\0';n=2u;}
        if(n+3u<capacity) {
            out[n++]=':';out[n++]=(char)('0'+(seconds%60u)/10u);
            out[n++]=(char)('0'+seconds%10u);out[n]='\0';
        }
    } else sp_session_u64(out,capacity,field==0u?s->score:
        field==2u?(uint64_t)s->enemy_kill_events+(s->boss_victory?1u:0u):sprites);
}

static bool sp_emit_session_menu(sp_view_emit_context *ctx,const sp_game_snapshot *s,bool paused)
{
    static const char *labels[4]={"得分","时间","击破","SPRITES"};
    bool lost=!paused && s->player_hp==0u;
    const char *title=paused?"游戏暂停":lost?"探索失败":"遗迹重光";
    const char *subtitle=paused?"青玉纹忆":lost?"纹忆未散":"晦蚀已散";
    uint16_t accent=paused?UINT16_C(0x87f8):lost?UINT16_C(0xc45d):SP_COLOR_GOLD;
    int32_t x=((int32_t)ctx->config->framebuffer_width-384)/2;
    int32_t y=((int32_t)ctx->config->framebuffer_height-320)/2;
    sp_render_command c={0};
    for(uint32_t py=0;py<ctx->config->framebuffer_height;py+=64u)
        for(uint32_t px=0;px<ctx->config->framebuffer_width;px+=64u) {
            c.op=SP_RENDER_ALPHA;c.src_asset_id=ctx->config->assets.session_dim_asset;
            c.dst_x=(int32_t)px;c.dst_y=(int32_t)py;
            c.width=ctx->config->framebuffer_width-px;c.height=ctx->config->framebuffer_height-py;
            if(c.width>64u)c.width=64u;
            if(c.height>64u)c.height=64u;
            c.alpha=SP_SESSION_DIM_ALPHA;
            if(!sp_emit(ctx,&c))return false;
        }
    memset(&c,0,sizeof(c));c.op=SP_RENDER_KEY;c.src_asset_id=ctx->config->assets.session_panel_asset;
    c.dst_x=x;c.dst_y=y;c.width=384;c.height=320;c.color_key=ctx->config->assets.color_key;
    if(!sp_emit(ctx,&c) ||
       !sp_emit_centered_text(ctx,x+192,y+66,title,SP_COLOR_WHITE,3) ||
       !sp_emit_centered_text(ctx,x+192,y+109,subtitle,SP_COLOR_WHITE,1) ||
       !sp_emit_fill(ctx,x+72,y+129,240,1,UINT16_C(0x3a87)) ||
       !sp_emit_fill(ctx,x+164,y+128,56,3,accent) ||
       !sp_emit_fill(ctx,x+192,y+138,1,90,UINT16_C(0x2246)) ||
       !sp_emit_fill(ctx,x+58,y+182,268,1,UINT16_C(0x2246)))return false;
    for(unsigned field=0;field<4u;++field) {
        char value[32];uint32_t scale=3;
        int32_t center=x+(field%2u?264:120),top=y+138+(int32_t)(field/2u)*50;
        sp_session_stat_text(s,field,ctx->config->debug.sprites,value,sizeof(value));
        while(scale>1u && strlen(value)*6u*scale>132u)--scale;
        if(!sp_emit_centered_text(ctx,center,top,labels[field],SP_COLOR_WHITE,1) ||
           !sp_emit_centered_text(ctx,center,top+17,value,SP_COLOR_WHITE,scale))return false;
    }
    return sp_emit_jade_ui(ctx,0,48,x+80,y+232,224,24) &&
        sp_emit_centered_text(ctx,x+192,y+241,paused?"MENU / B":"R / VIEW",SP_COLOR_WHITE,1) &&
        sp_emit_centered_text(ctx,x+192,y+262,"返回封面 / XBOX",SP_COLOR_WHITE,1);
}

static bool sp_emit_settlement(sp_view_emit_context *ctx,const sp_game_snapshot *s)
{
    return sp_emit_session_menu(ctx,s,false);
}


static bool sp_emit_essence_mote(sp_view_emit_context *ctx,sp_fixed x,sp_fixed y,
                                uint16_t ordinal,uint8_t alpha)
{
    uint32_t asset=ctx->config->assets.boss_bullet_asset;
    sp_huishi_r4_region region={0,0,24,24,84,84,255};
    int32_t cx=x/SP_GAME_FIXED_ONE-ctx->config->camera_x+ctx->config->world_shake_x;
    int32_t cy=y/SP_GAME_FIXED_ONE-ctx->config->camera_y+ctx->config->hud_height+
               ctx->config->world_shake_y;
    if(!alpha)return true;
    region.sx=(uint16_t)(((ctx->tick/8u+ordinal)&1u)*24u);
    /* Native pearl cell, shared color-key/alpha clipping; never a damaging entity. */
    return sp_emit_huishi_r4_patch(ctx,asset,&region,cx,cy,alpha);
}

static bool sp_emit_boss_essence_source(const sp_boss_essence_source *source,
                                      uint16_t ordinal,void *user)
{
    sp_view_emit_context *ctx=(sp_view_emit_context *)user;
    const sp_game_snapshot *s=ctx->snapshot;
    uint32_t t=s->boss_entry_elapsed;
    sp_boss_essence_pose pose;
    if(t<SP_BOSS_ESSENCE_DISSOLVE_TICKS && source->kind!=SP_ENTITY_NONE && source->alpha) {
        sp_entity_view ghost;
        uint32_t asset=sp_asset_for_kind(&ctx->config->assets,(sp_entity_kind)source->kind);
        if(asset && asset!=UINT32_MAX) {
            const uint32_t saved_tick=ctx->tick;
            const bool saved_animation=ctx->run_animation;
            const uint8_t saved_layer=ctx->layer;
            bool ok;
            memset(&ghost,0,sizeof(ghost));ghost.kind=(sp_entity_kind)source->kind;
            ghost.x=source->x;ghost.y=source->y;ghost.width=source->width;ghost.height=source->height;
            ghost.sprite_id=source->sprite_id;ghost.reserved=source->reserved;
            ghost.handle.index=source->source_index;ghost.handle.generation=source->source_generation;
            ghost.flags=SP_ENTITY_ALIVE;ghost.layer=3u;
            ghost.alpha=(uint8_t)((uint32_t)source->alpha*(SP_BOSS_ESSENCE_DISSOLVE_TICKS-t)/
                                 SP_BOSS_ESSENCE_DISSOLVE_TICKS);
            /* Weapons/tells cease at conversion. The saved source keeps its
             * identity/facing and a frozen walk frame while the body dissolves. */
            ctx->tick=(uint32_t)(s->tick>=t?s->tick-t:0u);ctx->run_animation=true;ctx->layer=ghost.layer;
            ok=sp_emit_entity(&ghost,ctx);
            ctx->tick=saved_tick;ctx->run_animation=saved_animation;ctx->layer=saved_layer;
            if(!ok)return false;
        }
    }
    pose=sp_boss_essence_sample(source->x,source->y,s->boss_core_x,s->boss_core_y,t,ordinal);
    if(!pose.arrived) {
        uint32_t count=s->boss_essence_count?s->boss_essence_count:8u;
        uint32_t stride=(count+SP_BOSS_ESSENCE_TRAIL_LIMIT-1u)/SP_BOSS_ESSENCE_TRAIL_LIMIT;
        if(ordinal%stride==0u && t>20u) {
            unsigned lag;
            for(lag=8u;lag>=4u;lag-=4u) {
                sp_boss_essence_pose trail=sp_boss_essence_sample(source->x,source->y,
                    s->boss_core_x,s->boss_core_y,t-lag,ordinal);
                if(!sp_emit_essence_mote(ctx,trail.x,trail.y,ordinal,
                    (uint8_t)((uint32_t)trail.alpha*(lag==8u?36u:72u)/255u)))return false;
            }
        }
        if(!sp_emit_essence_mote(ctx,pose.x,pose.y,ordinal,pose.alpha))return false;
    }
    return true;
}

static bool sp_emit_boss_assembly_sources(sp_view_emit_context *ctx,const sp_game *game)
{
    static const int16_t ambient[8][2]={
        {-112,0},{-80,-80},{0,-112},{80,-80},{112,0},{80,80},{0,112},{-80,80}};
    unsigned i;
    if(!ctx->snapshot->boss_assembly_active)return true;
    if(sp_game_visit_boss_essence_sources(game,sp_emit_boss_essence_source,ctx)!=SP_GAME_OK) {
        ctx->status=SP_VIEW_GAME_ERROR;return false;
    }
    if(ctx->status!=SP_VIEW_OK)return false;
    if(!ctx->snapshot->boss_essence_count) {
        /* Empty-field fallback is ambient essence, never invented mob kills. */
        for(i=0u;i<8u;++i) {
            sp_boss_essence_source source;
            memset(&source,0,sizeof(source));
            source.x=ctx->snapshot->boss_core_x+ambient[i][0]*SP_GAME_FIXED_ONE;
            source.y=ctx->snapshot->boss_core_y+ambient[i][1]*SP_GAME_FIXED_ONE;
            if(!sp_emit_boss_essence_source(&source,(uint16_t)i,ctx))return false;
        }
    }
    return true;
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
    /* Boss 面板（x 656–944，y 11–58）显示时，右上角 FPS 框会压住面板右侧的阶段文字，
     * 此时把 FPS 放进下方统计框的第一行，其余各行下移一行。 */
    bool boss_panel = ctx->snapshot != NULL && ctx->snapshot->boss_max_hp != 0u;
    int32_t y = boss_panel ? 91 : 79;
    if (!d->enabled) return true;
    if (d->fps_x10)
        sp_format_numbers(text, sizeof(text), "FPS %u.%u", d->fps_x10 / 10u, d->fps_x10 % 10u);
    else
        sp_format_numbers(text, sizeof(text), "FPS --.-");
    /* 固定位置和背景，保持数字清楚且不遮住原有 HUD。 */
    if (boss_panel) {
        if (!sp_emit_fill(ctx, x - 8, 72, 280, 106, UINT16_C(0x0841)) ||
            !sp_emit_debug_text(ctx, x, 79, text, SP_COLOR_CYAN)) return false;
    } else {
        if (!sp_emit_fill(ctx, right - 80, 8, 72, 18, UINT16_C(0x0841)) ||
            !sp_emit_fill(ctx, x - 8, 72, 280, 94, UINT16_C(0x0841)) ||
            !sp_emit_debug_text(ctx, right - 74, 13, text, SP_COLOR_CYAN)) return false;
    }
    sp_format_numbers(text, sizeof(text), "CPU %u.%02u MS  VIEW %u.%02u MS",
                      d->logic_us / 1000u, (d->logic_us % 1000u) / 10u,
                      d->view_us / 1000u, (d->view_us % 1000u) / 10u);
    if (!sp_emit_debug_text(ctx, x, y, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "DRAW %u.%02u MS  STEPS %u",
                      d->draw_us / 1000u, (d->draw_us % 1000u) / 10u, d->logic_steps);
    if (!sp_emit_debug_text(ctx, x, y + 12, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "SUB %u.%02u MS  WAIT %u.%02u MS",
                      d->submit_us / 1000u, (d->submit_us % 1000u) / 10u,
                      d->present_us / 1000u, (d->present_us % 1000u) / 10u);
    if (!sp_emit_debug_text(ctx, x, y + 24, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "BUF %u.%02u MS", d->buffer_us / 1000u, (d->buffer_us % 1000u) / 10u);
    if (!sp_emit_debug_text(ctx, x, y + 36, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "ENEMY %u  SPRITE %u  CMD %u", d->enemies, d->sprites, d->commands);
    if (!sp_emit_debug_text(ctx, x, y + 48, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "FRAME %u  REPEAT %u", d->presented_frames, d->repeat_frames);
    if (!sp_emit_debug_text(ctx, x, y + 60, text, SP_COLOR_WHITE)) return false;
    sp_format_numbers(text, sizeof(text), "UF %u  RD %u", d->underflow_frames, d->read_errors);
    return sp_emit_debug_text(ctx, x, y + 72, text,
                        d->underflow_frames || d->read_errors ? SP_COLOR_RED : SP_COLOR_GREEN);
}

static const char *sp_boss_spell_name(uint8_t attack)
{
    switch (attack) {
    case SP_BOSS_ATTACK_FAN: return "纹忆散珠";
    case SP_BOSS_ATTACK_AIMED: return "青玉连刃";
    case SP_BOSS_ATTACK_SPIRAL: return "回纹双旋";
    case SP_BOSS_ATTACK_PETAL: return "羽纹四象";
    case SP_BOSS_ATTACK_RING: return "晦蚀日轮";
    case SP_BOSS_ATTACK_DRIFT: return "裂纹星雨";
    case SP_BOSS_ATTACK_LASER_TELL:
    case SP_BOSS_ATTACK_LASER: return "晦蚀贯光";
    default: return "恢复";
    }
}

/* Boss 面板占用 HUD 右侧模块的内框（288x42），盖住生存模式的计时与操作提示，
 * 不遮挡战斗区。血条上的三条刻度画在三条阶段线上，已越过的变暗；
 * 血条下方细条是当前招式进度；第三行左侧招式名，右侧是护盾、破甲或倒计时。 */
static bool sp_emit_boss_panel(sp_view_emit_context *ctx,const sp_game_snapshot *s)
{
    uint32_t hp=s->boss_max_hp?(uint32_t)s->boss_hp*124u/s->boss_max_hp:0;
    uint8_t icon=sp_boss_jade_for_attack(s->boss_attack);
    const char *phase=s->boss_phase==3u?"III":s->boss_phase==2u?"II":"I";
    const char *skill=s->boss_assembly_active?
        (s->boss_entry_elapsed<SP_BOSS_ESSENCE_LAST_ARRIVAL?"精髓汇聚":"核心成形"):
        s->boss_weakpoint?"核心暴露":sp_boss_spell_name(s->boss_attack);
    if(s->boss_assembly_active)
        skill=s->boss_entry_elapsed<SP_BOSS_ESSENCE_LAST_ARRIVAL?"精髓汇聚  无伤登场":"核心成形  无伤登场";
    else if(s->boss_transition_ticks && s->phase==SP_GAME_PHASE_RUNNING)
        skill=s->boss_phase==3u?"第三阶段  晦蚀日轮":"第二阶段  回纹双旋";
    if(hp>124u)hp=124u;
    if(s->boss_attack==SP_BOSS_ATTACK_LASER || s->boss_attack==SP_BOSS_ATTACK_LASER_TELL)icon=SP_BOSS_JADE_SUN;
    return sp_emit_jade_ui(ctx,0,0,780,8,168,48) &&
        sp_emit_text(ctx,812,15,"晦蚀核心",SP_COLOR_WHITE,1) &&
        sp_emit_text(ctx,913,16,phase,SP_COLOR_GOLD,1) &&
        sp_emit_fill(ctx,812,30,124,4,UINT16_C(0x1126)) &&
        sp_emit_fill(ctx,812,30,hp,4,UINT16_C(0x3b72)) &&
        sp_emit_jade_ui(ctx,(int32_t)icon*16,80,786,36,16,16) &&
        sp_emit_text(ctx,812,38,skill,SP_COLOR_WHITE,1);
}


/* 战斗区中部横幅：从中心向两侧展开的暗色底带加上下光边，标题 3 倍字。 */


/* 入场 WARNING：上下两条滚动警示条，中间红色大字闪烁。 */


/* Boss 战全部覆盖层：死亡终爆白闪、入场警告、转场横幅、击破横幅、HUD 面板。 */
static bool sp_emit_boss_overlays(sp_view_emit_context *ctx,const sp_game_snapshot *s)
{
    return !s->boss_max_hp || sp_emit_boss_panel(ctx,s);
}

/* 实体已按图层顺序到达：先把当前层设为实体所在层，再走单层输出逻辑。 */
static SP_HOT_RENDER bool sp_emit_entity_in_order(const sp_entity_view *view, void *user)
{
    ((sp_view_emit_context *)user)->layer = view->layer;
    return sp_emit_entity(view, user);
}

sp_view_status sp_game_view_emit(const sp_game *game,
                                 const sp_game_snapshot *snapshot,
                                 const sp_view_config *config,
                                 sp_view_command_sink sink, void *user)
{
    sp_view_emit_context ctx;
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
    if (!sp_emit_background(&ctx) || !sp_emit_boss_assembly_sources(&ctx,game)) return ctx.status;
    /* 按图层升序、同层按槽号升序输出；排序由核心按紧凑的槽状态/图层字节完成，
     * 每个实体槽只读一次。 */
    sp_entity_window window = {
        config->camera_x - config->world_shake_x,
        config->camera_y - config->world_shake_y,
        config->camera_x - config->world_shake_x + config->world_width,
        config->camera_y - config->world_shake_y + config->world_height
    };
    if (sp_game_visit_entities_by_layer(game, &window, sp_emit_entity_in_order, &ctx) != SP_GAME_OK) {
        return SP_VIEW_GAME_ERROR;
    }
    if (ctx.status != SP_VIEW_OK || !sp_emit_player_dash_fx(&ctx, snapshot)) return ctx.status;
    if (ctx.status != SP_VIEW_OK || !sp_emit_low_hp_warning(&ctx, snapshot) ||
        !sp_emit_damage_splatter(&ctx, snapshot)) return ctx.status;
    /* Draw HUD last so large attack sprites cannot cover HP/XP bars. */
    if (ctx.status != SP_VIEW_OK || !sp_emit_hud(&ctx, snapshot)) return ctx.status;
    if (!sp_emit_performance(&ctx)) return ctx.status;
    if (!sp_emit_boss_overlays(&ctx, snapshot)) return ctx.status;
    if (snapshot->phase == SP_GAME_PHASE_UPGRADE) sp_emit_upgrade(&ctx, game, snapshot);
    if (snapshot->phase == SP_GAME_PHASE_PAUSED) sp_emit_session_menu(&ctx,snapshot,true);
    if (snapshot->phase == SP_GAME_PHASE_SETTLEMENT &&
        !(snapshot->player_hp == 0 && config->player_death_intro != 0u &&
          config->title_animation_tick < 32u))
        sp_emit_settlement(&ctx, snapshot);
    /* 刚离开封面：整张封面以递减不透明度盖在战斗画面上，溶解进入游戏。 */
    if (ctx.status == SP_VIEW_OK && config->title_exit_fade != 0u &&
        !sp_emit_title_patch(&ctx, config->assets.title_background_asset, 0, 0, 0, 0, 960u, 540u,
            sp_title_fade_alpha(config->title_exit_fade, SP_VIEW_TITLE_EXIT_FADE)))
        return ctx.status;
    if (ctx.status == SP_VIEW_OK) sp_emit_debug(&ctx);
    return ctx.status;
}

static SP_HOT_RENDER bool sp_list_sink(const sp_render_command *command, void *user)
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
