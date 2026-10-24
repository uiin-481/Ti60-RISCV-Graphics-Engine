#include "sp/game.h"
#include "sp/camera.h"
#include "sp/game_view.h"
#include "sp/aligned_storage.h"

#include <stdio.h>
#include <string.h>

#define CHECK(expr) do { if (!(expr)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #expr); return 1; } } while (0)

typedef union game_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} game_storage;

static int test_camera_math(void)
{
    sp_camera camera;
    int32_t x, y;
    unsigned i;
    sp_camera_init(&camera, 1024, 768, 640, 448,
                   (sp_fixed)(512 * SP_GAME_FIXED_ONE),
                   (sp_fixed)(384 * SP_GAME_FIXED_ONE));
    sp_camera_offset(&camera, &x, &y);
    CHECK(x == 192 && y == 160);
    /* Dead zone: movement by 16 pixels does not move the camera. */
    for (i = 0; i < 15u; ++i)
        sp_camera_step(&camera, (sp_fixed)(528 * SP_GAME_FIXED_ONE),
                      (sp_fixed)(384 * SP_GAME_FIXED_ONE));
    sp_camera_offset(&camera, &x, &y);
    CHECK(x == 192 && y == 160);
    sp_camera_step(&camera, (sp_fixed)(800 * SP_GAME_FIXED_ONE),
                   (sp_fixed)(600 * SP_GAME_FIXED_ONE));
    sp_camera_offset(&camera, &x, &y);
    CHECK(x > 192 && x < 384 && y > 160 && y < 320);
    for (i = 0; i < 500u; ++i)
        sp_camera_step(&camera, (sp_fixed)(1023 * SP_GAME_FIXED_ONE),
                       (sp_fixed)(767 * SP_GAME_FIXED_ONE));
    sp_camera_offset(&camera, &x, &y);
    CHECK(x == 384 && y == 320);
    for (i = 0; i < 500u; ++i)
        sp_camera_step(&camera, 0, 0);
    sp_camera_offset(&camera, &x, &y);
    CHECK(x == 0 && y == 0);
    /* Legacy no-scroll world never yields an illegal negative source crop. */
    sp_camera_init(&camera, 640, 448, 640, 448, 0, 0);
    sp_camera_step(&camera, (sp_fixed)(639 * SP_GAME_FIXED_ONE),
                   (sp_fixed)(447 * SP_GAME_FIXED_ONE));
    sp_camera_offset(&camera, &x, &y);
    CHECK(x == 0 && y == 0);
    return 0;
}

static int test_world_boundaries_and_render(void)
{
    static game_storage storage;
    static sp_render_command commands[8192];
    sp_game *game = NULL;
    sp_game_config config;
    sp_input input = {0};
    sp_game_snapshot snapshot;
    sp_view_config view = {0};
    sp_render_list list;
    sp_camera camera;
    sp_fixed px, py;
    int32_t cx, cy;
    unsigned i;
    int saw_background, saw_player;

    sp_game_config_default(&config);
    CHECK(config.world_width == 640 && config.world_height == 480);
    config.world_width = 1024;
    config.world_height = 768;
    config.run_ticks = 10000;
    CHECK(sp_game_init(storage.bytes, sizeof(storage.bytes), &config, &game) == SP_GAME_OK);
    CHECK(sp_game_get_player_position(game, &px, &py) == SP_GAME_CORRUPT_STATE);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_player_position(game, &px, &py) == SP_GAME_OK);
    CHECK(px == (sp_fixed)(512 * SP_GAME_FIXED_ONE));
    CHECK(py == (sp_fixed)(384 * SP_GAME_FIXED_ONE));
    sp_camera_init(&camera, 1024, 768, 640, 448, px, py);
    sp_camera_offset(&camera, &cx, &cy);
    CHECK(cx == 192 && cy == 160);
    CHECK(sp_game_debug_set_ghost(game, true) == SP_GAME_OK);
    input.pressed = 0;
    input.held = SP_INPUT_MOVE_RIGHT | SP_INPUT_MOVE_DOWN;
    for (i = 0; i < 420u; ++i) {
        CHECK(sp_game_update(game, &input) == SP_GAME_OK);
        CHECK(sp_game_get_player_position(game, &px, &py) == SP_GAME_OK);
        sp_camera_step(&camera, px, py);
    }
    CHECK(px == (sp_fixed)(923 * SP_GAME_FIXED_ONE));
    CHECK(py == (sp_fixed)(671 * SP_GAME_FIXED_ONE));
    sp_camera_offset(&camera, &cx, &cy);
    CHECK(cx == 384 && cy == 320);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    view.framebuffer_width = 640;
    view.framebuffer_height = 480;
    view.world_width = 640;
    view.world_height = 448;
    view.hud_height = 32;
    view.background_margin = 4;
    view.camera_x = cx;
    view.camera_y = cy;
    view.assets.background_asset = 1;
    view.assets.player_asset = 2;
    view.assets.chaser_asset = 3;
    view.assets.sprinter_asset = 4;
    view.assets.armored_asset = 5;
    view.assets.bolt_asset = 6;
    view.assets.drone_asset = 7;
    view.assets.shockwave_asset = 8;
    view.assets.color_key = 0xf81f;
    CHECK(sp_render_list_init(&list, commands, 8192) == SP_RENDER_OK);
    CHECK(sp_game_view_build(game, &snapshot, &view, &list) == SP_VIEW_OK);
    CHECK(list.count > 4);
    CHECK(list.commands[0].src_x == 388 && list.commands[0].src_y == 324);
    CHECK(list.commands[0].dst_y == 32);
    saw_background = 0;
    saw_player = 0;
    for (i = 0; i < list.count; ++i) {
        if (list.commands[i].src_asset_id == 1 &&
            list.commands[i].op == SP_RENDER_COPY) ++saw_background;
        if (list.commands[i].src_asset_id == 2 &&
            list.commands[i].op == SP_RENDER_ALPHA) {
            CHECK(list.commands[i].dst_x >= 0 && list.commands[i].dst_x < 640);
            CHECK(list.commands[i].dst_y >= 32 && list.commands[i].dst_y < 480);
            CHECK((list.commands[i].flags & SP_RENDER_FLAG_KEY_ENABLE) != 0);
            ++saw_player;
        }
    }
    CHECK(saw_background == 1 && saw_player == 1);
    return 0;
}

typedef struct spawn_stats {
    unsigned count;
    unsigned outside;
} spawn_stats;

static bool check_debug_spawn(const sp_entity_view *view, void *user)
{
    spawn_stats *stats = (spawn_stats *)user;
    if (view->kind == SP_ENTITY_CHASER) {
        int32_t x = view->x / SP_GAME_FIXED_ONE;
        int32_t y = view->y / SP_GAME_FIXED_ONE;
        ++stats->count;
        if (x < 100 || x > 923 || y < 96 || y > 671 ||
            x < 212 || x > 812 || y < 194 || y > 574)
            ++stats->outside;
    }
    return true;
}

static int test_console_spawn_in_view(void)
{
    static game_storage storage;
    sp_game_config config;
    sp_game *game = NULL;
    sp_input input = {0};
    spawn_stats stats = {0};
    uint16_t spawned = 0;
    sp_game_config_default(&config);
    config.world_width = 1024;
    config.world_height = 768;
    CHECK(sp_game_init(storage.bytes, sizeof(storage.bytes), &config, &game) == SP_GAME_OK);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(game, true) == SP_GAME_OK);
    CHECK(sp_game_debug_spawn_enemies(game, SP_ENTITY_CHASER, 200, &spawned) == SP_GAME_OK);
    CHECK(spawned == 200);
    CHECK(sp_game_visit_entities(game, check_debug_spawn, &stats) == SP_GAME_OK);
    CHECK(stats.count == 200 && stats.outside == 0);
    return 0;
}

int main(void)
{
    CHECK(test_camera_math() == 0);
    CHECK(test_world_boundaries_and_render() == 0);
    CHECK(test_console_spawn_in_view() == 0);
    puts("world camera tests: OK");
    return 0;
}
