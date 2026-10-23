/* Directly exercise private progression transitions: no test-only gameplay
 * API is exposed in the public headers just to seed an XP pickup. */
#include "../src/core/game.c"
#include "sp/aligned_storage.h"
#include <stdio.h>
#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)
typedef union { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } test_storage;
static test_storage storage_a, storage_b;
static int start_game(test_storage *store, sp_game **game)
{
    sp_game_config cfg;
    sp_input input = {0};
    sp_game_config_default(&cfg);
    if (sp_game_init(store->bytes, sizeof(store->bytes), &cfg, game) != SP_GAME_OK) return 0;
    input.pressed = SP_INPUT_CONFIRM;
    return sp_game_update(*game, &input) == SP_GAME_OK;
}
static int give_xp(sp_game *game, uint16_t amount)
{
    sp_entity_slot *orb = sp_allocate_entity(game, SP_ENTITY_XP_ORB);
    if (!orb) return 0;
    orb->view.x = game->entities[SP_PLAYER_SLOT].view.x;
    orb->view.y = game->entities[SP_PLAYER_SLOT].view.y;
    orb->damage = amount;
    sp_collect_pickups(game);
    sp_flush_destroyed(game);
    return 1;
}
static int cap_type(sp_game *game, uint16_t id)
{
    uint8_t applied;
    unsigned iterations = 0;
    while (sp_upgrade_available(game, id)) {
        sp_game_status status = sp_game_debug_upgrade(game, (sp_upgrade_id)id, 20u, &applied);
        if (status != SP_GAME_OK && status != SP_GAME_CAPACITY) return 0;
        if (applied == 0 || ++iterations > 4u) return 0;
    }
    return 1;
}
int main(void)
{
    sp_game *game, *demo;
    sp_game_snapshot snapshot;
    sp_upgrade_option options[SP_GAME_UPGRADE_CHOICES];
    sp_input input = {0};
    uint8_t applied = 0;
    size_t count = 0;
    uint16_t id;
    CHECK(start_game(&storage_a, &game));
    CHECK(start_game(&storage_b, &demo));
    CHECK(game->phase == SP_GAME_PHASE_RUNNING);

    /* Demo mode: existing XP is preserved, pickups never add XP or level up. */
    demo->experience = 2;
    CHECK(sp_game_debug_demo(demo, true) == SP_GAME_OK);
    CHECK(give_xp(demo, 3));
    CHECK(demo->experience == 2 && demo->player_level == 1u);
    CHECK(demo->phase == SP_GAME_PHASE_RUNNING);
    CHECK(sp_game_get_snapshot(demo, &snapshot) == SP_GAME_OK);
    CHECK(snapshot.demo_active == 1u && snapshot.experience == 2u);
    /* Debug upgrades during demo must not force XP to the full bar. */
    for (id = SP_UPGRADE_BOLT_DAMAGE; id <= SP_UPGRADE_SHOCKWAVE; ++id)
        CHECK(cap_type(demo, id));
    CHECK(demo->experience == 2u);
    CHECK(sp_game_debug_demo(demo, false) == SP_GAME_OK);
    CHECK(demo->experience == demo->experience_to_next);
    CHECK(give_xp(demo, 2));
    CHECK(demo->player_level == 1u && demo->phase == SP_GAME_PHASE_RUNNING);

    /* Normal mode: saturated upgrades must be absent, even from special
     * level-2 priorities. Exactly one upgrade may remain; no blank cards. */
    for (id = SP_UPGRADE_BOLT_DAMAGE; id <= SP_UPGRADE_SHOCKWAVE; ++id) {
        if (id == SP_UPGRADE_MAX_HP) continue;
        CHECK(cap_type(game, id));
    }
    CHECK(sp_game_debug_upgrade(game, SP_UPGRADE_MAX_HP, 9u, &applied) == SP_GAME_OK);
    CHECK(applied == 9u);
    CHECK(sp_upgrade_available(game, SP_UPGRADE_MAX_HP));
    CHECK(!sp_all_upgrades_maxed(game));
    CHECK(give_xp(game, 4u));
    CHECK(game->phase == SP_GAME_PHASE_UPGRADE);
    CHECK(sp_game_get_upgrade_options(game, options, SP_GAME_UPGRADE_CHOICES, &count) == SP_GAME_OK);
    CHECK(count == 1u && options[0].id == SP_UPGRADE_MAX_HP);
    input.pressed = SP_INPUT_MOVE_LEFT;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(game->selected_upgrade == 0u);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(game->phase == SP_GAME_PHASE_RUNNING);
    CHECK(sp_all_upgrades_maxed(game));
    CHECK(game->experience == game->experience_to_next);
    CHECK(sp_game_debug_upgrade(game, SP_UPGRADE_MAX_HP, 1u, &applied) == SP_GAME_CAPACITY && applied == 0u);
    CHECK(give_xp(game, 1000u));
    CHECK(game->experience == game->experience_to_next && game->phase == SP_GAME_PHASE_RUNNING);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(snapshot.experience == snapshot.experience_to_next);
    /* Nothing left: preparing an upgrade must not open an empty picker. */
    sp_prepare_upgrade_options(game);
    CHECK(game->phase == SP_GAME_PHASE_RUNNING && game->upgrade_count == 0u);
    puts("V4 progression: demo XP frozen, capped choices, maxed XP full: OK");
    return 0;
}
