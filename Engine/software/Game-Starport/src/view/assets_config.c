#include "sp/assets.h"
#include <string.h>
sp_view_config sp_view_defaults(void)
{
    sp_view_config config;
    memset(&config, 0, sizeof(config));
    config.framebuffer_width = SP_SCREEN_W;
    config.framebuffer_height = SP_SCREEN_H;
    config.world_width = SP_SCREEN_W;
    config.world_height = SP_WORLD_H;
    config.hud_height = SP_HUD_H;
    config.assets.hud_font_asset = ASSET_FONT;
    config.background_margin = SP_BG_PAD;
    config.assets.background_asset = ASSET_BACKGROUND;
    config.assets.floor_tile_asset = ASSET_MAP_FLOOR;
    config.assets.scenery_asset = ASSET_MAP_PREFABS;
    config.assets.title_background_asset = ASSET_TITLE_BACKGROUND;
    config.assets.title_ambient_fx_asset = ASSET_TITLE_AMBIENT_FX;
    config.assets.player_asset = ASSET_PLAYER;
    config.assets.player_dash_fx_asset = ASSET_PLAYER_DASH_FX;
    config.assets.boss_asset = ASSET_BOSS;
    config.assets.boss_cinematic_asset = ASSET_BOSS_CINEMATICS;
    config.assets.boss_laser_fx_asset = ASSET_BOSS_LASER_FX;
    config.player_death_intro = 1u;
    config.assets.chaser_asset = ASSET_CHASER;
    config.assets.sprinter_asset = ASSET_SPRINTER;
    config.assets.sprinter_warning_fx_asset = ASSET_SPRINTER_WARNING_FX;
    config.assets.armored_asset = ASSET_ARMORED;
    config.assets.armored_laser_asset = ASSET_ARMORED_LASER;
    config.assets.armored_warning_asset = ASSET_ARMORED_WARNING;
    config.assets.armored_shield_fx_asset = ASSET_ARMORED_SHIELD_FX;
    config.assets.stealth_walk_asset = ASSET_STEALTH_WALK;
    config.assets.stealth_states_asset = ASSET_STEALTH_STATES;
    config.assets.stealth_cloak_in_asset = ASSET_STEALTH_CLOAK_IN;
    config.assets.stealth_cloak_out_asset = ASSET_STEALTH_CLOAK_OUT;
    config.assets.bolt_asset = ASSET_BOLT;
    config.assets.bolt_pierce_asset = ASSET_BOLT_PIERCE;
    config.assets.bolt_blast_asset = ASSET_BOLT_BLAST;
    config.assets.blast_explosion_asset = ASSET_BLAST_EXPLOSION;
    config.assets.plasma_field_asset = ASSET_PLASMA_FIELD;
    config.assets.drone_asset = ASSET_DRONE;
    config.assets.shockwave_asset = ASSET_SHOCKWAVE;
    config.assets.shockwave_64_asset = ASSET_WAVE_64;
    config.assets.shockwave_80_asset = ASSET_WAVE_80;
    config.assets.shockwave_96_asset = ASSET_WAVE_96;
    config.assets.shockwave_112_asset = ASSET_WAVE_112;
    config.assets.burst_wave_asset = ASSET_BURST_WAVE;
    config.assets.bolt_impact_asset = ASSET_BOLT_IMPACT;
    config.assets.drone_impact_asset = ASSET_DRONE_IMPACT;
    config.assets.xp_orb_asset = ASSET_XP;
    config.assets.explosion_asset = ASSET_EXPLOSION;
    config.assets.shield_asset = ASSET_SHIELD;
    config.assets.boss_bullet_asset = ASSET_BOSS_BULLETS;
    config.assets.ui_components_asset = ASSET_UI_COMPONENTS;
    config.assets.upgrade_icon_asset = ASSET_UPGRADE_ICONS;
    config.assets.color_key = SP_COLOR_KEY;
    return config;
}
