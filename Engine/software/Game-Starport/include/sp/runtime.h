#ifndef SP_RUNTIME_H
#define SP_RUNTIME_H
#include "sp/assets.h"
#include "sp/camera.h"
#include "sp/hitstop.h"
#define SP_RUNTIME_MAX_ENEMIES 256u

/* Identical fixed-tick presentation state on the PC and the board. */
typedef struct sp_runtime {
    sp_game *game;
    sp_game_config config;
    sp_game_snapshot snapshot;
    sp_view_config view;
    sp_camera camera;
    sp_hitstop_state hitstop;
    sp_input input;
    uint8_t feedback_events;
    sp_game_phase previous_phase;
    uint32_t last_kill_events;
    unsigned kill_kick_frames;
} sp_runtime;

int sp_runtime_init(sp_runtime *runtime, void *storage, size_t bytes);
void sp_runtime_input(sp_runtime *runtime, sp_input input);
int sp_runtime_step(sp_runtime *runtime);
int sp_runtime_render(sp_runtime *runtime, sp_render_list *commands);
#endif
