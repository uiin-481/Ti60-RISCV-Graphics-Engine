/* Recovery after damage, interruption, phase freezes and death. */
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <stdio.h>
#define CHECK(x) do {if(!(x)){fprintf(stderr,"HEALTH %d: %s\n",__LINE__,#x);return 1;}}while(0)
static SP_ALIGNAS_16 unsigned char storage[512*1024];
static int advance(sp_game *g, unsigned ticks)
{
    sp_input none={0};
    for(unsigned i=0;i<ticks;++i) CHECK(sp_game_update(g,&none)==SP_GAME_OK);
    return 0;
}

int main(void)
{
    sp_game_config cfg;sp_game*g;sp_input in={0};sp_entity_slot attacker={0};
    sp_game_snapshot snapshot;
    sp_game_config_default(&cfg);CHECK(!sp_game_init(storage,sizeof(storage),&cfg,&g));
    in.pressed=SP_INPUT_CONFIRM;CHECK(!sp_game_update(g,&in));in.pressed=0;
    g->boss_mode=1; /* Empty combat field, without ordinary spawning. */
    sp_hurt_player(g,&attacker,20,0);CHECK(g->player_hp==80);
    CHECK(!advance(g,180));CHECK(g->player_hp==80);
    CHECK(!advance(g,11));CHECK(g->player_hp==80);
    CHECK(!advance(g,1));CHECK(g->player_hp==81);
    CHECK(!advance(g,48));CHECK(g->player_hp==85); /* 5 HP in one healing second. */
    CHECK(!sp_game_get_snapshot(g,&snapshot));
    CHECK(snapshot.player_hp==85 && g->entities[0].view.hp==85);

    /* Real damage restarts the delay and discards partial healing progress. */
    CHECK(!advance(g,7));
    sp_hurt_player(g,&attacker,10,0);CHECK(g->player_hp==75);
    CHECK(!advance(g,179));CHECK(g->player_hp==75);
    sp_hurt_player(g,&attacker,5,0);CHECK(g->player_hp==70);
    CHECK(!advance(g,180));CHECK(g->player_hp==70);
    CHECK(!advance(g,11));CHECK(g->player_hp==70);

    /* A long pause/upgrade screen does not advance recovery by wall time. */
    in.pressed=SP_INPUT_PAUSE;CHECK(!sp_game_update(g,&in));in.pressed=0;
    uint64_t t=g->tick;
    CHECK(!advance(g,600));CHECK(g->tick==t && g->player_hp==70);
    in.pressed=SP_INPUT_CANCEL;CHECK(!sp_game_update(g,&in));in.pressed=0;
    g->phase=SP_GAME_PHASE_UPGRADE;
    CHECK(!advance(g,600));CHECK(g->tick==t && g->player_hp==70);
    g->phase=SP_GAME_PHASE_RUNNING;
    CHECK(!advance(g,1));CHECK(g->player_hp==71);

    /* Ignored damage during invincibility must not restart recovery. */
    g->player_invincible=10;
    sp_hurt_player(g,&attacker,5,0);CHECK(g->player_hp==71);
    CHECK(!advance(g,12));CHECK(g->player_hp==72);

    CHECK(sp_apply_upgrade_effect(g,SP_UPGRADE_MAX_HP));
    CHECK(g->player_hp==120 && g->player_max_hp==120);
    g->player_invincible=0;sp_hurt_player(g,&attacker,1,0);
    CHECK(!advance(g,240));
    CHECK(g->player_hp==120 && g->entities[0].view.hp==120);

    /* Recovery never revives a player after lethal damage. */
    sp_hurt_player(g,&attacker,UINT16_MAX,0);
    CHECK(!advance(g,600));CHECK(g->player_hp==0 && g->phase==SP_GAME_PHASE_SETTLEMENT);
    in.pressed=SP_INPUT_HOME;CHECK(!sp_game_update(g,&in));
    in.pressed=SP_INPUT_CONFIRM;CHECK(!sp_game_update(g,&in));
    CHECK(g->player_hp==100 && g->player_regen_wait==0 && g->player_regen_ticks==0);
    puts("Breathing recovery: delay, interruption, phase freeze, cap and death PASS");
    return 0;
}
