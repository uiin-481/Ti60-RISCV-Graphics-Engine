#include <stdio.h>
#include <string.h>

/* The entity emitter is tested directly so late-game visual tells do not
 * require a multi-minute integration test. */
#include "../src/view/game_view.c"

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef struct command_capture {
    sp_render_command commands[8];
    size_t count;
} command_capture;

static bool capture_command(const sp_render_command *command, void *user)
{
    command_capture *capture = (command_capture *)user;
    if (capture->count >= 8) return false;
    capture->commands[capture->count++] = *command;
    return true;
}

static sp_view_config make_config(void)
{
    sp_view_config config;
    memset(&config, 0, sizeof(config));
    config.framebuffer_width = 640;
    config.framebuffer_height = 480;
    config.world_width = 640;
    config.world_height = 448;
    config.hud_height = 32;
    config.assets.player_asset = 1;
    config.assets.sprinter_asset = 3;
    config.assets.sprinter_warning_fx_asset = 30;
    config.assets.armored_asset = 4;
    config.assets.armored_shield_fx_asset = 10;
    config.assets.shield_asset = 99;
    config.assets.color_key = UINT16_C(0xf81f);
    return config;
}

static sp_view_emit_context make_context(const sp_view_config *config,
                                         command_capture *capture)
{
    sp_view_emit_context context;
    memset(&context, 0, sizeof(context));
    context.config = config;
    context.sink = capture_command;
    context.user = capture;
    context.layer = 3;
    context.status = SP_VIEW_OK;
    return context;
}

static int test_sprinter_warning_frame(void)
{
    sp_view_config config = make_config();
    command_capture capture;
    sp_view_emit_context context;
    sp_entity_view view;
    memset(&capture, 0, sizeof(capture));
    context = make_context(&config, &capture);
    memset(&view, 0, sizeof(view));
    view.kind = SP_ENTITY_SPRINTER;
    view.layer = 3;
    view.x = 100 * SP_GAME_FIXED_ONE;
    view.y = 80 * SP_GAME_FIXED_ONE;
    view.width = 12;
    view.height = 12;
    view.alpha = UINT8_MAX;
    view.animation_frame = SP_ANIMATION_SPRINTER_WARNING;
    CHECK(sp_emit_entity(&view, &context));
    CHECK(capture.count == 2);
    CHECK(capture.commands[0].op == SP_RENDER_KEY);
    CHECK(capture.commands[0].src_asset_id == 30);
    CHECK(capture.commands[0].width == 32);
    CHECK(capture.commands[0].height == 32);
    CHECK(capture.commands[1].op == SP_RENDER_KEY);
    CHECK(capture.commands[1].src_asset_id == 3);
    return 0;
}

static int test_armored_shield_and_hit_flash(void)
{
    sp_view_config config = make_config();
    command_capture capture;
    sp_view_emit_context context;
    sp_entity_view view;
    memset(&capture, 0, sizeof(capture));
    context = make_context(&config, &capture);
    memset(&view, 0, sizeof(view));
    view.kind = SP_ENTITY_ARMORED;
    view.layer = 3;
    view.flags = SP_ENTITY_SHIELDED | SP_ENTITY_HIT_FLASH;
    view.x = 240 * SP_GAME_FIXED_ONE;
    view.y = 160 * SP_GAME_FIXED_ONE;
    view.width = 24;
    view.height = 24;
    view.alpha = UINT8_MAX;
    CHECK(sp_emit_entity(&view, &context));
    CHECK(capture.count == 2);
    CHECK(capture.commands[0].op == SP_RENDER_ALPHA);
    CHECK(capture.commands[0].alpha == 88);
    CHECK(capture.commands[1].op == SP_RENDER_ALPHA);
    CHECK(capture.commands[1].src_asset_id == 10);
    CHECK(capture.commands[1].alpha == 216);
    return 0;
}

static int test_player_hurt_direction_and_death_frame(void)
{
    sp_view_config config = make_config();
    command_capture capture;
    sp_view_emit_context context;
    sp_entity_view view;
    memset(&capture, 0, sizeof(capture));
    context = make_context(&config, &capture);
    context.layer = 5;
    memset(&view, 0, sizeof(view));
    view.kind = SP_ENTITY_PLAYER;
    view.layer = 5;
    view.x = 240 * SP_GAME_FIXED_ONE;
    view.y = 160 * SP_GAME_FIXED_ONE;
    view.width = 18;
    view.height = 18;
    view.alpha = UINT8_MAX;
    view.flags = SP_ENTITY_HIT_FLASH;
    view.animation_frame = SP_PLAYER_HURT_RIGHT;
    CHECK(sp_emit_entity(&view, &context));
    CHECK(capture.count == 3);
    CHECK(capture.commands[2].op == SP_RENDER_FILL && capture.commands[2].width==3u);
    CHECK(capture.commands[0].op == SP_RENDER_FILL);
    CHECK(capture.commands[0].fill_color == SP_COLOR_RED);
    CHECK(capture.commands[1].op == SP_RENDER_ALPHA);
    CHECK(capture.commands[1].alpha == 88);

    memset(&capture, 0, sizeof(capture));
    view.flags = SP_ENTITY_DYING;
    view.alpha = 96;
    CHECK(sp_emit_entity(&view, &context));
    CHECK(capture.count == 3); /* 死亡动画不再显示判定点。 */
    CHECK(capture.commands[0].op == SP_RENDER_FILL);
    CHECK(capture.commands[1].op == SP_RENDER_FILL);
    CHECK(capture.commands[2].op == SP_RENDER_ALPHA);
    CHECK(capture.commands[2].alpha == 96);
    return 0;
}

static int test_player_low_hp_blink(void)
{
    sp_view_config config = make_config();
    command_capture capture;
    sp_view_emit_context context;
    sp_entity_view view;
    memset(&capture, 0, sizeof(capture));
    context = make_context(&config, &capture);
    context.layer = 5;
    memset(&view, 0, sizeof(view));
    view.kind = SP_ENTITY_PLAYER;
    view.layer = 5;
    view.x = 320 * SP_GAME_FIXED_ONE;
    view.y = 220 * SP_GAME_FIXED_ONE;
    view.width = 18; view.height = 18;
    view.hp = 12; view.max_hp = 100;
    view.alpha = UINT8_MAX;
    CHECK(sp_emit_entity(&view, &context));
    CHECK(capture.count == 2);
    CHECK(capture.commands[1].op==SP_RENDER_FILL && capture.commands[1].width==3u);
    CHECK(capture.commands[0].op == SP_RENDER_ALPHA);
    CHECK(capture.commands[0].src_asset_id == 1);
    CHECK(capture.commands[0].alpha == 184);
    return 0;
}

int main(void)
{
    CHECK(test_sprinter_warning_frame() == 0);
    CHECK(test_armored_shield_and_hit_flash() == 0);
    CHECK(test_player_hurt_direction_and_death_frame() == 0);
    CHECK(test_player_low_hp_blink() == 0);
    puts("enemy feedback view tests: OK");
    return 0;
}
