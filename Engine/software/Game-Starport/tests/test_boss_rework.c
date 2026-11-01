/* 古蜀板端回归：屏外回收、出生保护、弹池、爆破伤害与死亡结算。 */
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <stdio.h>
#define CHECK(x) do { if(!(x)){fprintf(stderr,"HUISHI FAIL %d: %s\n",__LINE__,#x);return 1;} } while(0)
static SP_ALIGNAS_16 unsigned char storage[512*1024];
int main(void)
{
    sp_game_config cfg;sp_game *g;sp_input in={0};sp_entity_slot *boss,*inside,*outside,*born;
    sp_game_config_default(&cfg);cfg.infinite_map=1;
    CHECK(sp_game_init(storage,sizeof(storage),&cfg,&g)==SP_GAME_OK);
    in.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(g,&in)==SP_GAME_OK);in.pressed=0;
    CHECK(sp_game_debug_set_ghost(g,true)==SP_GAME_OK);
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);
    boss=sp_find_boss(g);CHECK(boss);boss->boss_entry_ticks=0;boss->spawn_tick=(uint32_t)g->tick;
    g->fire_cooldown=UINT16_MAX;
    for(unsigned i=1;i<g->entity_limit;++i)
        if(sp_slot_kind(g,i)==SP_ENTITY_DRONE || sp_slot_kind(g,i)==SP_ENTITY_BOLT)sp_mark_destroy(g,&g->entities[i]);
    sp_flush_destroyed(g);
    inside=sp_boss_fire_pattern(g,boss,0,0,0,0,0);CHECK(inside);
    inside->view.x=g->entities[0].view.x+sp_fixed_from_int(200);
    inside->view.y=g->entities[0].view.y+sp_fixed_from_int(100);
    inside->lifetime=1;
    outside=sp_boss_fire_pattern(g,boss,0,0,0,0,0);CHECK(outside);
    outside->view.x=g->entities[0].view.x+sp_fixed_from_int(SP_BOSS_BULLET_KEEP_X+1);
    outside->view.y=g->entities[0].view.y;
    sp_update_boss(g);CHECK(!inside->pending_destroy);CHECK(outside->pending_destroy);
    sp_flush_destroyed(g);
    outside=sp_boss_fire_pattern(g,boss,0,0,0,0,0);CHECK(outside);
    outside->view.x=g->entities[0].view.x;
    outside->view.y=g->entities[0].view.y-sp_fixed_from_int(SP_BOSS_BULLET_KEEP_Y+1);
    sp_update_boss(g);CHECK(outside->pending_destroy);CHECK(!inside->pending_destroy);
    born=sp_boss_fire_pattern(g,boss,0,0,0,0,0);CHECK(born);
    born->view.x=g->entities[0].view.x;born->view.y=g->entities[0].view.y;
    for(unsigned i=0;i<12;++i){sp_update_boss(g);CHECK(!born->pending_destroy);CHECK(born->view.flags&SP_ENTITY_BULLET_ARMING);}
    sp_update_boss(g);CHECK(born->pending_destroy);
    while(sp_boss_fire_pattern(g,boss,0,0,0,0,0)){}
    CHECK(g->boss_bullets_alive==SP_BOSS_BULLET_CAPACITY);
    CHECK(!sp_boss_fire_pattern(g,boss,0,0,0,0,0));
    sp_boss_begin_defeat(g,boss);CHECK(g->boss_victory);CHECK(boss->lifetime==48);
    for(unsigned i=0;i<47;++i){CHECK(sp_game_update(g,&in)==SP_GAME_OK);CHECK(g->phase==SP_GAME_PHASE_RUNNING);}
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);CHECK(g->phase==SP_GAME_PHASE_SETTLEMENT);
    puts("HUISHI BOARD RULES: cull visible-safe, 12-tick arming, 640 pool, 48-tick death PASS");
    return 0;
}
