#include "sp/game.h"
#include "sp/aligned_storage.h"

#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

/* Each buffer is 512 KiB: use static storage rather than the limited
 * default Windows thread stack (typically 1 MiB). */
typedef union game_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} game_storage;

typedef struct first_entity {
    sp_entity_view player;
    unsigned count;
} first_entity;

typedef struct weapon_capture {
    sp_entity_view drone;
    unsigned drones;
    unsigned shockwaves;
} weapon_capture;

static bool capture_player(const sp_entity_view *view, void *user)
{
    first_entity *capture = (first_entity *)user;
    ++capture->count;
    if (view->kind == SP_ENTITY_PLAYER) capture->player = *view;
    return true;
}

static bool capture_weapons(const sp_entity_view *view, void *user)
{
    weapon_capture *capture = (weapon_capture *)user;
    if (view->kind == SP_ENTITY_DRONE) {
        capture->drone = *view;
        ++capture->drones;
    }
    if (view->kind == SP_ENTITY_SHOCKWAVE) ++capture->shockwaves;
    return true;
}

static int init_game(game_storage *storage, uint32_t seed, uint32_t run_ticks,
                     sp_game **out)
{
    sp_game_config config;
    sp_game_config_default(&config);
    config.gameplay_seed = seed;
    config.visual_seed = seed ^ UINT32_C(0x55aa55aa);
    config.run_ticks = run_ticks;
    CHECK(sp_game_storage_size() <= sizeof(storage->bytes));
    CHECK(sp_game_init(storage->bytes, sizeof(storage->bytes), &config, out) == SP_GAME_OK);
    return 0;
}

static int test_lifecycle_and_movement(void)
{
    static game_storage storage;
    sp_game *game;
    sp_input input = {0};
    sp_game_snapshot before, after;
    first_entity capture;
    CHECK(init_game(&storage, 7, 120, &game) == 0);
    CHECK(sp_game_get_phase(game) == SP_GAME_PHASE_TITLE);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_phase(game) == SP_GAME_PHASE_RUNNING);
    memset(&capture, 0, sizeof(capture));
    CHECK(sp_game_visit_entities(game, capture_player, &capture) == SP_GAME_OK);
    CHECK(capture.player.kind == SP_ENTITY_PLAYER);
    before.tick = 0;
    CHECK(sp_game_get_snapshot(game, &before) == SP_GAME_OK);
    input.pressed = 0;
    input.held = SP_INPUT_MOVE_RIGHT;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    memset(&capture, 0, sizeof(capture));
    CHECK(sp_game_visit_entities(game, capture_player, &capture) == SP_GAME_OK);
    CHECK(capture.player.x > (sp_fixed)(SP_GAME_LEGACY_WORLD_WIDTH / 2u * SP_GAME_FIXED_ONE));
    CHECK(sp_game_get_snapshot(game, &after) == SP_GAME_OK);
    CHECK(after.tick == before.tick + 1u);
    input.held = 0;
    input.pressed = SP_INPUT_PAUSE;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_phase(game) == SP_GAME_PHASE_PAUSED);
    CHECK(sp_game_get_snapshot(game, &before) == SP_GAME_OK);
    input.pressed = 0;
    input.held = SP_INPUT_MOVE_RIGHT;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &after) == SP_GAME_OK);
    CHECK(after.tick == before.tick);
    return 0;
}

static int test_deterministic_replay(void)
{
    static game_storage a_storage, b_storage;
    sp_game *a, *b;
    sp_input input = {0};
    sp_game_snapshot sa, sb;
    unsigned tick;
    CHECK(init_game(&a_storage, 42, 600, &a) == 0);
    CHECK(init_game(&b_storage, 42, 600, &b) == 0);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(a, &input) == SP_GAME_OK);
    CHECK(sp_game_update(b, &input) == SP_GAME_OK);
    for (tick = 0; tick < 240; ++tick) {
        input.pressed = 0;
        input.held = tick < 60 ? SP_INPUT_MOVE_RIGHT :
                     tick < 120 ? SP_INPUT_MOVE_DOWN :
                     tick < 180 ? SP_INPUT_MOVE_LEFT : SP_INPUT_MOVE_UP;
        CHECK(sp_game_update(a, &input) == SP_GAME_OK);
        CHECK(sp_game_update(b, &input) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(a, &sa) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(b, &sb) == SP_GAME_OK);
        CHECK(sa.state_hash == sb.state_hash);
        CHECK(sa.active_entities == sb.active_entities);
    }
    CHECK(sa.active_enemies > 0);
    /* Hard body collision and persistent steering side change this replay.
     * Exact geometry and dense movement have independent collision tests. */
    /* Replay state includes regeneration and the stronger, faster shockwave. */
    /* 2026-10-29：自然刷怪间隔缩短（18/12/8/5 步）、后期装甲型 1/4，回放哈希随之更新。 */
    if (sa.state_hash != UINT32_C(0x628f2433)) {
        fprintf(stderr, "deterministic replay hash: 0x%08" PRIx32 "\n",
                sa.state_hash);
    }
    CHECK(sa.state_hash == UINT32_C(0x628f2433));
    return 0;
}

static int test_drone_and_shockwave_lifecycle(void)
{
    static game_storage storage;
    sp_game *game;
    sp_input input = {0};
    weapon_capture before, after;
    unsigned tick;
    CHECK(init_game(&storage, 77, 600, &game) == 0);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    memset(&before, 0, sizeof(before));
    CHECK(sp_game_visit_entities(game, capture_weapons, &before) == SP_GAME_OK);
    CHECK(before.drones == 1);
    CHECK(before.shockwaves == 0);
    for (tick = 0; tick < 151; ++tick) {
        memset(&input, 0, sizeof(input));
        input.held = tick < 90 ? SP_INPUT_MOVE_RIGHT : SP_INPUT_MOVE_DOWN;
        CHECK(sp_game_update(game, &input) == SP_GAME_OK);
        if (sp_game_get_phase(game) == SP_GAME_PHASE_UPGRADE) {
            CHECK(sp_game_select_upgrade(game, 0) == SP_GAME_OK);
        }
    }
    /* The burst is now manual: even when ready it must never auto-cast. */
    memset(&after, 0, sizeof(after));
    CHECK(sp_game_visit_entities(game, capture_weapons, &after) == SP_GAME_OK);
    CHECK(after.shockwaves == 0);
    memset(&input, 0, sizeof(input));
    input.pressed = SP_INPUT_BURST;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    memset(&after, 0, sizeof(after));
    CHECK(sp_game_visit_entities(game, capture_weapons, &after) == SP_GAME_OK);
    CHECK(after.drones == 1);
    CHECK(after.shockwaves == 1);
    CHECK(after.drone.x != before.drone.x || after.drone.y != before.drone.y);
    return 0;
}

static int test_invalid_inputs_and_settlement(void)
{
    static game_storage storage;
    sp_game *game;
    sp_input input = {0};
    sp_game_snapshot snapshot;
    CHECK(init_game(&storage, 9, 3, &game) == 0);
    input.held = UINT32_C(1) << 31;
    CHECK(sp_game_update(game, &input) == SP_GAME_BAD_INPUT);
    input.held = 0;
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    input.pressed = 0;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    /* V7Z: timeout launches the endgame boss, not instant settlement. */
    CHECK(snapshot.phase == SP_GAME_PHASE_RUNNING);
    CHECK(snapshot.boss_mode == 1u && snapshot.boss_hp == SP_BOSS_HP_MAX);
    CHECK(snapshot.active_enemies == 0u);
    CHECK(sp_game_debug_boss_kill(game) == SP_GAME_OK);
    /* 死亡演出 180 步（连环爆炸、终爆、解体）结束后才结算。 */
    for (unsigned i = 0; i < 179u; ++i)
        CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(snapshot.phase == SP_GAME_PHASE_RUNNING && snapshot.boss_death_ticks == 1u);
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(snapshot.phase == SP_GAME_PHASE_SETTLEMENT);
    input.pressed = SP_INPUT_RESTART;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_phase(game) == SP_GAME_PHASE_TITLE);
    return 0;
}

static int test_long_deterministic_replay(void)
{
    static game_storage a_storage, b_storage;
    sp_game *a, *b;
    sp_input input = {0};
    sp_game_snapshot sa, sb;
    unsigned step;
    unsigned saw_enemies = 0;
    unsigned saw_drone_upgrade = 0;
    unsigned saw_wave_upgrade = 0;
    CHECK(init_game(&a_storage, 2026, 1800, &a) == 0);
    CHECK(init_game(&b_storage, 2026, 1800, &b) == 0);
    for (step = 0; step < 6000; ++step) {
        sp_game_phase phase = sp_game_get_phase(a);
        CHECK(phase == sp_game_get_phase(b));
        memset(&input, 0, sizeof(input));
        if (phase == SP_GAME_PHASE_TITLE) {
            input.pressed = SP_INPUT_CONFIRM;
        } else if (phase == SP_GAME_PHASE_SETTLEMENT) {
            input.pressed = SP_INPUT_RESTART;
        } else if (phase == SP_GAME_PHASE_UPGRADE) {
            sp_upgrade_option options[SP_GAME_UPGRADE_CHOICES];
            size_t count = 0;
            size_t choice = 0;
            size_t index;
            int found_priority = 0;
            CHECK(sp_game_get_upgrade_options(a, options,
                                              SP_GAME_UPGRADE_CHOICES,
                                              &count) == SP_GAME_OK);
            for (index = 0; index < count && saw_drone_upgrade == 0; ++index) {
                if (options[index].id == SP_UPGRADE_DRONE) {
                    choice = index;
                    found_priority = 1;
                }
            }
            for (index = 0; index < count && found_priority == 0 &&
                            saw_wave_upgrade == 0; ++index) {
                if (options[index].id == SP_UPGRADE_SHOCKWAVE) choice = index;
            }
            if (options[choice].id == SP_UPGRADE_DRONE) saw_drone_upgrade = 1;
            if (options[choice].id == SP_UPGRADE_SHOCKWAVE) saw_wave_upgrade = 1;
            CHECK(sp_game_select_upgrade(a, choice) == SP_GAME_OK);
            CHECK(sp_game_select_upgrade(b, choice) == SP_GAME_OK);
        } else if (phase == SP_GAME_PHASE_RUNNING) {
            switch ((step / 120u) & 3u) {
            case 0: input.held = SP_INPUT_MOVE_RIGHT; break;
            case 1: input.held = SP_INPUT_MOVE_DOWN; break;
            case 2: input.held = SP_INPUT_MOVE_LEFT; break;
            default: input.held = SP_INPUT_MOVE_UP; break;
            }
        }
        CHECK(sp_game_update(a, &input) == SP_GAME_OK);
        CHECK(sp_game_update(b, &input) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(a, &sa) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(b, &sb) == SP_GAME_OK);
        CHECK(sa.state_hash == sb.state_hash);
        CHECK(sa.active_entities == sb.active_entities);
        if (sa.active_enemies > 0) saw_enemies = 1;
    }
    CHECK(saw_enemies != 0);
    CHECK(saw_drone_upgrade != 0);
    CHECK(saw_wave_upgrade != 0);
    return 0;
}

int main(void)
{
    CHECK(test_lifecycle_and_movement() == 0);
    CHECK(test_deterministic_replay() == 0);
    CHECK(test_drone_and_shockwave_lifecycle() == 0);
    CHECK(test_invalid_inputs_and_settlement() == 0);
    CHECK(test_long_deterministic_replay() == 0);
    puts("game tests: OK");
    return 0;
}
