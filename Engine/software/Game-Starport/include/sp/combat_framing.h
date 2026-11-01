#ifndef SP_COMBAT_FRAMING_H
#define SP_COMBAT_FRAMING_H

/* Presentation-only framing for reserved HUDs and larger Boss artwork. Keep the player's
 * normal follow camera intact; adjust only the offsets used for this render.
 * Art extents (32px player, 96px legacy / 192px R4 Boss) never change collisions. */
#include "sp/camera.h"

static inline int32_t sp_combat_fit_axis_art(int32_t preferred,
                                         int32_t player_center,
                                         int32_t boss_center,
                                         uint16_t viewport_extent,
                                         uint16_t boss_half_extent)
{
    const int64_t player_half = 16;
    const int64_t boss_half = boss_half_extent;
    const int64_t margin = 4; /* includes the existing +/-2px world shake */
    int64_t first = (int64_t)player_center - player_half;
    int64_t last = (int64_t)player_center + player_half;
    int64_t low, high, result = preferred;
    if ((int64_t)boss_center - boss_half < first)
        first = (int64_t)boss_center - boss_half;
    if ((int64_t)boss_center + boss_half > last)
        last = (int64_t)boss_center + boss_half;
    low = last + margin - viewport_extent;
    high = first - margin;
    if (low > high) {
        /* A very distant Boss cannot fit together with the player. Never
         * pull the player off-screen or clamp their movement to solve it. */
        low = (int64_t)player_center + player_half + margin - viewport_extent;
        high = (int64_t)player_center - player_half - margin;
    }
    if (low > high) return preferred; /* viewport smaller than player art */
    if (result < low) result = low;
    if (result > high) result = high;
    if (result < INT32_MIN) result = INT32_MIN;
    if (result > INT32_MAX) result = INT32_MAX;
    return (int32_t)result;
}

static inline int32_t sp_combat_fit_axis(int32_t preferred,
                                         int32_t player_center,
                                         int32_t boss_center,
                                         uint16_t viewport_extent)
{
    return sp_combat_fit_axis_art(preferred,player_center,boss_center,viewport_extent,48u);
}

static inline void sp_camera_frame_combat_art(const sp_camera *camera,
                                           const sp_entity_view *player,
                                           const sp_entity_view *boss,
                                           int32_t *out_x, int32_t *out_y,
                                           uint16_t boss_half_extent)
{
    int32_t x, y;
    if (!camera || !camera->initialized || !player || !boss || !out_x || !out_y ||
        player->kind != SP_ENTITY_PLAYER || boss->kind != SP_ENTITY_BOSS ||
        camera->view_width == 0u || camera->view_height == 0u || boss_half_extent == 0u)
        return;
    /* The entry animation is intentionally outside the combat lane. Do not
     * chase it off-screen before the Boss has arrived. Death art stays framed. */
    if ((boss->reserved >> 8) == 7u) return;
    x = sp_combat_fit_axis_art(*out_x, player->x / SP_GAME_FIXED_ONE,
                          boss->x / SP_GAME_FIXED_ONE, camera->view_width,boss_half_extent);
    y = sp_combat_fit_axis_art(*out_y, player->y / SP_GAME_FIXED_ONE,
                          boss->y / SP_GAME_FIXED_ONE, camera->view_height,boss_half_extent);
    if (!camera->unbounded) {
        int32_t max_x = camera->max_x_q16 / SP_GAME_FIXED_ONE;
        int32_t max_y = camera->max_y_q16 / SP_GAME_FIXED_ONE;
        if (x < 0) x = 0;
        if (y < 0) y = 0;
        if (x > max_x) x = max_x;
        if (y > max_y) y = max_y;
    }
    *out_x = x;
    *out_y = y;
}

/* Preserve the 96px legacy-Boss contract for existing reserved-strip ports. */
static inline void sp_camera_frame_combat(const sp_camera *camera,
                                           const sp_entity_view *player,
                                           const sp_entity_view *boss,
                                           int32_t *out_x, int32_t *out_y)
{
    sp_camera_frame_combat_art(camera,player,boss,out_x,out_y,48u);
}

#endif
