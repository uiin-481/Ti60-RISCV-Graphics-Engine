/* Deterministic eight-way laser state machine regression (direct core TU). */
#include <stdio.h>
#include <string.h>
#include "../src/core/game.c"
#include "sp/aligned_storage.h"
#define VERIFY(x) do { if (!(x)) { fprintf(stderr,"FAIL:%d %s\n",__LINE__,#x); return 1; } } while(0)
typedef union storage { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } storage;
static int scenario(bool evade)
{
    storage memory;
    sp_game *g;
    sp_entity_slot *enemy;
    sp_entity_slot *player;
    sp_game_config cfg;
    sp_input start = {0};
    unsigned t;
    uint16_t oldhp;
    sp_game_config_default(&cfg);
    cfg.world_width = 640;
    cfg.world_height = 480;
    VERIFY(sp_game_init(memory.bytes, sizeof(memory.bytes), &cfg, &g) == SP_GAME_OK);
    start.pressed = SP_INPUT_CONFIRM;
    VERIFY(sp_game_update(g, &start) == SP_GAME_OK);
    player = &g->entities[SP_PLAYER_SLOT];
    player->view.x = sp_fixed_from_int(350);
    player->view.y = sp_fixed_from_int(200);
    player->view.width = 18;
    enemy = sp_allocate_entity(g, SP_ENTITY_ARMORED);
    VERIFY(enemy != NULL);
    enemy->view.x = sp_fixed_from_int(160);
    enemy->view.y = sp_fixed_from_int(200);
    enemy->view.hp = enemy->view.max_hp = 18;
    sp_set_entity_shape(g, enemy, 24,24,3,4);
    enemy->cooldown = 0;
    g->player_invincible = 0;
    sp_update_enemies(g);
    VERIFY(enemy->behavior_state == SP_ARMORED_STATE_CHARGE);
    VERIFY(enemy->view.sprite_id == 2u); /* E */
    player->view.x = sp_fixed_from_int(160);
    player->view.y = sp_fixed_from_int(360);
    sp_update_enemies(g);
    VERIFY(enemy->view.sprite_id == 4u); /* S; tracking before lock */
    enemy->behavior_timer = 1;
    sp_update_enemies(g);
    VERIFY(enemy->behavior_state == SP_ARMORED_STATE_WARNING);
    enemy->behavior_timer = 1;
    sp_update_enemies(g);
    VERIFY(enemy->behavior_state == SP_ARMORED_STATE_LOCKED);
    VERIFY(enemy->view.sprite_id == 4u);
    if (evade) {
        player->view.x = sp_fixed_from_int(380);
        player->view.y = sp_fixed_from_int(200);
    }
    for (t=0;t<SP_ARMORED_LOCK_TICKS-1u;t++) {
        sp_update_enemies(g);
        VERIFY(enemy->view.sprite_id == 4u); /* locked even when player moves */
    }
    oldhp = g->player_hp;
    sp_update_enemies(g);
    VERIFY(enemy->behavior_state == SP_ARMORED_STATE_FIRE);
    VERIFY(enemy->view.sprite_id == 4u);
    if (evade) VERIFY(g->player_hp == oldhp);
    else VERIFY(g->player_hp < oldhp);
    /* A beam is active for its full duration; moved-in players can be hit. */
    if (evade) {
        g->player_invincible = 0;
        player->view.x = sp_fixed_from_int(160);
        player->view.y = sp_fixed_from_int(360);
        sp_update_enemies(g);
        VERIFY(g->player_hp < oldhp);
    }
    return 0;
}
int main(void)
{
    VERIFY(scenario(false)==0);
    VERIFY(scenario(true)==0);
    puts("armored directional lock, dodge, live beam test OK");
    return 0;
}
