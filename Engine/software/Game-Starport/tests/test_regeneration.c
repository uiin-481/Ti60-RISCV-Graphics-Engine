#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <stdio.h>
#include <stdlib.h>
#define CHECK(x) do { if (!(x)) { fprintf(stderr,"REGEN_FAIL %d: %s\n",__LINE__,#x); exit(1); } } while (0)
static SP_ALIGNAS_16 unsigned char storage[512*1024];
static sp_entity_slot attacker;
static void steps(sp_game *game, unsigned count)
{
    sp_input idle = {0};
    for (unsigned i=0;i<count;++i) CHECK(sp_game_update(game,&idle)==SP_GAME_OK);
}
static sp_game *start(void)
{
    sp_game_config config; sp_game *game;
    sp_game_config_default(&config);
    CHECK(sp_game_init(storage,sizeof(storage),&config,&game)==SP_GAME_OK);
    sp_input begin = {0,SP_INPUT_CONFIRM,0};
    CHECK(sp_game_update(game,&begin)==SP_GAME_OK);
    /* Isolate health from natural spawning while exercising real game ticks. */
    game->boss_mode=1;
    return game;
}
static void hurt(sp_game *game, uint16_t damage)
{
    game->player_invincible=0;
    sp_hurt_player(game,&attacker,damage,0);
    steps(game,1); /* complete the damage tick */
}
int main(void)
{
    sp_game *game=start();
    hurt(game,20);CHECK(game->player_hp==80);
    steps(game,300);CHECK(game->player_hp==80);
    steps(game,60);CHECK(game->player_hp==85);
    CHECK(game->entities[SP_PLAYER_SLOT].view.hp==85);
    sp_game_snapshot snapshot;
    CHECK(sp_game_get_snapshot(game,&snapshot)==SP_GAME_OK && snapshot.player_hp==85);

    steps(game,5);CHECK(game->player_regen_fraction>0);
    hurt(game,10);CHECK(game->player_hp==75 && game->player_regen_fraction==0);
    steps(game,300);CHECK(game->player_hp==75);
    steps(game,60);CHECK(game->player_hp==80);
    uint64_t last=game->player_last_hurt_tick;
    game->player_invincible=0;sp_hurt_player(game,&attacker,0,0);
    CHECK(game->player_last_hurt_tick==last);
    game->player_invincible=30;sp_hurt_player(game,&attacker,20,0);
    CHECK(game->player_hp==80 && game->player_last_hurt_tick==last);
    game->player_invincible=0;game->demo_ghost_mode=1;sp_hurt_player(game,&attacker,20,0);
    CHECK(game->player_hp==80 && game->player_last_hurt_tick==last);
    game->demo_ghost_mode=0;

    uint64_t tick=game->tick;uint16_t fraction=game->player_regen_fraction;
    sp_input pause={0,SP_INPUT_PAUSE,0},resume={0,SP_INPUT_CANCEL,0};
    CHECK(sp_game_update(game,&pause)==SP_GAME_OK);
    steps(game,600);CHECK(game->tick==tick && game->player_hp==80 && game->player_regen_fraction==fraction);
    CHECK(sp_game_update(game,&resume)==SP_GAME_OK);
    sp_prepare_upgrade_options(game);CHECK(game->phase==SP_GAME_PHASE_UPGRADE);
    steps(game,600);CHECK(game->tick==tick && game->player_hp==80 && game->player_regen_fraction==fraction);
    game->phase=SP_GAME_PHASE_RUNNING;
    hurt(game,UINT16_MAX);CHECK(game->player_hp==0 && game->phase==SP_GAME_PHASE_SETTLEMENT);
    steps(game,600);CHECK(game->player_hp==0);

    game=start();CHECK(sp_apply_upgrade_effect(game,SP_UPGRADE_MAX_HP));
    hurt(game,60);steps(game,300);CHECK(game->player_hp==60);
    steps(game,60);CHECK(game->player_hp==66); /* 5% of upgraded 120 HP */
    steps(game,600);CHECK(game->player_hp==120 && game->player_regen_fraction==0);
    game=start();game->player_max_hp=101;
    game->entities[0].view.max_hp=101;game->player_hp=101;game->entities[0].view.hp=101;
    hurt(game,100);steps(game,300);steps(game,600);CHECK(game->player_hp==51);
    steps(game,600);CHECK(game->player_hp==101 && game->player_regen_fraction==0);
    sp_game_reset(game);CHECK(game->player_last_hurt_tick==0 && game->player_regen_fraction==0);
    puts("REGEN_PASS delay=5s rate=5percent_per_second damage_reset fractional_hp cap menus death restart");
    return 0;
}
