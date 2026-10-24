#ifndef SP_CAMERA_H
#define SP_CAMERA_H

#include <stdint.h>
#include <stdbool.h>
#include "sp/game.h"

/* Presentation only: no camera data participates in the simulation hash. */
typedef struct sp_camera {
    int32_t x_q16, y_q16;
    int32_t max_x_q16, max_y_q16;
    uint16_t view_width, view_height;
    uint16_t deadzone_half_width, deadzone_half_height;
    bool initialized;
    bool unbounded;
} sp_camera;

void sp_camera_init(sp_camera *camera, uint16_t world_width,
                    uint16_t world_height, uint16_t view_width,
                    uint16_t view_height, sp_fixed player_x, sp_fixed player_y);
void sp_camera_step(sp_camera *camera, sp_fixed player_x, sp_fixed player_y);
/* Endless map mode retains smooth follow but never clamps at a world edge. */
void sp_camera_enable_unbounded(sp_camera *camera);
void sp_camera_translate(sp_camera *camera, int32_t delta_pixels_x,
                         int32_t delta_pixels_y);
/* Lock the viewport to a deterministic boss arena while the boss is alive. */
void sp_camera_lock_arena(sp_camera *camera, int32_t left, int32_t top);
void sp_camera_offset(const sp_camera *camera, int32_t *out_x, int32_t *out_y);

#endif
