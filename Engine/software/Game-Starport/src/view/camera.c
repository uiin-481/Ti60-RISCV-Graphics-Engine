#include "sp/camera.h"

#include <string.h>

static int32_t sp_camera_clamp(int64_t value, int32_t maximum)
{
    if (value < 0) return 0;
    if (value > maximum) return maximum;
    return (int32_t)value;
}

void sp_camera_init(sp_camera *camera, uint16_t world_width,
                    uint16_t world_height, uint16_t view_width,
                    uint16_t view_height, sp_fixed player_x, sp_fixed player_y)
{
    if (camera == NULL) return;
    memset(camera, 0, sizeof(*camera));
    camera->view_width = view_width;
    camera->view_height = view_height;
    camera->deadzone_half_width = 48;
    camera->deadzone_half_height = 32;
    camera->max_x_q16 = (int32_t)(world_width > view_width ?
        (uint32_t)(world_width - view_width) * SP_GAME_FIXED_ONE : 0u);
    camera->max_y_q16 = (int32_t)(world_height > view_height ?
        (uint32_t)(world_height - view_height) * SP_GAME_FIXED_ONE : 0u);
    camera->x_q16 = sp_camera_clamp((int64_t)player_x -
        (int64_t)view_width * SP_GAME_FIXED_ONE / 2, camera->max_x_q16);
    camera->y_q16 = sp_camera_clamp((int64_t)player_y -
        (int64_t)view_height * SP_GAME_FIXED_ONE / 2, camera->max_y_q16);
    camera->initialized = true;
}

static int32_t sp_camera_follow_axis(int32_t current, int32_t position,
                                     uint16_t view_size, uint16_t deadzone,
                                     int32_t maximum, bool unbounded)
{
    int64_t relative = (int64_t)position - current -
                       (int64_t)view_size * SP_GAME_FIXED_ONE / 2;
    int64_t delta = 0;
    int64_t allowance = (int64_t)deadzone * SP_GAME_FIXED_ONE;
    int64_t target, step;
    if (relative > allowance) delta = relative - allowance;
    else if (relative < -allowance) delta = relative + allowance;
    /* 无限地图不夹边；局部坐标窗口保证摄像机值始终在 int32 Q16.16 范围内。 */
    target = unbounded ? (int64_t)current + delta :
                         sp_camera_clamp((int64_t)current + delta, maximum);
    step = (target - current) / 6; /* smooth deterministic catch-up */
    if (step == 0 && target != current) step = target > current ? 1 : -1;
    return unbounded ? (int32_t)((int64_t)current + step) :
                       sp_camera_clamp((int64_t)current + step, maximum);
}

void sp_camera_step(sp_camera *camera, sp_fixed player_x, sp_fixed player_y)
{
    if (camera == NULL || !camera->initialized) return;
    camera->x_q16 = sp_camera_follow_axis(camera->x_q16, player_x,
        camera->view_width, camera->deadzone_half_width, camera->max_x_q16,
        camera->unbounded);
    camera->y_q16 = sp_camera_follow_axis(camera->y_q16, player_y,
        camera->view_height, camera->deadzone_half_height, camera->max_y_q16,
        camera->unbounded);
}

void sp_camera_lock_arena(sp_camera *camera, int32_t left, int32_t top)
{
    if (camera == NULL || !camera->initialized) return;
    camera->x_q16 = sp_camera_clamp((int64_t)left * SP_GAME_FIXED_ONE, camera->max_x_q16);
    camera->y_q16 = sp_camera_clamp((int64_t)top * SP_GAME_FIXED_ONE, camera->max_y_q16);
}

void sp_camera_offset(const sp_camera *camera, int32_t *out_x, int32_t *out_y)
{
    if (camera == NULL || out_x == NULL || out_y == NULL) return;
    *out_x = camera->x_q16 / SP_GAME_FIXED_ONE;
    *out_y = camera->y_q16 / SP_GAME_FIXED_ONE;
}

void sp_camera_enable_unbounded(sp_camera *camera)
{
    if (camera == NULL) return;
    camera->unbounded = true;
}

void sp_camera_translate(sp_camera *camera, int32_t delta_pixels_x,
                         int32_t delta_pixels_y)
{
    if (camera == NULL || !camera->initialized) return;
    camera->x_q16 += delta_pixels_x * SP_GAME_FIXED_ONE;
    camera->y_q16 += delta_pixels_y * SP_GAME_FIXED_ONE;
}
