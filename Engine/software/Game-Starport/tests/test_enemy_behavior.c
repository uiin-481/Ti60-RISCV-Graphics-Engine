#include <stdio.h>
#include <string.h>

/* This test intentionally shares the implementation translation unit so the
 * enemy state machine can be tested without adding debug hooks to the API. */
#include "../src/core/game.c"
#include "sp/aligned_storage.h"

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef union test_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} test_storage;

static int start_game(test_storage *storage, sp_game **out_game)
{
    sp_game_config config;
    sp_input input = {0};
    sp_game_config_default(&config);
    config.world_height = 448;
    CHECK(sp_game_init(storage->bytes, sizeof(storage->bytes),
                       &config, out_game) == SP_GAME_OK);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(*out_game, &input) == SP_GAME_OK);
    return 0;
}

static sp_entity_slot *make_enemy(sp_game *game, sp_entity_kind kind,
                                  int32_t x, int32_t y)
{
    sp_entity_slot *enemy = sp_allocate_entity(game, kind);
    if (enemy == NULL) return NULL;
    enemy->view.x = sp_fixed_from_int(x);
    enemy->view.y = sp_fixed_from_int(y);
    enemy->view.hp = enemy->view.max_hp = kind == SP_ENTITY_ARMORED ? 18 : 8;
    enemy->damage = 10;
    sp_set_entity_shape(game, enemy, kind == SP_ENTITY_ARMORED ? 24 : 16,
                       kind == SP_ENTITY_ARMORED ? 24 : 16, 3,
                       kind == SP_ENTITY_SPRINTER ? 3 :
                       kind == SP_ENTITY_ARMORED ? 4 : 2);
    return enemy;
}

static int test_sprinter_warns_then_dashes(void)
{
    test_storage storage;
    sp_game *game;
    sp_entity_slot *sprinter;
    sp_fixed warning_x;
    unsigned tick;
    CHECK(start_game(&storage, &game) == 0);
    game->entities[SP_PLAYER_SLOT].view.x = sp_fixed_from_int(320);
    game->entities[SP_PLAYER_SLOT].view.y = sp_fixed_from_int(224);
    sprinter = make_enemy(game, SP_ENTITY_SPRINTER, 160, 224);
    CHECK(sprinter != NULL);
    sprinter->view.hp = sprinter->view.max_hp = 4;
    sprinter->behavior_timer = 1;
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK(sprinter->behavior_state == SP_SPRINTER_WARNING);
    CHECK(sprinter->view.animation_frame == SP_ANIMATION_SPRINTER_WARNING);
    warning_x = sprinter->view.x;
    for (tick = 0; tick < SP_SPRINTER_WARNING_TICKS; ++tick) {
        sp_grid_rebuild_enemies(game);
        sp_update_enemies(game);
    }
    CHECK(sprinter->behavior_state == SP_SPRINTER_DASH);
    CHECK(sprinter->view.animation_frame == SP_ANIMATION_SPRINTER_DASH);
    CHECK(sprinter->view.x >= warning_x + sp_fixed_from_int(SP_SPRINTER_DASH_SPEED));
    /* Once the dash starts, player movement must not steer it. */
    game->entities[SP_PLAYER_SLOT].view.y = sp_fixed_from_int(400);
    for (tick = 0; tick < SP_SPRINTER_DASH_TICKS - 1u; ++tick) {
        sp_grid_rebuild_enemies(game);
        sp_update_enemies(game);
        CHECK(sprinter->view.vy == 0);
    }
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK(sprinter->behavior_state == SP_SPRINTER_RECOVER);
    CHECK(sprinter->view.animation_frame == SP_ANIMATION_SPRINTER_RECOVER);
    CHECK(sprinter->view.vx == 0 && sprinter->view.vy == 0);
    for (tick = 0; tick < SP_SPRINTER_RECOVER_TICKS; ++tick) {
        sp_grid_rebuild_enemies(game);
        sp_update_enemies(game);
    }
    CHECK(sprinter->behavior_state == SP_SPRINTER_CHASE);
    return 0;
}

static int test_armored_shield_reduces_damage(void)
{
    test_storage storage;
    sp_game *game;
    sp_entity_slot *armored;
    CHECK(start_game(&storage, &game) == 0);
    armored = make_enemy(game, SP_ENTITY_ARMORED, 80, 80);
    CHECK(armored != NULL);
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK((armored->view.flags & SP_ENTITY_SHIELDED) != 0);
    sp_damage_enemy(game, armored, 8);
    CHECK(armored->view.hp == 16);
    CHECK((armored->view.flags & SP_ENTITY_HIT_FLASH) != 0);
    game->tick = SP_ARMORED_SHIELD_ACTIVE_TICKS;
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK((armored->view.flags & SP_ENTITY_SHIELDED) == 0);
    sp_damage_enemy(game, armored, 8);
    CHECK(armored->view.hp == 8);
    game->tick = SP_ARMORED_SHIELD_PERIOD;
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK((armored->view.flags & SP_ENTITY_SHIELDED) != 0);
    /* Even one-point weapons deal one point through the shield. */
    sp_damage_enemy(game, armored, 1);
    CHECK(armored->view.hp == 7);
    return 0;
}

static int test_pause_freezes_enemy_behavior(void)
{
    test_storage storage;
    sp_game *game;
    sp_entity_slot *sprinter;
    sp_input input = {0};
    sp_entity_view before;
    uint16_t timer;
    unsigned tick;
    CHECK(start_game(&storage, &game) == 0);
    sprinter = make_enemy(game, SP_ENTITY_SPRINTER, 160, 224);
    CHECK(sprinter != NULL);
    sprinter->behavior_state = SP_SPRINTER_WARNING;
    sprinter->behavior_timer = SP_SPRINTER_WARNING_TICKS;
    sprinter->view.animation_frame = SP_ANIMATION_SPRINTER_WARNING;
    before = sprinter->view;
    timer = sprinter->behavior_timer;
    input.pressed = SP_INPUT_PAUSE;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    input.pressed = 0;
    for (tick = 0; tick < 60; ++tick) {
        CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    }
    CHECK(sprinter->behavior_timer == timer);
    CHECK(sprinter->view.x == before.x && sprinter->view.y == before.y);
    input.pressed = SP_INPUT_CANCEL;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    input.pressed = 0;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sprinter->behavior_timer == timer - 1u);
    return 0;
}

static int test_enemies_do_not_overlap(void)
{
    test_storage storage;
    sp_game *game;
    sp_entity_slot *a;
    sp_entity_slot *b;
    CHECK(start_game(&storage, &game) == 0);
    game->entities[SP_PLAYER_SLOT].view.x = sp_fixed_from_int(320);
    game->entities[SP_PLAYER_SLOT].view.y = sp_fixed_from_int(224);
    a = make_enemy(game, SP_ENTITY_CHASER, 120, 200);
    b = make_enemy(game, SP_ENTITY_CHASER, 142, 200);
    CHECK(a != NULL && b != NULL);
    sp_grid_rebuild_enemies(game);
    for (unsigned tick = 0; tick < 120; ++tick) {
        int64_t dx, dy;
        sp_update_enemies(game);
        dx = (int64_t)a->view.x - b->view.x;
        dy = (int64_t)a->view.y - b->view.y;
        CHECK(dx * dx + dy * dy >= INT64_C(484) * 65536 * 65536);
    }
    return 0;
}

static int test_player_hit_knockback_and_death_state(void)
{
    test_storage storage;
    sp_game *game;
    sp_entity_slot *enemy;
    sp_fixed before_x;
    CHECK(start_game(&storage, &game) == 0);
    game->entities[SP_PLAYER_SLOT].view.x = sp_fixed_from_int(320);
    game->entities[SP_PLAYER_SLOT].view.y = sp_fixed_from_int(224);
    enemy = make_enemy(game, SP_ENTITY_CHASER, 312, 224);
    CHECK(enemy != NULL);
    enemy->damage = 7;
    before_x = game->entities[SP_PLAYER_SLOT].view.x;
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK(game->player_hp == 93);
    CHECK(game->entities[SP_PLAYER_SLOT].view.x > before_x);
    CHECK((game->entities[SP_PLAYER_SLOT].view.flags & SP_ENTITY_HIT_FLASH) != 0);
    CHECK(game->entities[SP_PLAYER_SLOT].view.animation_frame == SP_PLAYER_HURT_RIGHT);
    CHECK(game->player_invincible == 30);
    game->player_hp = 1;
    game->entities[SP_PLAYER_SLOT].view.hp = 1;
    game->player_invincible = 0;
    enemy->cooldown = 0;
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    CHECK(game->player_hp == 0);
    CHECK((game->entities[SP_PLAYER_SLOT].view.flags & SP_ENTITY_DYING) != 0);
    CHECK(game->entities[SP_PLAYER_SLOT].view.alpha == 96);
    return 0;
}

static int test_score_popups_and_hit_events(void)
{
    test_storage storage;
    sp_game *game;
    sp_entity_slot *normal, *armored;
    uint32_t i;
    unsigned saw_10 = 0, saw_30 = 0;
    CHECK(start_game(&storage, &game) == 0);
    normal = make_enemy(game, SP_ENTITY_CHASER, 120, 150);
    CHECK(normal != NULL);
    sp_damage_enemy(game, normal, normal->view.hp);
    armored = make_enemy(game, SP_ENTITY_ARMORED, 190, 150);
    CHECK(armored != NULL);
    sp_damage_enemy(game, armored, armored->view.hp);
    CHECK(game->enemy_hit_events == 2u);
    CHECK(game->score == 40u);
    for (i = 1; i < SP_GAME_MAX_ENTITIES; ++i) {
        const sp_entity_slot *slot = &game->entities[i];
        if (slot->alive && !slot->pending_destroy &&
            slot->view.kind == SP_ENTITY_EXPLOSION) {
            if (slot->view.sprite_id == SP_SPRITE_KILL_10) {
                CHECK(slot->lifetime == 36u);
                saw_10++;
            }
            if (slot->view.sprite_id == SP_SPRITE_KILL_30) {
                CHECK(slot->lifetime == 36u);
                saw_30++;
            }
        }
    }
    CHECK(saw_10 == 1u && saw_30 == 1u);
    sp_update_effects(game);
    for (i = 1; i < SP_GAME_MAX_ENTITIES; ++i) {
        const sp_entity_slot *slot = &game->entities[i];
        if (slot->alive && !slot->pending_destroy &&
            (slot->view.sprite_id == SP_SPRITE_KILL_10 ||
             slot->view.sprite_id == SP_SPRITE_KILL_30)) {
            CHECK(slot->view.animation_frame == 1u);
        }
    }
    return 0;
}

int main(void)
{
    CHECK(test_sprinter_warns_then_dashes() == 0);
    CHECK(test_armored_shield_reduces_damage() == 0);
    CHECK(test_pause_freezes_enemy_behavior() == 0);
    CHECK(test_enemies_do_not_overlap() == 0);
    CHECK(test_player_hit_knockback_and_death_state() == 0);
    CHECK(test_score_popups_and_hit_events() == 0);
    puts("enemy behavior tests: OK");
    return 0;
}
