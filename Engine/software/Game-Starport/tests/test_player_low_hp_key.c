/* Regression: the player must keep the RGB565 0xF81F transparency key when
 * low-HP blinking switches its sprite from KEY to ALPHA rendering. */
#include <stdio.h>
#include <string.h>
#include "../src/view/game_view.c"

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef struct sprite_capture {
    sp_render_command cmds[8];
    size_t count;
} sprite_capture;

static bool capture_sprite(const sp_render_command *cmd, void *user)
{
    sprite_capture *capture = (sprite_capture *)user;
    if (capture->count >= 8u) return false;
    capture->cmds[capture->count++] = *cmd;
    return true;
}

static int check_player(uint16_t hp, uint32_t flags, uint8_t alpha,
                        uint64_t tick, sp_render_op expected_op,
                        uint8_t expected_alpha)
{
    sp_view_config config;
    sp_view_emit_context ctx;
    sp_entity_view player;
    sprite_capture output;
    const sp_render_command *cmd;

    memset(&config, 0, sizeof(config));
    config.assets.player_asset = 1;
    config.assets.color_key = UINT16_C(0xf81f);
    memset(&ctx, 0, sizeof(ctx));
    memset(&output, 0, sizeof(output));
    ctx.config = &config;
    ctx.sink = capture_sprite;
    ctx.user = &output;
    ctx.layer = 3;
    ctx.tick = tick;
    ctx.status = SP_VIEW_OK;

    memset(&player, 0, sizeof(player));
    player.kind = SP_ENTITY_PLAYER;
    player.layer = 3;
    player.width = 18;
    player.height = 18;
    player.x = 16 * SP_GAME_FIXED_ONE;
    player.y = 16 * SP_GAME_FIXED_ONE;
    player.hp = hp;
    player.max_hp = 100;
    player.flags = flags;
    player.alpha = alpha;

    CHECK(sp_emit_entity(&player, &ctx));
    CHECK(output.count >= 1u);
    /* Hurt animation may prepend a red marker; the sprite is the final
     * command when no shield is present. */
    cmd = NULL;
    for(size_t k=0;k<output.count;++k)if(output.cmds[k].src_asset_id==1u && output.cmds[k].op!=SP_RENDER_FILL)cmd=&output.cmds[k];
    CHECK(cmd);
    CHECK(cmd->src_asset_id == 1u);
    CHECK(cmd->op == expected_op);
    CHECK(cmd->alpha == expected_alpha);
    CHECK(cmd->color_key == UINT16_C(0xf81f));
    CHECK(cmd->width == 32u && cmd->height == 32u);
    if (expected_op == SP_RENDER_ALPHA) {
        CHECK((cmd->flags & SP_RENDER_FLAG_KEY_ENABLE) != 0u);
    } else {
        CHECK(cmd->flags == 0u);
    }
    return 0;
}

static int test_real_alpha_key_blend(uint16_t hp, uint32_t flags)
{
    /* Exercise the real renderer using the emitted low-HP player command:
     * a transparent sprite pixel must leave the green background untouched. */
    uint8_t target[32u * 32u * 2u];
    uint8_t source[32u * 32u * 2u];
    sp_surface dest = { target, 32u, 32u, 64u, sizeof(target) };
    sp_texture texture = { source, 32u, 32u, 64u, sizeof(source) };
    sp_texture slots[2];
    sp_asset_registry assets = { slots, 2u };
    sp_render_command commands[1];
    sp_render_list list;
    sp_view_config config;
    sp_view_emit_context ctx;
    sp_entity_view player;
    sprite_capture capture;
    size_t i;

    for (i = 0u; i < sizeof(target); i += 2u) {
        target[i] = 0xe0u; target[i + 1u] = 0x07u;
        source[i] = 0x1fu; source[i + 1u] = 0xf8u;
    }
    source[2] = 0x00u; source[3] = 0xf8u; /* opaque red at (1,0) */
    slots[0] = texture;
    slots[1] = texture;
    memset(&config, 0, sizeof(config));
    config.assets.player_asset = 1u;
    config.assets.color_key = UINT16_C(0xf81f);
    memset(&ctx, 0, sizeof(ctx));
    memset(&capture, 0, sizeof(capture));
    ctx.config = &config;
    ctx.layer = 3;
    ctx.status = SP_VIEW_OK;
    ctx.sink = capture_sprite;
    ctx.user = &capture;
    memset(&player, 0, sizeof(player));
    player.kind = SP_ENTITY_PLAYER;
    player.layer = 3;
    player.width = player.height = 18;
    player.x = player.y = 16 * SP_GAME_FIXED_ONE;
    player.max_hp = 100;
    player.hp = hp;
    player.flags = flags;
    player.alpha = 255;
    CHECK(sp_emit_entity(&player, &ctx));
    CHECK(capture.count == 1u);
    CHECK(capture.cmds[0].op == SP_RENDER_ALPHA);
    CHECK((capture.cmds[0].flags & SP_RENDER_FLAG_KEY_ENABLE) != 0u);
    CHECK(sp_render_list_init(&list, commands, 1u) == SP_RENDER_OK);
    CHECK(sp_render_list_append(&list, &capture.cmds[0]) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dest, &assets, &list) == SP_RENDER_OK);
    CHECK(target[0] == 0xe0u && target[1] == 0x07u); /* transparent */
    CHECK(target[2] != 0xe0u || target[3] != 0x07u); /* alpha-blended */
    CHECK(target[4] == 0xe0u && target[5] == 0x07u); /* transparent */
    return 0;
}

int main(void)
{
    CHECK(check_player(100u, 0u, 255u, 0u, SP_RENDER_KEY, 255u) == 0);
    CHECK(check_player(36u, 0u, 255u, 0u, SP_RENDER_KEY, 255u) == 0);
    CHECK(check_player(35u, 0u, 255u, 0u, SP_RENDER_ALPHA, 224u) == 0);
    CHECK(check_player(35u, 0u, 255u, 10u, SP_RENDER_ALPHA, 168u) == 0);
    CHECK(check_player(15u, 0u, 255u, 0u, SP_RENDER_ALPHA, 184u) == 0);
    CHECK(check_player(15u, 0u, 255u, 6u, SP_RENDER_ALPHA, 120u) == 0);
    CHECK(check_player(10u, 0u, 100u, 0u, SP_RENDER_ALPHA, 100u) == 0);
    CHECK(check_player(100u, SP_ENTITY_INVINCIBLE, 255u, 0u, SP_RENDER_ALPHA, 120u) == 0);
    CHECK(check_player(100u, SP_ENTITY_DYING, 255u, 0u, SP_RENDER_ALPHA, 96u) == 0);
    CHECK(test_real_alpha_key_blend(15u, 0u) == 0);
    /* Developer ghost uses the same key-aware ALPHA path as low HP. */
    CHECK(test_real_alpha_key_blend(100u, SP_ENTITY_INVINCIBLE) == 0);
    puts("player low-HP color-key regression: OK");
    return 0;
}
