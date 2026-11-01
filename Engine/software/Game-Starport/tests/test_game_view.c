#include "sp/game_view.h"
#include "sp/aligned_storage.h"

#include <stdio.h>
#include <string.h>

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef union test_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} test_storage;

static sp_view_config config_for_test(void)
{
    sp_view_config config;
    memset(&config, 0, sizeof(config));
    config.framebuffer_width = 640;
    config.framebuffer_height = 480;
    config.world_width = 640;
    config.world_height = 448;
    config.hud_height = 32;
    config.background_margin = 4;
    config.assets.background_asset = 0;
    config.assets.player_asset = 1;
    config.assets.chaser_asset = 2;
    config.assets.sprinter_asset = 3;
    config.assets.armored_asset = 4;
    config.assets.bolt_asset = 5;
    config.assets.drone_asset = 6;
    config.assets.shockwave_asset = 7;
    config.assets.burst_wave_asset = 17;
    config.assets.xp_orb_asset = 8;
    config.assets.explosion_asset = 9;
    config.assets.shield_asset = 10;
    config.assets.ui_components_asset = 30;
    config.assets.title_background_asset = 32;
    config.assets.color_key = 0xf81f;
    return config;
}

int main(void)
{
    test_storage storage;
    sp_game_config game_config;
    sp_game *game = NULL;
    sp_game_snapshot snapshot;
    sp_input input = {0};
    sp_render_command commands[2048];
    sp_render_list list;
    sp_view_config view_config = config_for_test();
    view_config.assets.gushu_hud_asset=100u;
    size_t i;
    int saw_copy = 0, saw_key = 0, saw_fill = 0, saw_wave_alpha = 0;
    sp_game_config_default(&game_config);
    game_config.run_ticks = 600;
    game_config.world_height = 448;
    CHECK(sp_game_init(storage.bytes, sizeof(storage.bytes), &game_config, &game) == SP_GAME_OK);
    CHECK(sp_render_list_init(&list, commands, 2048) == SP_RENDER_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    view_config.title_animation_tick = SP_VIEW_TITLE_ENTER_FADE; /* 淡入完成后的封面 */
    CHECK(sp_game_view_build(game, &snapshot, &view_config, &list) == SP_VIEW_OK);
    view_config.title_animation_tick = 0u;
    CHECK(list.count > 10);
    CHECK(list.commands[0].op == SP_RENDER_COPY);
    CHECK(list.commands[0].width == 960u && list.commands[0].height == 540u);

    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    input.pressed = 0;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(sp_game_view_build(game, &snapshot, &view_config, &list) == SP_VIEW_OK);
    for (i = 0; i < list.count; ++i) {
        saw_copy |= list.commands[i].op == SP_RENDER_COPY;
        saw_key |= list.commands[i].op == SP_RENDER_KEY;
        saw_fill |= list.commands[i].op == SP_RENDER_FILL;
    }
    CHECK(saw_copy && saw_key && saw_fill);
    while (snapshot.tick < 150 && snapshot.phase != SP_GAME_PHASE_SETTLEMENT) {
        memset(&input, 0, sizeof(input));
        input.held = SP_INPUT_MOVE_RIGHT;
        if (snapshot.phase == SP_GAME_PHASE_UPGRADE) {
            CHECK(sp_game_select_upgrade(game, 0) == SP_GAME_OK);
        }
        CHECK(sp_game_update(game, &input) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    }
    CHECK(snapshot.tick == 150);
    memset(&input, 0, sizeof(input));
    input.pressed = SP_INPUT_BURST;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(sp_game_view_build(game, &snapshot, &view_config, &list) == SP_VIEW_OK);
    for (i = 0; i < list.count; ++i) {
        if (list.commands[i].op == SP_RENDER_KEY &&
            list.commands[i].src_asset_id == view_config.assets.burst_wave_asset &&
            list.commands[i].width == SP_BURST_DIAMETER &&
            list.commands[i].flags == 0) {
            saw_wave_alpha = 1;
        }
    }
    CHECK(saw_wave_alpha);
    {   /* Camera source region remains within padded art; HUD stays fixed. */
        int32_t normal_player_x = INT32_MIN;
        int32_t normal_player_y = INT32_MIN;
        int found_background = 0;
        for (i = 0; i < list.count; ++i) {
            if (list.commands[i].src_asset_id == view_config.assets.background_asset &&
                list.commands[i].op == SP_RENDER_COPY) {
                CHECK(list.commands[i].src_x == 4 && list.commands[i].src_y == 4);
            }
            if (list.commands[i].src_asset_id == view_config.assets.player_asset &&
                list.commands[i].op != SP_RENDER_FILL) {
                normal_player_x = list.commands[i].dst_x;
                normal_player_y = list.commands[i].dst_y;
            }
        }
        CHECK(normal_player_x != INT32_MIN);
        view_config.world_shake_x = 2;
        view_config.world_shake_y = -1;
        CHECK(sp_game_view_build(game, &snapshot, &view_config, &list) == SP_VIEW_OK);
        for (i = 0; i < list.count; ++i) {
            if (list.commands[i].src_asset_id == view_config.assets.background_asset &&
                list.commands[i].op == SP_RENDER_COPY) {
                CHECK(list.commands[i].src_x == 2 && list.commands[i].src_y == 5);
                CHECK(list.commands[i].dst_x == 0 && list.commands[i].dst_y == 32);
                CHECK(list.commands[i].width == 640 && list.commands[i].height == 448);
                found_background = 1;
            }
            if (list.commands[i].src_asset_id == view_config.assets.player_asset &&
                list.commands[i].op != SP_RENDER_FILL) {
                CHECK(list.commands[i].dst_x == normal_player_x + 2);
                CHECK(list.commands[i].dst_y == normal_player_y - 1);
            }
        }
        CHECK(found_background);
    }
    puts("game view tests: OK");
    return 0;
}
