#ifndef SP_ARMORED_RAY_H
#define SP_ARMORED_RAY_H

/* One common eight-way ray/arena intersection contract for simulation and
 * presentation. Integer distance units match the existing RGB565 tile atlas.
 * In scrolling maps the walkable floor is inset 100px/96px from the art edge;
 * the beam must stop at this collision wall, not at the outside of the PNG. */
#include <stdint.h>

#define SP_ARMORED_RAY_MAX_LENGTH 440
#define SP_ARMORED_RAY_DIRECTIONS 8

static const int16_t sp_armored_ray_unit[8][2] = {
    {0,-1024}, {724,-724}, {1024,0}, {724,724},
    {0,1024}, {-724,724}, {-1024,0}, {-724,-724}
};

static inline int32_t sp_armored_arena_min_x(int32_t width)
{
    return width > 640 ? 100 : 0;
}
static inline int32_t sp_armored_arena_min_y(int32_t height)
{
    return height > 480 ? 96 : 0;
}

static inline int32_t sp_armored_ray_limit(int32_t x, int32_t y,
                                           int32_t map_width, int32_t map_height,
                                           uint32_t direction)
{
    int32_t limit = SP_ARMORED_RAY_MAX_LENGTH;
    int32_t vx, vy, available, axis_limit;
    int32_t min_x = sp_armored_arena_min_x(map_width);
    int32_t min_y = sp_armored_arena_min_y(map_height);
    int32_t max_x = map_width - 1 - min_x;
    int32_t max_y = map_height - 1 - min_y;
    if (direction >= SP_ARMORED_RAY_DIRECTIONS || map_width <= 0 || map_height <= 0 ||
        x < min_x || y < min_y || x > max_x || y > max_y) return 0;
    vx = sp_armored_ray_unit[direction][0];
    vy = sp_armored_ray_unit[direction][1];
    if (vx != 0) {
        available = vx > 0 ? max_x - x : x - min_x;
        axis_limit = (int32_t)((int64_t)available * 1024 / (vx > 0 ? vx : -vx));
        if (axis_limit < limit) limit = axis_limit;
    }
    if (vy != 0) {
        available = vy > 0 ? max_y - y : y - min_y;
        axis_limit = (int32_t)((int64_t)available * 1024 / (vy > 0 ? vy : -vy));
        if (axis_limit < limit) limit = axis_limit;
    }
    return limit;
}

#endif
