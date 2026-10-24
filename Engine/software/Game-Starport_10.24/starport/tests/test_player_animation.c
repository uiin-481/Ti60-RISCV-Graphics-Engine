#include "sp/game_view.h"
#include "sp/aligned_storage.h"

#include <stdio.h>
#include <string.h>

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef union test_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} test_storage;

static sp_view_config test_config(void)
{
    sp_view_config config;
    memset(&config, 0, sizeof(config));
    config.framebuffer_width = 640;
    config.framebuffer_height = 480;
    config.world_width = 640;
    config.world_height = 448;
    config.hud_height = 32;
    config.assets.background_asset = 0;
    config.assets.player_asset = 1;
    config.assets.chaser_asset = 2;
    config.assets.sprinter_asset = 3;
    config.assets.armored_asset = 4;
    config.assets.bolt_asset = 5;
    config.assets.drone_asset = 6;
    config.assets.shockwave_asset = 7;
    config.assets.xp_orb_asset = 8;
    config.assets.explosion_asset = 9;
    config.assets.shield_asset = 10;
    config.assets.color_key = 0xf81f;
    return config;
}

static const sp_render_command *player_command(const sp_render_list *list)
{
    size_t i;
    for (i = 0; i < list->count; ++i) {
        const sp_render_command *cmd = &list->commands[i];
        if (cmd->src_asset_id == 1 &&
            (cmd->op == SP_RENDER_KEY || cmd->op == SP_RENDER_ALPHA) &&
            cmd->width == 32 && cmd->height == 32) {
            return cmd;
        }
    }
    return NULL;
}

static int player_command_src_x(const sp_render_list *list)
{
    const sp_render_command *cmd = player_command(list);
    return cmd == NULL ? -1 : (int)cmd->src_x;
}

static int player_command_src_y(const sp_render_list *list)
{
    const sp_render_command *cmd = player_command(list);
    return cmd == NULL ? -1 : (int)cmd->src_y;
}

static bool check_player_hitbox(const sp_entity_view *view, void *user)
{
    int *found = (int *)user;
    if (view->kind == SP_ENTITY_PLAYER) {
        if (view->width != 18 || view->height != 18) return false;
        *found = 1;
    }
    return true;
}

int main(void)
{
    test_storage storage;
    sp_game_config game_config;
    sp_view_config config = test_config();
    sp_game *game = NULL;
    sp_game_snapshot snapshot;
    sp_render_command commands[2048];
    sp_render_list list;
    sp_input input = {0};
    unsigned seen = 0;
    unsigned i;

    sp_game_config_default(&game_config);
    game_config.run_ticks = 600;
    game_config.world_height = 448;
    CHECK(sp_game_init(storage.bytes, sizeof(storage.bytes), &game_config, &game) == SP_GAME_OK);
    CHECK(sp_render_list_init(&list, commands, 2048) == SP_RENDER_OK);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    input.pressed = 0;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    {   /* Graphics are 32x32 while the game-logic hitbox remains 18x18. */
        int found = 0;
        CHECK(sp_game_visit_entities(game, check_player_hitbox, &found) == SP_GAME_OK);
        CHECK(found == 1);
    }
    CHECK(sp_game_view_build(game, &snapshot, &config, &list) == SP_VIEW_OK);
    CHECK(player_command_src_x(&list) == 0); /* Stand still = first frame */
    CHECK(player_command_src_y(&list) == 0 || player_command_src_y(&list) == 12 * 32); /* Idle or auto-fire */

    input.held = SP_INPUT_MOVE_RIGHT;
    for (i = 0; i < 40; ++i) {
        int expected;
        if (snapshot.phase == SP_GAME_PHASE_UPGRADE) {
            CHECK(sp_game_select_upgrade(game, 0) == SP_GAME_OK);
        }
        CHECK(sp_game_update(game, &input) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
        CHECK(sp_game_view_build(game, &snapshot, &config, &list) == SP_VIEW_OK);
        expected = (int)(((snapshot.tick / 6u) % 6u) * 32u);
        /* Auto-fire takes visual priority over walking when a target exists. */
        CHECK(player_command_src_y(&list) == (1 * 4 + 3) * 32 ||
              player_command_src_y(&list) == (3 * 4 + 3) * 32);
        if (player_command_src_y(&list) == (1 * 4 + 3) * 32) {
            CHECK(player_command_src_x(&list) == expected);
            seen |= 1u << (unsigned)(expected / 32);
        }
    }
    CHECK(seen != 0u); /* at least some walk frames amid auto-fire */
    input.held = SP_INPUT_MOVE_LEFT;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(sp_game_view_build(game, &snapshot, &config, &list) == SP_VIEW_OK);
    CHECK(player_command_src_y(&list) == (1 * 4 + 2) * 32 ||
          player_command_src_y(&list) == (3 * 4 + 2) * 32); /* left */
    input.held = 0;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(sp_game_view_build(game, &snapshot, &config, &list) == SP_VIEW_OK);
    CHECK(player_command_src_y(&list) == 2 * 32 ||
          player_command_src_y(&list) == (3 * 4 + 2) * 32); /* stand or shoot */
    input.held = SP_INPUT_MOVE_UP;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(sp_game_view_build(game, &snapshot, &config, &list) == SP_VIEW_OK);
    CHECK(player_command_src_y(&list) == (1 * 4 + 1) * 32 ||
          player_command_src_y(&list) == (3 * 4 + 1) * 32); /* up */
    input.held = SP_INPUT_MOVE_DOWN;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(sp_game_view_build(game, &snapshot, &config, &list) == SP_VIEW_OK);
    CHECK(player_command_src_y(&list) == (1 * 4 + 0) * 32 ||
          player_command_src_y(&list) == (3 * 4 + 0) * 32); /* down */
    puts("player animation tests: OK");
    return 0;
}
