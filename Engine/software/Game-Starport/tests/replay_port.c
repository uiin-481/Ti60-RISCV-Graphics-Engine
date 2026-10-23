/* Compile against both the original core and current core to compare each
 * deterministic snapshot across sparse play, churn, dense crowds and Boss. */
#include "sp/game.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <stdlib.h>

static SP_ALIGNAS_16 uint8_t storage[512*1024];
#define CHECK(x) do { if (!(x)) { fprintf(stderr,"REPLAY FAIL %d\n",__LINE__); return 1; } } while (0)
int main(void)
{
    for (unsigned seed=0;seed<3;seed++) {
        sp_game_config cfg; sp_game *game; sp_game_snapshot snap;
        sp_game_config_default(&cfg); cfg.world_width=1024; cfg.world_height=768;
        cfg.gameplay_seed+=seed*317u;
        CHECK(sp_game_init(storage,sizeof(storage),&cfg,&game)==SP_GAME_OK);
        sp_input input={0,SP_INPUT_CONFIRM,0}; CHECK(sp_game_update(game,&input)==SP_GAME_OK);
        CHECK(sp_game_debug_set_ghost(game,true)==SP_GAME_OK);
        for (unsigned tick=0;tick<2400;tick++) {
            uint16_t count; uint8_t unlocked;
            if (tick==100) CHECK(sp_game_debug_spawn_enemies(game,SP_ENTITY_CHASER,200,&count)==SP_GAME_OK);
            if (tick==200) CHECK(sp_game_debug_spawn_enemies(game,SP_ENTITY_ARMORED,80,&count)==SP_GAME_OK);
            if (tick==400) CHECK(sp_game_debug_spawn_enemies(game,SP_ENTITY_STEALTH,100,&count)==SP_GAME_OK);
            if (tick==600) CHECK(sp_game_debug_weapon_boost(game,true)==SP_GAME_OK);
            if (tick==800) CHECK(sp_game_debug_evolve(game,SP_UPGRADE_PLASMA_FIELD,true,&unlocked)==SP_GAME_OK);
            if (tick==1100) CHECK(sp_game_debug_boss_spawn(game)==SP_GAME_OK);
            if (tick==1450) CHECK(sp_game_debug_boss_phase(game,2)==SP_GAME_OK);
            if (tick==1800) CHECK(sp_game_debug_boss_phase(game,3)==SP_GAME_OK);
            if (tick==2200 && sp_game_get_phase(game)==SP_GAME_PHASE_RUNNING)
                CHECK(sp_game_debug_boss_kill(game)==SP_GAME_OK);
            if (sp_game_get_phase(game)==SP_GAME_PHASE_UPGRADE) CHECK(sp_game_select_upgrade(game,tick%3)==SP_GAME_OK);
            input=(sp_input){1u<<((tick/100)%4),0,0};
            if (tick%170==0) input.pressed|=SP_INPUT_FOCUS;
            if (tick%601==0) input.pressed|=SP_INPUT_BURST;
            CHECK(sp_game_update(game,&input)==SP_GAME_OK);
            CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
            printf("%u %u %08x %u %u %u %u %u\n",seed,tick,snap.state_hash,(unsigned)snap.phase,
                snap.active_entities,snap.active_enemies,snap.active_projectiles,snap.boss_hp);
        }
    }
    return 0;
}
