/* V7V: Boss pursues/patrols in world coordinates; full-world player camera remains free. */
#include "sp/game.h"
#include "sp/camera.h"
#include "sp/aligned_storage.h"
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#define CHECK(expr) do { if (!(expr)) { fprintf(stderr, "V7V FAIL line %d: %s\n",__LINE__,#expr); return 1; } } while(0)
static SP_ALIGNAS_16 unsigned char mem[512u * 1024u];
typedef struct boss_data { int x,y; uint16_t hp,frame,reserved; uint32_t flags; unsigned found; } boss_data;
static bool visitor(const sp_entity_view *e, void *user) {
    boss_data *b=(boss_data *)user;
    if(e->kind==SP_ENTITY_BOSS) {
        b->x=(int)(e->x/SP_GAME_FIXED_ONE);
        b->y=(int)(e->y/SP_GAME_FIXED_ONE);
        b->hp=e->hp;b->frame=e->animation_frame;b->reserved=e->reserved;
        b->flags=e->flags;++b->found;
    }
    return true;
}
static int sample(sp_game *g,boss_data *b) {
    memset(b,0,sizeof(*b));
    CHECK(sp_game_visit_entities(g,visitor,b)==SP_GAME_OK);
    CHECK(b->found==1u);return 0;
}
int main(void) {
    sp_game *g;sp_game_config cfg;sp_game_snapshot snap;
    sp_camera camera;sp_fixed px,py;boss_data boss,previous;
    int cx,cy,bx0,by0;unsigned i;sp_input input={0};
    sp_game_config_default(&cfg);cfg.world_width=1024u;cfg.world_height=768u;
    CHECK(sp_game_init(mem,sizeof(mem),&cfg,&g)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(g,true)==SP_GAME_OK);
    CHECK(sp_game_get_player_position(g,&px,&py)==SP_GAME_OK);
    sp_camera_init(&camera,1024u,768u,640u,416u,px,py);
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);
    CHECK(sample(g,&boss)==0);
    CHECK(boss.x==512&&boss.y==112); /* 160px above player, wider lateral patrol still increases distance */
    sp_camera_offset(&camera,&cx,&cy);
    CHECK(cx==192&&cy==176);
    bx0=boss.x;by0=boss.y;
    /* World-camera tracking is continuous even with an active Boss. */
    for(i=0u;i<330u;++i) {
        input=(sp_input){0};input.held=SP_INPUT_MOVE_LEFT|SP_INPUT_MOVE_UP;
        CHECK(sp_game_update(g,&input)==SP_GAME_OK);
        CHECK(sp_game_get_player_position(g,&px,&py)==SP_GAME_OK);
        sp_camera_step(&camera,px,py);
        CHECK(sample(g,&boss)==0);
        CHECK(boss.x>=48&&boss.x<=976&&boss.y>=48&&boss.y<=720);
        /* 激光招式的瞄准阶段横向最快 5px/步（带缓动），其余移动 3px/步。 */
        CHECK(boss.x-bx0<=5&&bx0-boss.x<=5);
        CHECK(boss.y-by0<=3&&by0-boss.y<=3);
        bx0=boss.x;by0=boss.y;
    }
    CHECK(px/SP_GAME_FIXED_ONE<=150&&py/SP_GAME_FIXED_ONE<=150);
    sp_camera_offset(&camera,&cx,&cy);
    CHECK(cx==0&&cy==0);
    /* Must travel back across entire map, unlike V7U arena restriction. */
    for(i=0u;i<660u;++i) {
        input=(sp_input){0};input.held=SP_INPUT_MOVE_RIGHT|SP_INPUT_MOVE_DOWN;
        CHECK(sp_game_update(g,&input)==SP_GAME_OK);
        CHECK(sp_game_get_player_position(g,&px,&py)==SP_GAME_OK);
        sp_camera_step(&camera,px,py);
        CHECK(sample(g,&boss)==0);
        CHECK(boss.x>=48&&boss.x<=976&&boss.y>=48&&boss.y<=720);
        /* 激光招式的瞄准阶段横向最快 5px/步（带缓动），其余移动 3px/步。 */
        CHECK(boss.x-bx0<=5&&bx0-boss.x<=5);
        CHECK(boss.y-by0<=3&&by0-boss.y<=3);
        bx0=boss.x;by0=boss.y;
    }
    CHECK(px/SP_GAME_FIXED_ONE>=860&&py/SP_GAME_FIXED_ONE>=600);
    sp_camera_offset(&camera,&cx,&cy);
    CHECK(cx>=350&&cy>=300);
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK&&snap.boss_hp>0u);
    CHECK(sp_game_debug_boss_phase(g,3u)==SP_GAME_OK);
    CHECK(sample(g,&previous)==0);
    input=(sp_input){0};CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sample(g,&boss)==0);
    CHECK(boss.x-previous.x<=5&&previous.x-boss.x<=5);
    /* 死亡演出 180 步：前 132 步船体抖动、连环爆炸（动作行 4），
     * 终爆后 48 步播放 8 帧解体（动作行 5），然后结算。 */
    CHECK(sp_game_debug_boss_kill(g)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.boss_victory==1u&&snap.phase==SP_GAME_PHASE_RUNNING);
    for(i=0u;i<180u;++i) {
        if(i<179u) {
            CHECK(sample(g,&boss)==0);
            CHECK((boss.flags&SP_ENTITY_DYING)!=0u);
            CHECK(i==0u || (boss.reserved>>8)==(i<=132u ? 4u : 5u));
            CHECK(boss.frame<=7u);
        }
        CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    }
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.phase==SP_GAME_PHASE_SETTLEMENT);
    puts("V7V free 1024x768 movement, normal follow camera, smooth mobile Boss, 3 s death sequence: OK");
    return 0;
}
