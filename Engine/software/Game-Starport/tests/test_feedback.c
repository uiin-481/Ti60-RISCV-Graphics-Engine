#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <stdio.h>
#include <stdlib.h>
#define CHECK(x) do {if(!(x)){fprintf(stderr,"FEEDBACK_FAIL line=%d: %s\n",__LINE__,#x);exit(1);}}while(0)
static SP_ALIGNAS_16 unsigned char storage[512*1024];
static sp_runtime runtime;
static unsigned checks;
static void step(uint32_t pressed, unsigned expected) {
    sp_runtime_input(&runtime,(sp_input){0,pressed,0});
    CHECK(sp_runtime_step(&runtime)==0);
    CHECK(runtime.feedback_events==expected);
    ++checks;
}
static sp_game *start(void) {
    CHECK(sp_runtime_init(&runtime,storage,sizeof(storage))==0);
    step(0,0); step(SP_INPUT_CONFIRM,SP_FEEDBACK_CONFIRM);
    return runtime.game;
}
static void collision(sp_game *g, bool ghost, unsigned hp, unsigned expected) {
    sp_entity_slot *player=&g->entities[SP_PLAYER_SLOT];
    CHECK(sp_spawn_enemy_at(g,SP_ENTITY_CHASER,7,sp_fixed_to_int(player->view.x),sp_fixed_to_int(player->view.y)));
    g->demo_ghost_mode=ghost;g->player_hp=(uint16_t)hp;g->player_invincible=0;
    step(0,expected);
}
int main(void) {
    sp_game *g=start();
    step(SP_INPUT_FOCUS,SP_FEEDBACK_DASH);
    step(SP_INPUT_FOCUS,0);
    step(SP_INPUT_BURST,SP_FEEDBACK_BURST);
    step(SP_INPUT_BURST,0);
    step(SP_INPUT_PAUSE|SP_INPUT_BURST,SP_FEEDBACK_CONFIRM);
    step(SP_INPUT_FOCUS|SP_INPUT_CONFIRM,0);
    step(SP_INPUT_CANCEL,SP_FEEDBACK_CONFIRM);
    sp_prepare_upgrade_options(g);
    step(SP_INPUT_CONFIRM,SP_FEEDBACK_CONFIRM);
    step(SP_INPUT_CONFIRM,0);

    g=start();
    runtime.hitstop.frozen_ticks=2;
    step(SP_INPUT_FOCUS,0);step(0,0);step(0,SP_FEEDBACK_DASH);
    step(0,0);
    // 真实碰撞执行受伤分支；无敌与死亡结算分别检查。
    g=start();collision(g,false,100,SP_FEEDBACK_HURT);
    CHECK(g->player_hp<100);step(0,0);
    g=start();collision(g,true,100,0);CHECK(g->player_hp==100);
    g=start();collision(g,false,1,SP_FEEDBACK_HURT|SP_FEEDBACK_DEFEAT);
    CHECK(g->phase==SP_GAME_PHASE_SETTLEMENT);step(0,0);
    step(SP_INPUT_RESTART,SP_FEEDBACK_CONFIRM);step(0,0);

    // 胜利来自 Boss 死亡动画结束后的结算，不能提前或连续发送。
    g=start();CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);
    sp_entity_slot *boss=NULL;
    for(unsigned i=1;i<g->entity_limit;i++)
        if(g->entities[i].alive && g->entities[i].view.kind==SP_ENTITY_BOSS) boss=&g->entities[i];
    CHECK(boss);boss->view.flags|=SP_ENTITY_DYING;g->boss_death_ticks=2;
    g->boss_victory=1;g->demo_ghost_mode=1;
    step(0,0);step(0,SP_FEEDBACK_VICTORY);step(0,0);
    printf("GAME_FEEDBACK_PASS steps=%u real_collision=pass cooldown=pass hitstop=pass menus=pass settlement=pass\n",checks);
    return 0;
}
