/* 验证按住免伤、松开恢复、计时不冻结，以及 Boss 入口不重置已有战斗。 */
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <assert.h>
#include <stdio.h>
static SP_ALIGNAS_16 unsigned char storage[512*1024];
static sp_game *fresh(unsigned demo)
{
    sp_game_config config;sp_game *game;
    sp_game_config_default(&config);
    assert(sp_game_init(storage,sizeof(storage),&config,&game)==SP_GAME_OK);
    if(demo) assert(sp_game_update(game,&(sp_input){0,SP_INPUT_MOVE_RIGHT,0})==SP_GAME_OK);
    assert(sp_game_update(game,&(sp_input){0,SP_INPUT_CONFIRM,0})==SP_GAME_OK);
    return game;
}
int main(void)
{
    sp_entity_slot attacker={0};
    sp_game *game=fresh(0);
    uint32_t before=game->remaining_ticks;
    assert(sp_game_update(game,&(sp_input){SP_INPUT_INVULNERABLE,0,0})==SP_GAME_OK);
    sp_hurt_player(game,&attacker,20,0);
    assert(game->player_hp==100 && game->remaining_ticks==before-1);
    assert(!game->demo_ghost_mode && !(game->entities[0].view.flags&SP_ENTITY_INVINCIBLE));
    assert(sp_game_update(game,&(sp_input){0,0,SP_INPUT_INVULNERABLE})==SP_GAME_OK);
    sp_hurt_player(game,&attacker,20,0);assert(game->player_hp==80);
    game=fresh(1);assert(sp_game_update(game,&(sp_input){0})==SP_GAME_OK);
    sp_hurt_player(game,&attacker,20,0);assert(game->player_hp==100);
    game=fresh(0);
    assert(sp_game_update(game,&(sp_input){SP_INPUT_INVULNERABLE,SP_INPUT_BOSS,0})==SP_GAME_OK);
    sp_entity_slot *boss=sp_find_boss(game);assert(boss && game->boss_mode);
    sp_entity_handle handle=boss->view.handle;
    assert(sp_count_group(game,SP_ENTITY_BOSS)==1);
    uint16_t entry=boss->boss_entry_ticks;
    assert(sp_game_update(game,&(sp_input){SP_INPUT_INVULNERABLE,SP_INPUT_BOSS,0})==SP_GAME_OK);
    assert(sp_find_boss(game)->view.handle.index==handle.index && sp_find_boss(game)->view.handle.generation==handle.generation);
    assert(sp_count_group(game,SP_ENTITY_BOSS)==1 && sp_find_boss(game)->boss_entry_ticks<=entry);
    assert(sp_game_update(game,&(sp_input){0,SP_INPUT_HOME,SP_INPUT_INVULNERABLE})==SP_GAME_OK);
    assert(game->phase==SP_GAME_PHASE_TITLE && !game->shoulder_invulnerable);
    assert(sp_game_update(game,&(sp_input){0,SP_INPUT_BOSS,0})==SP_GAME_OK);
    assert(game->phase==SP_GAME_PHASE_TITLE);
    puts("SHOULDER_CONTROLS_PASS");
    return 0;
}
