/* V7W: farther but unclipped patrol, free camera, phase-change safety and art. */
#include "sp/game.h"
#include "sp/game_view.h"
#include "sp/camera.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>

#define CHECK(expr) do {if (!(expr)) {fprintf(stderr,"V7W %d: %s\n",__LINE__,#expr);return 1;}} while(0)
static SP_ALIGNAS_16 unsigned char storage[512u*1024u];

typedef struct phase_probe {
    unsigned stage_callout;
    unsigned phase_rings;
    unsigned core_frames;
} phase_probe;
static bool visit_render(const sp_render_command *cmd, void *context) {
    phase_probe *p=(phase_probe*)context;
    if (cmd->op==SP_RENDER_KEY && cmd->src_asset_id==50u && cmd->dst_y==177) ++p->stage_callout;
    if (cmd->op==SP_RENDER_FILL && cmd->width>=50u && cmd->width<=80u && cmd->height==2u)
        ++p->phase_rings;
    if (cmd->src_asset_id==35u && (cmd->op==SP_RENDER_KEY || cmd->op==SP_RENDER_ALPHA) &&
        cmd->width>0u && cmd->height>0u) ++p->core_frames;
    return true;
}
static bool find_boss(const sp_entity_view *view, void *context) {
    sp_entity_view *dst=(sp_entity_view *)context;
    if (view->kind==SP_ENTITY_BOSS) *dst=*view;
    return true;
}
int main(void) {
    sp_game *game;
    sp_game_config cfg;
    sp_game_snapshot snap;
    sp_view_config view;
    sp_camera camera;
    sp_entity_view boss;
    sp_input input={0};
    phase_probe probe;
    sp_fixed px,py;
    int32_t cx,cy;
    unsigned tick;
    sp_game_config_default(&cfg);
    cfg.world_width=1024u;cfg.world_height=768u;
    CHECK(sp_game_init(storage,sizeof(storage),&cfg,&game)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(game,true)==SP_GAME_OK);
    CHECK(sp_game_get_player_position(game,&px,&py)==SP_GAME_OK);
    sp_camera_init(&camera,1024u,768u,640u,416u,px,py);
    CHECK(sp_game_debug_boss_spawn(game)==SP_GAME_OK);
    memset(&boss,0,sizeof(boss));
    CHECK(sp_game_visit_entities(game,find_boss,&boss)==SP_GAME_OK);
    CHECK(boss.kind==SP_ENTITY_BOSS);
    CHECK(boss.x / SP_GAME_FIXED_ONE==512);
    CHECK(boss.y / SP_GAME_FIXED_ONE==112);
    sp_camera_offset(&camera,&cx,&cy);
    /* Entry deliberately begins above the visible combat lane. After 96
     * ticks the fully arrived 96px hull is no longer clipped. */
    input=(sp_input){0};
    for (tick=0u; tick<96u; ++tick) CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    memset(&boss,0,sizeof(boss));
    CHECK(sp_game_visit_entities(game,find_boss,&boss)==SP_GAME_OK);
    CHECK(boss.y / SP_GAME_FIXED_ONE - cy - 48 >= 0);
    /* At least two timed volley patterns have started. */
    input=(sp_input){0};
    for (tick=0u;tick<55u;++tick) CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.boss_bullet_count>0u);
    CHECK(sp_game_debug_boss_phase(game,2u)==SP_GAME_OK);
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.boss_phase==2u);
    CHECK(snap.boss_transition_ticks==71u);
    CHECK(snap.boss_bullet_count==0u); /* no overlap from phase 1 */
    CHECK(snap.boss_attack==0u && snap.boss_weakpoint==0u);
    memset(&boss,0,sizeof(boss));
    CHECK(sp_game_visit_entities(game,find_boss,&boss)==SP_GAME_OK);
    CHECK(boss.sprite_id==4u); /* phase core burst */
    CHECK((boss.reserved>>8)==3u); /* already-authored exposed core strip */
    memset(&view,0,sizeof(view));
    view.framebuffer_width=640u;view.framebuffer_height=480u;
    view.world_width=640u;view.world_height=416u;view.hud_height=64u;
    view.camera_x=cx;view.camera_y=cy;
    view.assets.boss_r4_body_asset=35;view.assets.boss_asset=35u;view.assets.boss_r4_mist_asset=36u;view.assets.boss_r4_arcs_asset=37u;view.assets.boss_r4_glow_asset=38u;view.assets.gushu_labels_asset=50u;
    view.assets.color_key=UINT16_C(0xf81f);
    memset(&probe,0,sizeof(probe));
    CHECK(sp_game_view_emit(game,&snap,&view,visit_render,&probe)==SP_VIEW_OK);
    CHECK(probe.core_frames>=1u && probe.core_frames<=2u && probe.stage_callout==1u);
    for (tick=0u;tick<71u;++tick) CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.boss_transition_ticks==0u);
    CHECK(sp_game_debug_boss_phase(game,3u)==SP_GAME_OK);
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.boss_phase==3u && snap.boss_transition_ticks==71u);
    /* The existing follow camera remains driven solely by the player. */
    for(tick=0u;tick<200u;++tick) {
        input=(sp_input){0};input.held=SP_INPUT_MOVE_LEFT|SP_INPUT_MOVE_UP;
        CHECK(sp_game_update(game,&input)==SP_GAME_OK);
        CHECK(sp_game_get_player_position(game,&px,&py)==SP_GAME_OK);
        sp_camera_step(&camera,px,py);
    }
    sp_camera_offset(&camera,&cx,&cy);
    CHECK(cx<192 && cy<176);
    puts("V7W farther Boss, denser danmaku phase safety/flash, free follow camera: PASS");
    return 0;
}
