#include "sp/runtime.h"
#include <string.h>

int sp_runtime_init(sp_runtime *r, void *storage, size_t bytes)
{
    memset(r, 0, sizeof(*r));
    sp_game_config_default(&r->config);
    r->config.world_width=SP_GAME_WORLD_WIDTH;
    r->config.world_height=SP_GAME_WORLD_HEIGHT;
    r->config.max_enemies=SP_RUNTIME_MAX_ENEMIES;
    r->view=sp_view_defaults();
    if (sp_game_init(storage, bytes, &r->config, &r->game)!=SP_GAME_OK) return -1;
    sp_camera_init(&r->camera, r->config.world_width, r->config.world_height,
                   SP_SCREEN_W, SP_WORLD_H,
                   (sp_fixed)(SP_GAME_WORLD_WIDTH/2*SP_GAME_FIXED_ONE),
                   (sp_fixed)(SP_GAME_WORLD_HEIGHT/2*SP_GAME_FIXED_ONE));
    return 0;
}

void sp_runtime_input(sp_runtime *r, sp_input input)
{
    r->input.held=input.held;
    r->input.pressed|=input.pressed;
    r->input.released|=input.released;
}

int sp_runtime_step(sp_runtime *r)
{
    sp_game_phase phase;
    sp_fixed px, py;
    r->feedback_events=0;
    if (!sp_hitstop_consume_tick(&r->hitstop)) {
        if (sp_game_update(r->game, &r->input)!=SP_GAME_OK) return -1;
        r->feedback_events=sp_game_get_feedback(r->game);
        r->input.pressed=r->input.released=0;
        phase=sp_game_get_phase(r->game);
        if (phase==SP_GAME_PHASE_TITLE || phase==SP_GAME_PHASE_SETTLEMENT) ++r->view.title_animation_tick;
        else r->view.title_animation_tick=0;
        if (sp_game_get_player_position(r->game, &px, &py)==SP_GAME_OK) {
            if ((r->previous_phase==SP_GAME_PHASE_TITLE || r->previous_phase==SP_GAME_PHASE_SETTLEMENT) &&
                phase==SP_GAME_PHASE_RUNNING)
                sp_camera_init(&r->camera, r->config.world_width, r->config.world_height,
                               SP_SCREEN_W, SP_WORLD_H, px, py);
            else if (phase==SP_GAME_PHASE_RUNNING) sp_camera_step(&r->camera, px, py);
        }
        r->previous_phase=phase;
    }
    /* 命中停顿和画面特效只由固定逻辑步推进，绘制次数不改变状态。 */
    if (sp_game_get_snapshot(r->game, &r->snapshot)!=SP_GAME_OK) return -1;
    sp_hitstop_observe(&r->hitstop, &r->snapshot);
    if (r->snapshot.phase!=SP_GAME_PHASE_RUNNING) r->kill_kick_frames=0;
    else if (r->snapshot.enemy_kill_events>r->last_kill_events) r->kill_kick_frames=6;
    r->last_kill_events=r->snapshot.enemy_kill_events;
    sp_camera_offset(&r->camera, &r->view.camera_x, &r->view.camera_y);
    r->view.world_shake_x=r->view.world_shake_y=0;
    if (r->kill_kick_frames && r->snapshot.phase==SP_GAME_PHASE_RUNNING) {
        static const int8_t dx[6]={2,-2,1,-1,1,0}, dy[6]={-1,1,-1,1,0,0};
        unsigned index=6-r->kill_kick_frames--;
        r->view.world_shake_x=dx[index]; r->view.world_shake_y=dy[index];
    }
    return 0;
}

int sp_runtime_render(sp_runtime *r, sp_render_list *commands)
{
    if (sp_game_get_snapshot(r->game, &r->snapshot)!=SP_GAME_OK) return -1;
    return sp_game_view_build(r->game, &r->snapshot, &r->view, commands)==SP_VIEW_OK ? 0 : -2;
}
