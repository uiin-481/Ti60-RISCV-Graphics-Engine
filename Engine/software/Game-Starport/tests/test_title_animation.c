#include "sp/game_view.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef union title_game_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} title_game_storage;

int main(void)
{
    title_game_storage storage;
    sp_game *game = NULL;
    sp_game_config game_config;
    sp_game_snapshot snapshot;
    sp_input input = {0};
    sp_view_config view;
    sp_render_list commands;
    sp_render_command buffer[2048];
    uint32_t tick;
    sp_game_config_default(&game_config);
    CHECK(sp_game_init(storage.bytes, sizeof(storage.bytes), &game_config, &game) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(snapshot.phase == SP_GAME_PHASE_TITLE);
    memset(&view, 0, sizeof(view));
    view.framebuffer_width = 960;
    view.framebuffer_height = 540;
    view.world_width = 960;
    view.world_height = 476;
    view.hud_height = 64;
    view.assets.background_asset = 5;
    view.assets.title_background_asset = 31;
    view.assets.color_key = 0xf81f;
    CHECK(sp_render_list_init(&commands, buffer, 2048) == SP_RENDER_OK);
    /* 淡入阶段：只有黑底与半透明整张封面，菜单与动效尚未出现。 */
    for (tick = 0; tick < SP_VIEW_TITLE_ENTER_FADE; tick += 6) {
        view.title_animation_tick = tick;
        CHECK(sp_game_view_build(game, &snapshot, &view, &commands) == SP_VIEW_OK);
        CHECK(commands.count >= 1u && commands.count <= 2u);
        CHECK(commands.commands[0].op == SP_RENDER_FILL);
        CHECK(commands.count == 1u || (commands.commands[1].op == SP_RENDER_ALPHA &&
              commands.commands[1].src_asset_id == 31 && commands.commands[1].width == 960u));
    }
    for (tick = SP_VIEW_TITLE_ENTER_FADE; tick < SP_VIEW_TITLE_ENTER_FADE + 48u; tick += 6) {
        uint32_t i;
        unsigned copy = 0u, key = 0u;
        view.title_animation_tick = tick;
        CHECK(sp_game_view_build(game, &snapshot, &view, &commands) == SP_VIEW_OK);
        CHECK(commands.count < 1600);
        for (i = 0; i < commands.count; ++i) {
            const sp_render_command *c = &commands.commands[i];
            if (c->src_asset_id == 31 && c->op == SP_RENDER_COPY) {
                /* 整张封面只在首条复制；之后是瀑布/水面的局部不透明复制。 */
                if (i == 0u) CHECK(c->width == 960u && c->height == 540u);
                else CHECK(c->width < 960u && c->height <= 80u &&
                           c->dst_x >= 0 && c->dst_x + (int32_t)c->width <= 960 &&
                           c->dst_y >= 0 && c->dst_y + (int32_t)c->height <= 540);
                if (c->width == 960u && c->height == 540u) ++copy;
            }
            if (c->src_asset_id == 32 && c->op == SP_RENDER_KEY) {
                CHECK(c->src_x >= 0 && c->src_x <= 168);
                CHECK(c->src_y >= 0 && c->src_y <= 72);
                CHECK(c->width == 24u && c->height == 24u);
                CHECK(c->dst_x >= 0 && c->dst_y >= 0);
                CHECK(c->dst_x + 24 <= 960 && c->dst_y + 24 <= 540);
                CHECK(c->color_key == 0xf81f);
                if (i == commands.count - 1) { /* text commands follow sprites */ }
                ++key;
            }
        }
        CHECK(copy == 1u);
        CHECK(key == 0u); /* 宽屏封面已烘焙，旧环境特效不参与运行时。 */
        CHECK(commands.commands[commands.count-1].op == SP_RENDER_KEY);
    }
    CHECK(snapshot.tick == 0); /* title art must not advance deterministic game core */
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game, &snapshot) == SP_GAME_OK);
    CHECK(snapshot.phase == SP_GAME_PHASE_RUNNING);
    CHECK(sp_game_view_build(game, &snapshot, &view, &commands) == SP_VIEW_OK);
    CHECK(commands.commands[0].src_asset_id != 31);
    {   /* 溶解进入战斗：最后一条是半透明整张封面，不透明度随剩余步数递减。 */
        const sp_render_command *last;
        uint8_t previous = 255u;
        for (tick = SP_VIEW_TITLE_EXIT_FADE; tick > 0u; --tick) {
            view.title_exit_fade = (uint8_t)tick;
            CHECK(sp_game_view_build(game, &snapshot, &view, &commands) == SP_VIEW_OK);
            last = &commands.commands[commands.count - 1u];
            CHECK(last->op == SP_RENDER_ALPHA && last->src_asset_id == 31 &&
                  last->width == 960u && last->height == 540u);
            CHECK(last->alpha <= previous);
            previous = last->alpha;
        }
        view.title_exit_fade = 0u;
    }
    puts("title animation: static art + looped sprites + enter transition OK");
    return 0;
}
