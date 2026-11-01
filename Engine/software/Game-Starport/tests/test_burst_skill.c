#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#include "../src/core/game.c"
#define CHECK(c) do { if (!(c)) { fprintf(stderr,"FAIL %s:%d: %s\n",__FILE__,__LINE__,#c); return 1; } } while (0)
typedef union test_storage { SP_ALIGNAS_16 uint8_t bytes[512u*1024u]; } test_storage;
static test_storage storage;
static int wave_count(sp_game *game)
{
    uint32_t i;
    int total = 0;
    for (i=1;i<SP_GAME_MAX_ENTITIES;++i) {
        sp_entity_slot *slot=&game->entities[i];
        if (slot->alive && !slot->pending_destroy && slot->view.kind==SP_ENTITY_SHOCKWAVE) {
            CHECK(slot->view.width==SP_BURST_DIAMETER);
            CHECK(slot->view.height==SP_BURST_DIAMETER);
            ++total;
        }
    }
    return total;
}
static sp_entity_slot *make_enemy(sp_game *game, int32_t distance)
{
    sp_entity_slot *slot=sp_allocate_entity(game, SP_ENTITY_CHASER);
    sp_entity_slot *player=&game->entities[SP_PLAYER_SLOT];
    if (slot==NULL) return NULL;
    slot->view.x=player->view.x+sp_fixed_from_int(distance);
    slot->view.y=player->view.y;
    slot->view.hp=100;
    slot->view.max_hp=100;
    slot->view.alpha=UINT8_MAX;
    sp_set_entity_shape(game, slot,16,16,3,2);
    return slot;
}
int main(void)
{
    sp_game_config cfg;
    sp_game *g=NULL;
    sp_game_snapshot snap;
    sp_input in={0};
    sp_entity_slot *near_enemy, *far_enemy;
    uint32_t i;
    sp_game_config_default(&cfg);
    cfg.world_height=448;
    cfg.run_ticks=1200;
    CHECK(sp_game_init(storage.bytes,sizeof(storage.bytes),&cfg,&g)==SP_GAME_OK);
    in.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.burst_cooldown==0 && snap.burst_cooldown_total==SP_BURST_COOLDOWN_TICKS);
    near_enemy=make_enemy(g,110);
    far_enemy=make_enemy(g,196);
    CHECK(near_enemy && far_enemy);
    memset(&in,0,sizeof(in));
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(wave_count(g)==0); /* never auto-fire */
    in.pressed=SP_INPUT_BURST;
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(wave_count(g)==1);
    CHECK(near_enemy->view.hp == 100 && far_enemy->view.hp == 100);
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.burst_cooldown==SP_BURST_COOLDOWN_TICKS);
    CHECK(sp_game_update(g,&in)==SP_GAME_OK); /* duplicate press during cooldown */
    CHECK(wave_count(g)==1);
    CHECK(near_enemy->view.hp == 90); /* the second band lands one tick later */
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.burst_cooldown==SP_BURST_COOLDOWN_TICKS-1u);
    in.pressed=0;
    g->shockwave_cooldown=2;
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(g->shockwave_cooldown==1u);
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(g->shockwave_cooldown==0u);
    CHECK(wave_count(g)==1); /* ready is NOT an automatic cast */
    in.pressed=SP_INPUT_BURST;
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(wave_count(g)==2);
    /* Pause prevents skill use even if cooldown is manually ready. */
    g->phase=SP_GAME_PHASE_PAUSED;
    g->paused_from=SP_GAME_PHASE_RUNNING;
    g->shockwave_cooldown=0;
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(wave_count(g)==2);
    /* Clear/reset should reset the skill state and counters. */
    sp_game_reset(g);
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.phase==SP_GAME_PHASE_TITLE && snap.enemy_kill_events==0);
    in.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    CHECK(snap.burst_cooldown==0);
    for(i=0;i<1u;++i) CHECK(wave_count(g)==0);
    /* All ten upgrades improve recharge, and the live cooldown follows it. */
    g->shockwave_cooldown = 360;
    for (i=0;i<10u;++i) {
        uint8_t applied=0;
        CHECK(sp_game_debug_upgrade(g,SP_UPGRADE_SHOCKWAVE,1,&applied)==SP_GAME_OK);
        CHECK(applied==1);
        CHECK(g->shockwave_interval==360u-(i+1u)*24u);
        CHECK(g->shockwave_cooldown==g->shockwave_interval);
    }
    CHECK(g->shockwave_interval==120 && g->shockwave_damage==20);
    {
        uint8_t applied=1;
        CHECK(sp_game_debug_upgrade(g,SP_UPGRADE_SHOCKWAVE,1,&applied)==SP_GAME_CAPACITY);
        CHECK(applied==0 && g->shockwave_interval==120);
    }
    /* Four bands hit once, including targets moving across a processed band. */
    {
        const int32_t distance[4] = {40,100,130,150};
        sp_entity_slot *targets[4], *wave, *newcomer;
        sp_game_reset(g);
        in.pressed=SP_INPUT_CONFIRM;
        CHECK(sp_game_update(g,&in)==SP_GAME_OK);
        for(i=0;i<4u;++i) { targets[i]=make_enemy(g,distance[i]); CHECK(targets[i]); }
        CHECK(sp_spawn_shockwave(g));
        wave=NULL;
        for(i=1;i<g->entity_limit;++i)
            if(g->entities[i].alive&&g->entities[i].view.kind==SP_ENTITY_SHOCKWAVE) wave=&g->entities[i];
        CHECK(wave);
        newcomer=NULL;
        for(i=0;i<SP_BURST_DAMAGE_TICKS;++i) {
            sp_update_shockwave(g,wave);
            for(unsigned j=0;j<4u;++j) CHECK(targets[j]->view.hp==(j<=i?90u:100u));
            if(i==0u) {
                targets[3]->view.x=wave->view.x;
                newcomer=make_enemy(g,10);CHECK(newcomer);
            }
            if(newcomer) CHECK(newcomer->view.hp==100u);
        }
        sp_update_shockwave(g,wave);
        for(i=0;i<4u;++i) CHECK(targets[i]->view.hp==90u);
    }
    puts("manual escape burst and cooldown: OK");
    return 0;
}
