#ifndef SP_BOSS_MOTION_H
#define SP_BOSS_MOTION_H
/* Cosmetic fixed-step springs. Relative offsets survive world rebasing;
 * neither hit geometry nor projectile origins ever use these offsets. */
#include "sp/game.h"

#define SP_BOSS_RING_LAG_PIXELS 16
#define SP_BOSS_MIST_LAG_PIXELS 28
#define SP_BOSS_VISUAL_HALF_EXTENT 124u

typedef struct sp_boss_motion {
    sp_fixed previous_x, previous_y;
    sp_fixed ring_x, ring_y, ring_vx, ring_vy;
    sp_fixed mist_x, mist_y, mist_vx, mist_vy;
} sp_boss_motion;

static inline void sp_boss_motion_reset(sp_boss_motion *motion, sp_fixed x, sp_fixed y)
{
    const sp_boss_motion zero = {0};
    *motion = zero;
    motion->previous_x = x;
    motion->previous_y = y;
}

static inline void sp_boss_motion_axis(int64_t core_step, sp_fixed *offset,
                                      sp_fixed *velocity, int stiffness,
                                      int damping, int limit_pixels)
{
    const int64_t limit = (int64_t)limit_pixels * SP_GAME_FIXED_ONE;
    const int64_t speed_limit = INT64_C(6) * SP_GAME_FIXED_ONE;
    int64_t position = (int64_t)*offset - core_step;
    int64_t speed = (int64_t)*velocity - position / stiffness - *velocity / damping;
    if (speed > speed_limit) speed = speed_limit;
    if (speed < -speed_limit) speed = -speed_limit;
    position += speed;
    if (position > limit) position = limit;
    if (position < -limit) position = -limit;
    if (position > -256 && position < 256 && speed > -256 && speed < 256)
        position = speed = 0;
    *offset = (sp_fixed)position;
    *velocity = (sp_fixed)speed;
}

static inline void sp_boss_motion_step(sp_boss_motion *motion, sp_fixed x, sp_fixed y)
{
    int64_t dx = (int64_t)x - motion->previous_x;
    int64_t dy = (int64_t)y - motion->previous_y;
    sp_boss_motion_axis(dx, &motion->ring_x, &motion->ring_vx, 16, 4, SP_BOSS_RING_LAG_PIXELS);
    sp_boss_motion_axis(dy, &motion->ring_y, &motion->ring_vy, 16, 4, SP_BOSS_RING_LAG_PIXELS);
    sp_boss_motion_axis(dx, &motion->mist_x, &motion->mist_vx, 32, 3, SP_BOSS_MIST_LAG_PIXELS);
    sp_boss_motion_axis(dy, &motion->mist_y, &motion->mist_vy, 32, 3, SP_BOSS_MIST_LAG_PIXELS);
    motion->previous_x = x;
    motion->previous_y = y;
}
#endif
