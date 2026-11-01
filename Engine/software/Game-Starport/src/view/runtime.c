#include "sp/runtime.h"
#include "sp/combat_framing.h"
#include "sp/boss_motion.h"
#include <string.h>

typedef struct sp_runtime_actors { sp_entity_view player,boss; unsigned found; } sp_runtime_actors;
static bool sp_runtime_capture_actor(const sp_entity_view *view,void *user)
{
    sp_runtime_actors *a=user;
    if(view->kind==SP_ENTITY_PLAYER){a->player=*view;a->found|=1u;}
    if(view->kind==SP_ENTITY_BOSS){a->boss=*view;a->found|=2u;}
    return a->found!=3u;
}

int sp_runtime_init(sp_runtime *r, void *storage, size_t bytes)
{
    memset(r, 0, sizeof(*r));
    sp_game_config_default(&r->config);
    r->config.world_width=SP_GAME_WORLD_WIDTH;
    r->config.world_height=SP_GAME_WORLD_HEIGHT;
    r->config.max_enemies=SP_RUNTIME_MAX_ENEMIES;
    /* PC 与板端正式运行都使用无限地图。 */
    r->config.infinite_map=1u;
    r->view=sp_view_defaults();
    r->view.infinite_map=1u;
    if (sp_game_init(storage, bytes, &r->config, &r->game)!=SP_GAME_OK) return -1;
    sp_camera_init(&r->camera, r->config.world_width, r->config.world_height,
                   SP_SCREEN_W, SP_WORLD_H,
                   (sp_fixed)(SP_GAME_WORLD_WIDTH/2*SP_GAME_FIXED_ONE),
                   (sp_fixed)(SP_GAME_WORLD_HEIGHT/2*SP_GAME_FIXED_ONE));
    if (r->config.infinite_map) sp_camera_enable_unbounded(&r->camera);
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
    if(r->input.pressed&SP_INPUT_HOME)memset(&r->hitstop,0,sizeof(r->hitstop));
    if (!sp_hitstop_consume_tick(&r->hitstop)) {
        if (sp_game_update(r->game, &r->input)!=SP_GAME_OK) return -1;
        r->feedback_events=sp_game_get_feedback(r->game);
        r->input.pressed=r->input.released=0;
        phase=sp_game_get_phase(r->game);
        {
            /* 核心平移局部坐标后摄像机同步平移。与阶段无关：升级弹窗可能与
             * 平移发生在同一步，漏掉会让画面整体跳 256px。 */
            int64_t ox=0, oy=0, dx, dy;
            (void)sp_game_get_world_origin(r->game, &ox, &oy);
            dx=r->map_origin_x-ox; dy=r->map_origin_y-oy;
            /* 单步平移最多 256px；重开一局时原点直接归零，差值可能很大，
             * 此时摄像机会在进入战斗时重新初始化，不能平移（避免 Q16.16 溢出）。 */
            if ((dx || dy) && dx>=-1024 && dx<=1024 && dy>=-1024 && dy<=1024)
                sp_camera_translate(&r->camera, (int32_t)dx, (int32_t)dy);
            r->map_origin_x=ox; r->map_origin_y=oy;
        }
        /* 进入封面/结算时时钟从头计，封面据此淡入；离开封面进入战斗时开始溶解。 */
        if (phase!=r->previous_phase) r->view.title_animation_tick=0;
        if (phase==SP_GAME_PHASE_TITLE) r->view.title_exit_fade=0;
        if (phase==SP_GAME_PHASE_TITLE || phase==SP_GAME_PHASE_SETTLEMENT) ++r->view.title_animation_tick;
        if (r->previous_phase==SP_GAME_PHASE_TITLE && phase==SP_GAME_PHASE_RUNNING)
            r->view.title_exit_fade=SP_VIEW_TITLE_EXIT_FADE;
        else if (r->view.title_exit_fade && phase!=SP_GAME_PHASE_TITLE) --r->view.title_exit_fade;
        if (sp_game_get_player_position(r->game, &px, &py)==SP_GAME_OK) {
            if ((r->previous_phase==SP_GAME_PHASE_TITLE || r->previous_phase==SP_GAME_PHASE_SETTLEMENT) &&
                phase==SP_GAME_PHASE_RUNNING)
            {
                sp_camera_init(&r->camera, r->config.world_width, r->config.world_height,
                               SP_SCREEN_W, SP_WORLD_H, px, py);
                if (r->config.infinite_map) sp_camera_enable_unbounded(&r->camera);
            }
            else if (phase==SP_GAME_PHASE_RUNNING) sp_camera_step(&r->camera, px, py);
        }
        r->previous_phase=phase;
    }
    /* 命中停顿和画面特效只由固定逻辑步推进，绘制次数不改变状态。 */
    if (sp_game_get_snapshot(r->game, &r->snapshot)!=SP_GAME_OK) return -1;
    r->snapshot_current=1;
    sp_hitstop_observe(&r->hitstop, &r->snapshot);
    if (r->snapshot.phase!=SP_GAME_PHASE_RUNNING) r->kill_kick_frames=0;
    else if (r->snapshot.enemy_kill_events>r->last_kill_events) r->kill_kick_frames=6;
    r->last_kill_events=r->snapshot.enemy_kill_events;
    sp_camera_offset(&r->camera, &r->view.camera_x, &r->view.camera_y);
    if(r->snapshot.boss_max_hp) {
        sp_runtime_actors actors={0};
        (void)sp_game_visit_entities(r->game,sp_runtime_capture_actor,&actors);
        if(actors.found==3u)sp_camera_frame_combat_art(&r->camera,&actors.player,&actors.boss,
            &r->view.camera_x,&r->view.camera_y,SP_BOSS_VISUAL_HALF_EXTENT);
    }
    r->view.map_origin_x=r->map_origin_x;
    r->view.map_origin_y=r->map_origin_y;
    r->view.world_shake_x=r->view.world_shake_y=0;
    /* Boss 震屏优先级：消弹强震（逐帧衰减）> 死亡连环爆炸 > 激光照射轻震 > 击杀小震。
     * 只平移画面，不增加绘制命令。 */
    if (r->kill_kick_frames && r->snapshot.phase==SP_GAME_PHASE_RUNNING) {
        static const int8_t dx[6]={2,-2,1,-1,1,0}, dy[6]={-1,1,-1,1,0,0};
        unsigned index=6-r->kill_kick_frames--;
        r->view.world_shake_x=dx[index]; r->view.world_shake_y=dy[index];
    }
    return 0;
}

int sp_runtime_render(sp_runtime *r, sp_render_list *commands)
{
    if (!r->snapshot_current) {
        if (sp_game_get_snapshot(r->game, &r->snapshot)!=SP_GAME_OK) return -1;
        r->snapshot_current=1;
    }
    return sp_game_view_build(r->game, &r->snapshot, &r->view, commands)==SP_VIEW_OK ? 0 : -2;
}
