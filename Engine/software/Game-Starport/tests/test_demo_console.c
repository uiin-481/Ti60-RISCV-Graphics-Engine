#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
#include "enemy_geometry_checks.h"
#include <stdio.h>
#include <string.h>
#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)
typedef union test_storage { SP_ALIGNAS_16 unsigned char data[512 * 1024]; } test_storage;
static test_storage storage, storage2;
static int init(test_storage *s, sp_game **game)
{
    sp_game_config cfg;
    sp_game_config_default(&cfg);
    cfg.run_ticks = 480;
    CHECK(sp_game_init(s->data, sizeof(s->data), &cfg, game) == SP_GAME_OK);
    return 0;
}
static int spawn_command(sp_game *game, const char *command, unsigned requested)
{
    sp_game_snapshot before, after;
    char response[180];
    unsigned added = 0, echoed = 0;
    bool complete;
    CHECK(sp_game_get_snapshot(game, &before) == SP_GAME_OK);
    complete = sp_demo_console_execute(game, command, response, sizeof(response));
    CHECK(sscanf(response, "Spawned %u/%u", &added, &echoed) == 2);
    CHECK(echoed == requested && added > 0 && added <= requested);
    CHECK(complete == (added == requested));
    CHECK(sp_game_get_snapshot(game, &after) == SP_GAME_OK);
    CHECK(after.active_enemies == before.active_enemies + added && test_enemy_spacing(game));
    return 0;
}
int main(void)
{
    sp_game *a, *b;
    sp_game_snapshot sa, sb;
    sp_input input = {0};
    char response[180];
    uint16_t added = 0;
    unsigned step;
    CHECK(init(&storage, &a) == 0 && init(&storage2, &b) == 0);
    CHECK(!sp_demo_console_execute(a,"spawn chaser 20",response,sizeof(response)));
    CHECK(sp_game_get_snapshot(a,&sa) == SP_GAME_OK && sa.active_enemies == 0);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(a,&input) == SP_GAME_OK);
    CHECK(sp_game_update(b,&input) == SP_GAME_OK);
    CHECK(spawn_command(a,"spawn chaser 80",80)==0);
    CHECK(spawn_command(b,"spawn chaser 80",80)==0);
    CHECK(spawn_command(a,"spawn sprinter 70",70)==0);
    CHECK(spawn_command(b,"spawn sprinter 70",70)==0);
    CHECK(spawn_command(a,"spawn armored 20",20)==0);
    CHECK(spawn_command(b,"spawn armored 20",20)==0);
    CHECK(sp_game_get_snapshot(a,&sa) == SP_GAME_OK);
    CHECK(sa.active_enemies > 0 && sa.active_enemies <= 170 && !sa.demo_ghost_mode);
    CHECK(sp_game_get_snapshot(b,&sb) == SP_GAME_OK && sa.state_hash == sb.state_hash);
    CHECK(!sp_demo_console_execute(a,"spawn chaser -3",response,sizeof(response)));
    CHECK(!sp_demo_console_execute(a,"spawn sprinter 99999",response,sizeof(response)));
    CHECK(!sp_demo_console_execute(a,"spawn dragon 5",response,sizeof(response)));
    CHECK(!sp_demo_console_execute(a,"spawn armored 30 garbage",response,sizeof(response)));
    CHECK(sp_demo_console_execute(a,"god on",response,sizeof(response)));
    CHECK(sp_demo_console_execute(b,"ghost on",response,sizeof(response)));
    CHECK(sp_demo_console_execute(a,"status",response,sizeof(response)));
    CHECK(strstr(response,"Ghost: ON") != NULL);
    for (step = 0; step < 400; ++step) {
        input.pressed = 0;
        input.held = 0;
        CHECK(sp_game_update(a,&input) == SP_GAME_OK);
        CHECK(sp_game_update(b,&input) == SP_GAME_OK);
        if (sp_game_get_phase(a) == SP_GAME_PHASE_UPGRADE)
            CHECK(sp_game_select_upgrade(a, 0) == SP_GAME_OK);
        if (sp_game_get_phase(b) == SP_GAME_PHASE_UPGRADE)
            CHECK(sp_game_select_upgrade(b, 0) == SP_GAME_OK);
    }
    CHECK(sp_game_get_snapshot(a,&sa) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b,&sb) == SP_GAME_OK);
    CHECK(sa.state_hash == sb.state_hash);
    CHECK(sa.player_hp == sa.player_max_hp);
    CHECK(sa.remaining_ticks == 480);
    CHECK(sa.demo_ghost_mode == 1);
    CHECK(sp_game_get_phase(a) == SP_GAME_PHASE_RUNNING);
    CHECK(sp_demo_console_execute(a,"god off",response,sizeof(response)));
    CHECK(sp_game_get_snapshot(a,&sa) == SP_GAME_OK && sa.demo_ghost_mode == 0);
    CHECK(sp_game_debug_spawn_enemies(a,SP_ENTITY_CHASER,1,&added) == SP_GAME_OK || added == 0);
    CHECK(sp_game_debug_spawn_enemies(a, SP_ENTITY_ARMORED, 768, &added) == SP_GAME_CAPACITY);
    CHECK(sp_game_get_snapshot(a,&sa) == SP_GAME_OK && sa.active_enemies <= 768);
    CHECK(test_enemy_spacing(a));
    CHECK(sp_demo_console_execute(a,"help",response,sizeof(response)));
    CHECK(!sp_demo_console_execute(a,"other",response,sizeof(response)));
    puts("in-game developer console regression: OK");
    return 0;
}
