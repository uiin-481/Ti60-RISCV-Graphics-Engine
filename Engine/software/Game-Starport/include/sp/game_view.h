#ifndef SP_GAME_VIEW_H
#define SP_GAME_VIEW_H

/* The view is the only layer allowed to translate game snapshots into render
 * commands. It is intentionally not part of sp_game's simulation ABI. */
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include "sp/game.h"
#include "sp/render.h"

typedef enum sp_view_status {
    SP_VIEW_OK = 0,
    SP_VIEW_INVALID_ARGUMENT,
    SP_VIEW_CAPACITY,
    SP_VIEW_MISSING_ASSET,
    SP_VIEW_GAME_ERROR,
    SP_VIEW_RENDER_ERROR
} sp_view_status;

typedef struct sp_view_sprite_frame {
    uint32_t asset_id;
    uint16_t x, y, width, height;
    uint8_t alpha;
    bool use_color_key;
    uint16_t color_key;
} sp_view_sprite_frame;

typedef struct sp_view_asset_map {
    uint32_t background_asset;
    uint32_t floor_tile_asset;      /* 无限地图：512px 循环地板 */
    uint32_t scenery_asset;         /* 无限地图：6 x 80px 色键建筑图集 */
    uint32_t title_background_asset; /* approved title screen art, PC only */
    uint32_t title_ambient_fx_asset; /* 24px x 8 frames x 4 FX rows */
    uint32_t player_asset;
    uint32_t player_dash_fx_asset; /* six 64x64 frames by four orientations */
    uint32_t boss_asset; /* 96x96, 6 front + 6 rear animation bands RGB565 */
    uint32_t boss_cinematic_asset; /* 8x3 native entrance and turn atlas */
    uint32_t boss_bullet_asset; /* 24x24 x 2 frames x 3 color variants */
    uint32_t boss_laser_fx_asset; /* 32x32 x 8 frames x 9 rows, includes axis-correct horizontal art */
    uint32_t chaser_asset;
    uint32_t sprinter_asset;
    uint32_t sprinter_warning_fx_asset;
    uint32_t armored_asset;
    uint32_t armored_laser_asset;
    uint32_t armored_warning_asset; /* 8 directions x 6 frames, separate red lock */
    uint32_t armored_shield_fx_asset;
    uint32_t stealth_walk_asset;
    uint32_t stealth_states_asset;
    uint32_t stealth_cloak_in_asset;
    uint32_t stealth_cloak_out_asset;
    uint32_t bolt_asset;
    uint32_t bolt_pierce_asset;
    uint32_t bolt_blast_asset;
    uint32_t blast_explosion_asset;
    uint32_t plasma_field_asset;
    uint32_t drone_asset;
    uint32_t shockwave_asset;
    uint32_t xp_orb_asset;
    uint32_t explosion_asset;
    uint32_t shield_asset;
    uint32_t shockwave_64_asset;
    uint32_t shockwave_80_asset;
    uint32_t shockwave_96_asset;
    uint32_t shockwave_112_asset;
    uint32_t burst_wave_asset; /* 8 frames, 320 x 320 */
    uint32_t bolt_impact_asset;
    uint32_t drone_impact_asset;
    uint32_t ui_components_asset;     /* hand-pixelled nine-patch atlas 192x96 */
    uint32_t upgrade_icon_asset;      /* 4x2 atlas, native 48x48 cells */
    uint32_t hud_font_asset;
    /* 0 表示不用。非 0 时为平台预先渲染好的静态 HUD 层纹理（见
     * sp_game_view_build_hud_static），每帧只复制一次再叠加动态部分。 */
    uint32_t hud_static_asset;
    uint16_t color_key;
} sp_view_asset_map;

/* 平台提供实际呈现和耗时统计；只影响画面，不参与游戏规则。 */
typedef struct sp_view_debug_stats {
    bool enabled;
    uint32_t fps_x10;
    uint32_t logic_us, view_us, draw_us, logic_steps;
    uint32_t submit_us, present_us, buffer_us;
    uint32_t enemies, commands, presented_frames, repeat_frames;
    uint32_t sprites;
    uint32_t underflow_frames, read_errors;
} sp_view_debug_stats;

typedef struct sp_view_config {
    uint16_t framebuffer_width, framebuffer_height;
    uint16_t world_width, world_height;
    uint16_t hud_height;
    uint8_t background_margin; /* 0 unless the platform provides padded art */
    int8_t world_shake_x, world_shake_y; /* small hit kick, HUD never moves */
    uint16_t reserved;
    int32_t camera_x, camera_y; /* top-left WORLD pixels of 640x448 view */
    uint32_t title_animation_tick; /* platform 60Hz title/death cosmetic clock */
    uint8_t player_death_intro; /* delay GAME OVER overlay to show all death poses */
    uint8_t infinite_map;       /* 1: 按世界原点平铺地板与建筑，代替固定背景 */
    uint32_t map_seed;          /* 建筑分布种子 */
    int64_t map_origin_x, map_origin_y; /* 局部 (0,0) 的绝对世界像素 */
    sp_view_asset_map assets;
    sp_view_debug_stats debug;
} sp_view_config;

/* Build order is part of the visual contract:
 * background -> shadows -> pickups -> enemies -> projectiles -> player ->
 * effects -> HUD -> phase overlays. Entity views are copied/sorted by
 * (layer, handle.index, handle.generation); no raw GameState pointer escapes.
 * A failed build invalidates the command list and the caller must discard the
 * target frame. This declaration has no implementation in the scaffold. */
sp_view_status sp_game_view_build(const sp_game *game,
                                  const sp_game_snapshot *snapshot,
                                  const sp_view_config *config,
                                  sp_render_list *out_commands);

/* The callback form is useful for a test renderer and lets a view implementation
 * avoid an allocation. The callback must append in deterministic order. */
typedef bool (*sp_view_command_sink)(const sp_render_command *command, void *user);
/* 静态 HUD 层：底色、面板、图标、固定标签、进度条边框与刻度，与游戏状态无关。
 * 命令从 (0,0) 起覆盖 framebuffer_width x SP_VIEW_HUD_STATIC_HEIGHT，第一条是不透明
 * 底色。平台把它渲染进一块纹理并设置 assets.hud_static_asset 后，HUD 与逐条绘制
 * 逐像素一致，每帧少约 260 条命令。只依赖 config 的尺寸与 UI/字库资源。 */
#define SP_VIEW_HUD_STATIC_HEIGHT 64u
sp_view_status sp_game_view_build_hud_static(const sp_view_config *config,
                                             sp_render_list *out_commands);
sp_view_status sp_game_view_emit(const sp_game *game,
                                 const sp_game_snapshot *snapshot,
                                 const sp_view_config *config,
                                 sp_view_command_sink sink, void *user);

#endif
