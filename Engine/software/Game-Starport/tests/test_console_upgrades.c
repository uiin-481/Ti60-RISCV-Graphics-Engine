#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef union storage_t { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } storage_t;
static storage_t memory_a, memory_b;

static int make_game(storage_t *memory, sp_game **out)
{
    sp_game_config config;
    sp_game_config_default(&config);
    config.run_ticks = 4000;
    CHECK(sp_game_init(memory->bytes, sizeof(memory->bytes), &config, out) == SP_GAME_OK);
    return 0;
}

static int run_command_twice(sp_game *a, sp_game *b, const char *command)
{
    char response_a[200], response_b[200];
    sp_game_snapshot sa, sb;
    CHECK(sp_demo_console_execute(a, command, response_a, sizeof(response_a)));
    CHECK(sp_demo_console_execute(b, command, response_b, sizeof(response_b)));
    CHECK(strcmp(response_a, response_b) == 0);
    CHECK(sp_game_get_snapshot(a, &sa) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b, &sb) == SP_GAME_OK);
    CHECK(sa.state_hash == sb.state_hash);
    return 0;
}

int main(void)
{
    sp_game *a, *b;
    sp_game_debug_upgrade_stats before, after;
    sp_game_snapshot sa, sb;
    char out[200];
    sp_input input = {0};
    uint8_t applied = 9u;
    unsigned i;
    CHECK(make_game(&memory_a, &a) == 0);
    CHECK(make_game(&memory_b, &b) == 0);
    CHECK(!sp_demo_console_execute(a, "upgrade damage 3", out, sizeof(out)));
    CHECK(sp_game_debug_upgrade(a, SP_UPGRADE_BOLT_DAMAGE, 1u, &applied) == SP_GAME_WRONG_PHASE);
    CHECK(applied == 0);

    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(a, &input) == SP_GAME_OK);
    CHECK(sp_game_update(b, &input) == SP_GAME_OK);
    CHECK(sp_game_debug_get_upgrade_stats(a, &before) == SP_GAME_OK);

    CHECK(run_command_twice(a, b, "upgrade damage 3") == 0);
    CHECK(run_command_twice(a, b, "upgrade rate 2") == 0);
    CHECK(run_command_twice(a, b, "upgrade count 2") == 0);
    CHECK(run_command_twice(a, b, "upgrade hp 4") == 0);
    CHECK(run_command_twice(a, b, "upgrade speed 1") == 0);
    CHECK(run_command_twice(a, b, "upgrade pickup 2") == 0);
    CHECK(run_command_twice(a, b, "upgrade drone 2") == 0);
    CHECK(run_command_twice(a, b, "upgrade wave 3") == 0);
    CHECK(sp_game_debug_get_upgrade_stats(a, &after) == SP_GAME_OK);
    CHECK(after.bolt_damage == before.bolt_damage + 6u);
    CHECK(after.fire_interval == before.fire_interval - 8u);
    CHECK(after.projectile_count == 3u);
    CHECK(after.player_max_hp == before.player_max_hp + 80u);
    CHECK(after.player_hp == after.player_max_hp);
    CHECK(after.player_speed == before.player_speed + 1u);
    CHECK(after.pickup_radius == before.pickup_radius + 48u);
    CHECK(after.drone_damage == before.drone_damage + 2u);
    CHECK(after.shockwave_damage == before.shockwave_damage + 3u);
    CHECK(after.shockwave_interval == before.shockwave_interval - 3u*SP_BURST_COOLDOWN_UPGRADE_TICKS);
    CHECK(after.levels[SP_UPGRADE_BOLT_DAMAGE - 1u] == before.levels[SP_UPGRADE_BOLT_DAMAGE - 1u] + 3u);
    CHECK(sp_demo_console_execute(a, "upgrades", out, sizeof(out)));
    CHECK(strstr(out, "Dmg:") != NULL && strstr(out, "Drone:") != NULL);

    CHECK(!sp_demo_console_execute(a, "upgrade count 3", out, sizeof(out)));
    CHECK(strstr(out, "CAP") != NULL);
    CHECK(!sp_demo_console_execute(a, "upgrade rate 0", out, sizeof(out)));
    CHECK(!sp_demo_console_execute(a, "upgrade rate -1", out, sizeof(out)));
    CHECK(!sp_demo_console_execute(a, "upgrade hp 21", out, sizeof(out)));
    CHECK(!sp_demo_console_execute(a, "upgrade hp 2 extra", out, sizeof(out)));
    CHECK(!sp_demo_console_execute(a, "upgrade unknown 1", out, sizeof(out)));
    CHECK(!sp_demo_console_execute(a, "upgrade all 99999999", out, sizeof(out)));
    CHECK(sp_game_get_snapshot(a, &sa) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b, &sb) == SP_GAME_OK);
    CHECK(sa.state_hash == sb.state_hash);

    CHECK(run_command_twice(a, b, "upgrade all 1") == 0);
    CHECK(run_command_twice(a, b, "upgrade all 20") == 0);
    CHECK(sp_game_debug_get_upgrade_stats(a, &after) == SP_GAME_OK);
    CHECK(after.fire_interval >= 12u && after.fire_interval <= before.fire_interval);
    CHECK(after.projectile_count == 3u);
    CHECK(after.player_speed <= 6u);
    CHECK(after.shockwave_interval == SP_BURST_MIN_COOLDOWN_TICKS);
    CHECK(sp_game_get_snapshot(a, &sa) == SP_GAME_OK);
    CHECK(sa.phase == SP_GAME_PHASE_RUNNING);
    CHECK(sa.tick == 0u); /* Console actions do not advance simulation time. */
    CHECK(sa.player_hp == sa.player_max_hp);

    input.pressed = SP_INPUT_PAUSE;
    CHECK(sp_game_update(a, &input) == SP_GAME_OK);
    CHECK(sp_game_update(b, &input) == SP_GAME_OK);
    /* After all upgrades hit their caps, further damage upgrades are rejected. */
    { char ra[200], rb[200];
      CHECK(!sp_demo_console_execute(a, "upgrade damage", ra, sizeof(ra)));
      CHECK(!sp_demo_console_execute(b, "upgrade damage", rb, sizeof(rb)));
      CHECK(strcmp(ra, rb) == 0);
    }
    CHECK(sp_game_get_phase(a) == SP_GAME_PHASE_PAUSED);
    input.pressed = SP_INPUT_PAUSE;
    CHECK(sp_game_update(a, &input) == SP_GAME_OK);
    CHECK(sp_game_update(b, &input) == SP_GAME_OK);
    for (i = 0; i < 100u; ++i) {
        input.pressed = 0;
        input.held = SP_INPUT_MOVE_RIGHT;
        CHECK(sp_game_update(a, &input) == SP_GAME_OK);
        CHECK(sp_game_update(b, &input) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(a, &sa) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(b, &sb) == SP_GAME_OK);
        CHECK(sa.state_hash == sb.state_hash);
    }
    puts("console upgrade regression: OK");
    return 0;
}
