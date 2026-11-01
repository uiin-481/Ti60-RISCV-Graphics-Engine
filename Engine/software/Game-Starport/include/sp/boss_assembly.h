#ifndef SP_BOSS_ASSEMBLY_H
#define SP_BOSS_ASSEMBLY_H
/* Read-only presentation geometry. No allocation, RNG, floating point, or
 * per-mote simulation entity. Endpoints use the real source/core positions. */
#include "sp/game.h"

#define SP_BOSS_ESSENCE_DISSOLVE_TICKS 36u
#define SP_BOSS_ESSENCE_LAST_ARRIVAL 132u
#define SP_BOSS_RING_ASSEMBLY_BEGIN 108u
#define SP_BOSS_RING_ASSEMBLY_END 156u
#define SP_BOSS_ESSENCE_TRAIL_LIMIT 32u

typedef struct sp_boss_essence_pose {
    sp_fixed x, y;
    uint8_t alpha;
    uint8_t arrived;
} sp_boss_essence_pose;

static inline uint32_t sp_boss_assembly_ease(uint32_t elapsed, uint32_t duration)
{
    int64_t u;
    if (elapsed >= duration) return SP_GAME_FIXED_ONE;
    u = (int64_t)elapsed * SP_GAME_FIXED_ONE / duration;
    return (uint32_t)((u * u / SP_GAME_FIXED_ONE) *
                      (3 * SP_GAME_FIXED_ONE - 2 * u) / SP_GAME_FIXED_ONE);
}

static inline uint8_t sp_boss_assembly_fade_in(uint32_t elapsed, uint32_t begin, uint32_t end)
{
    if (elapsed <= begin) return 0u;
    return (uint8_t)(sp_boss_assembly_ease(elapsed - begin, end - begin) * 255u / SP_GAME_FIXED_ONE);
}

static inline sp_fixed sp_boss_assembly_axis(sp_fixed source, sp_fixed core,
                                           int64_t bend, uint32_t progress)
{
    const int64_t maximum = INT64_C(80) * SP_GAME_FIXED_ONE;
    int64_t envelope = (int64_t)progress * (SP_GAME_FIXED_ONE - progress) * 4 / SP_GAME_FIXED_ONE;
    int64_t result;
    if (bend > maximum) bend = maximum;
    if (bend < -maximum) bend = -maximum;
    result = source + ((int64_t)core - source) * progress / SP_GAME_FIXED_ONE +
             bend * envelope / SP_GAME_FIXED_ONE;
    if (result > INT32_MAX) result = INT32_MAX;
    if (result < INT32_MIN) result = INT32_MIN;
    return (sp_fixed)result;
}

static inline sp_boss_essence_pose sp_boss_essence_sample(sp_fixed source_x, sp_fixed source_y,
    sp_fixed core_x, sp_fixed core_y, uint32_t elapsed, uint16_t ordinal)
{
    sp_boss_essence_pose pose;
    uint32_t begin = 12u + ((uint32_t)ordinal * 7u % 24u);
    uint32_t duration = 72u + ((uint32_t)ordinal % 3u) * 12u;
    uint32_t travel = elapsed > begin ? elapsed - begin : 0u;
    uint32_t progress = sp_boss_assembly_ease(travel, duration);
    int64_t dx = (int64_t)core_x - source_x, dy = (int64_t)core_y - source_y;
    pose.x = sp_boss_assembly_axis(source_x, core_x, -dy / 4, progress);
    pose.y = sp_boss_assembly_axis(source_y, core_y, dx / 4, progress);
    pose.arrived = (uint8_t)(travel >= duration);
    pose.alpha = pose.arrived ? 0u : sp_boss_assembly_fade_in(elapsed, 4u, 18u);
    if (travel > duration - 10u)
        pose.alpha = (uint8_t)((uint32_t)pose.alpha * (duration - (travel < duration ? travel : duration)) / 10u);
    return pose;
}

static inline int32_t sp_boss_ring_assembly_gap(uint32_t elapsed)
{
    if (elapsed <= SP_BOSS_RING_ASSEMBLY_BEGIN) return 24;
    return (int32_t)((SP_GAME_FIXED_ONE - sp_boss_assembly_ease(
        elapsed - SP_BOSS_RING_ASSEMBLY_BEGIN,
        SP_BOSS_RING_ASSEMBLY_END - SP_BOSS_RING_ASSEMBLY_BEGIN)) * 24u / SP_GAME_FIXED_ONE);
}
#endif
