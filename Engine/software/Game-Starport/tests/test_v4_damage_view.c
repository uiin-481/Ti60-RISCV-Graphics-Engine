#include "sp/game.h"
#include "sp/game_view.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)
typedef union { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } storage;
static storage memory;
static sp_render_command cmds[8192];
static int count_color(const sp_render_list *list, uint16_t color)
{
    size_t i;
    int count = 0;
    for (i = 0; i < list->count; ++i)
        if (list->commands[i].op == SP_RENDER_FILL &&
            list->commands[i].fill_color == color) ++count;
    return count;
}
int main(void)
{
    sp_game *game;
    sp_game_config game_config;
    sp_game_snapshot snap;
    sp_input input = {0};
    sp_view_config view = {0};
    sp_render_list list;
    int normal_count, low_count, blood_count;
    sp_game_config_default(&game_config);
    CHECK(sp_game_init(memory.bytes, sizeof(memory.bytes), &game_config, &game) == SP_GAME_OK);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snap) == SP_GAME_OK);
    view.framebuffer_width = 640; view.framebuffer_height = 480;
    view.world_width = 640; view.world_height = 448; view.hud_height = 32;
    view.background_margin = 4;
    view.assets.background_asset = 1; view.assets.player_asset = 2;
    view.assets.chaser_asset = 3; view.assets.sprinter_asset = 4;
    view.assets.armored_asset = 5; view.assets.bolt_asset = 6;
    view.assets.drone_asset = 7; view.assets.shockwave_asset = 8;
    view.assets.xp_orb_asset = 9; view.assets.explosion_asset = 10;
    view.assets.color_key = 0xf81f;
    CHECK(sp_render_list_init(&list, cmds, 8192) == SP_RENDER_OK);
    CHECK(sp_game_view_build(game, &snap, &view, &list) == SP_VIEW_OK);
    normal_count = count_color(&list, 0x9801u);
    CHECK(normal_count == 0);
    snap.player_hp = 13;
    snap.player_max_hp = 100;
    snap.tick = 10;
    CHECK(sp_game_view_build(game, &snap, &view, &list) == SP_VIEW_OK);
    low_count = count_color(&list, 0x4000u);
    CHECK(low_count >= 4); /* dark red stepped border */
    snap.player_hp = 85;
    snap.player_blood_ticks = 29;
    CHECK(sp_game_view_build(game, &snap, &view, &list) == SP_VIEW_OK);
    blood_count = count_color(&list, 0x9801u);
    CHECK(blood_count > 0);
    snap.demo_ghost_mode = 1u;
    CHECK(sp_game_view_build(game, &snap, &view, &list) == SP_VIEW_OK);
    CHECK(count_color(&list, 0x9801u) == 0);
    /* Synthetic maxed XP bar uses the full 230px width, no overflow. */
    snap.demo_ghost_mode = 0u;
    snap.player_blood_ticks = 0;
    snap.experience_to_next = 100;
    snap.experience = 100;
    CHECK(sp_game_view_build(game, &snap, &view, &list) == SP_VIEW_OK);
    { size_t i; int full = 0;
      for (i = 0; i < list.count; ++i)
        if (list.commands[i].op == SP_RENDER_FILL &&
            list.commands[i].fill_color == 0x3b72u &&
            list.commands[i].dst_x == 155 && list.commands[i].dst_y == 40 &&
            list.commands[i].width == 230) full = 1;
      CHECK(full);
    }
    puts("V4 damage view: stepped warning, brief blood, full XP bar: OK");
    return 0;
}
