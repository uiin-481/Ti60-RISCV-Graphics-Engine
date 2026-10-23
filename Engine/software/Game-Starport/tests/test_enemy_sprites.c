/* Enemy spritesheets should render as animated 32x32 sprites without
 * changing the simulation's existing enemy hitboxes. */
#include <stdio.h>
#include <string.h>
#include "../src/view/game_view.c"
#include "../platform/pc/enemy_sprites.h"
#include "../platform/pc/armored_mech.h"

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"FAIL %s:%d: %s\n", __FILE__, __LINE__, #x); return 1; } } while (0)

typedef struct sprite_capture {
    sp_render_command cmds[24];
    unsigned count;
} sprite_capture;
static bool capture_cmd(const sp_render_command *cmd, void *arg)
{
    sprite_capture *s = (sprite_capture *)arg;
    if (s->count >= 24u) return false;
    s->cmds[s->count++] = *cmd;
    return true;
}

static int check_kind(sp_entity_kind kind, uint32_t asset_id,
                      uint16_t hitbox, unsigned speed)
{
    sp_view_config config;
    sp_view_emit_context ctx;
    sp_entity_view ent;
    sprite_capture captured;
    unsigned t;
    memset(&config,0,sizeof(config));
    config.assets.chaser_asset = 2;
    config.assets.sprinter_asset = 3;
    config.assets.armored_asset = 4;
    config.assets.armored_laser_asset = 11;
    config.assets.armored_warning_asset = 12;
    config.assets.shield_asset = 10;
    config.assets.color_key = 0xf81f;
    config.hud_height = 32;
    config.world_width = 640;
    config.world_height = 448;
    memset(&ctx,0,sizeof(ctx));
    ctx.config = &config;
    ctx.sink = capture_cmd;
    ctx.layer = 3;
    ctx.run_animation = true;
    ctx.status = SP_VIEW_OK;
    memset(&ent,0,sizeof(ent));
    ent.kind = kind;
    ent.handle.index = 4;
    ent.layer = 3;
    ent.x = 140 * SP_GAME_FIXED_ONE;
    ent.y = 90 * SP_GAME_FIXED_ONE;
    ent.width = hitbox;
    ent.height = hitbox;
    ent.alpha = 255;
    if (kind == SP_ENTITY_ARMORED) ent.sprite_id = 4u;
    for (t = 0; t < speed*4u; t += speed) {
        const sp_render_command *cmd;
        memset(&captured,0,sizeof(captured));
        ctx.user = &captured;
        ctx.tick = t;
        CHECK(sp_emit_entity(&ent,&ctx));
        CHECK(captured.count == 1u);
        cmd = &captured.cmds[0];
        CHECK(cmd->op == SP_RENDER_KEY);
        CHECK(cmd->src_asset_id == asset_id);
        if (kind == SP_ENTITY_ARMORED) {
            CHECK(cmd->width == 48u && cmd->height == 48u);
            CHECK(cmd->src_y == 4 * 48 && cmd->src_x == (int32_t)((t / 6u + 4u) % 8u) * 48);
            CHECK(cmd->dst_x == 116 && cmd->dst_y == 90 + 32 - 24);
        } else {
            CHECK(cmd->width == 32u && cmd->height == 32u);
            CHECK(cmd->src_y == 0 && cmd->src_x == (int32_t)((t/speed) * 32u));
            CHECK(cmd->dst_x == 124 && cmd->dst_y == 90 + 32 - 16);
        }
        CHECK(ent.width == hitbox && ent.height == hitbox);
    }
    /* A stopped/paused animation shows the first frame. */
    memset(&captured,0,sizeof(captured));
    ctx.run_animation = false;
    ctx.tick = 15u;
    CHECK(sp_emit_entity(&ent,&ctx));
    CHECK(captured.cmds[0].src_x == 0);
    if (kind == SP_ENTITY_ARMORED) {
        memset(&captured, 0, sizeof(captured));
        ctx.run_animation = true;
        ent.animation_frame = 4; /* active laser */
        ent.sprite_id = 2;       /* right-facing row */
        CHECK(sp_emit_entity(&ent, &ctx));
        CHECK(captured.count == 13u); /* 10 narrow segments + muzzle + tip + mech */
        CHECK(captured.cmds[0].src_asset_id == 11u);
        CHECK(captured.cmds[0].width == 48u && captured.cmds[0].height == 16u);
        CHECK(captured.cmds[0].src_y == 2 * 48 + 16);
        CHECK(captured.cmds[9].dst_x > captured.cmds[0].dst_x + 350);
        CHECK(captured.cmds[10].src_x == 0); /* muzzle cap */
        CHECK(captured.cmds[11].src_x == 48); /* far tip */
        CHECK(captured.cmds[12].src_asset_id == 4u);
        CHECK(captured.cmds[12].width == 48u);
        memset(&captured, 0, sizeof(captured));
        ent.animation_frame = 3; /* locked red direction and reticle */
        CHECK(sp_emit_entity(&ent, &ctx));
        CHECK(captured.count == 12u);
        CHECK(captured.cmds[0].src_asset_id == 12u);
        CHECK(captured.cmds[0].src_x == 5 * 48);
        CHECK(captured.cmds[10].src_x == 4 * 48);
        CHECK(captured.cmds[11].src_asset_id == 4u);
    }
    return 0;
}

static int check_asset_data(const uint8_t *rgb565)
{
    int distinct_frames = 0;
    unsigned frame, i;
    /* Four non-empty frames, not repeated dummy textures. */
    for (frame = 0; frame < 4u; ++frame) {
        int non_key = 0;
        for (i = 0; i < 32u*32u; ++i) {
            unsigned x = frame*32u + i%32u;
            unsigned y = i/32u;
            unsigned offset = (y*128u+x)*2u;
            uint16_t pixel=(uint16_t)(rgb565[offset] | ((uint16_t)rgb565[offset+1u]<<8));
            if (pixel!=0xf81fu) non_key++;
        }
        CHECK(non_key >= 100 && non_key < 1024);
        if (frame != 0u) {
            for (i = 0u; i < 32u*32u; ++i) {
                unsigned x = i%32u;
                unsigned y = i/32u;
                if (rgb565[(y*128u+frame*32u+x)*2u] !=
                    rgb565[(y*128u+x)*2u]) {distinct_frames++;break;}
            }
        }
    }
    CHECK(distinct_frames >= 2);
    return 0;
}

int main(void)
{
    CHECK(check_asset_data(sp_enemy_chaser)==0);
    CHECK(check_asset_data(sp_enemy_sprinter)==0);
    CHECK(check_asset_data(sp_enemy_armored)==0);
    CHECK(sp_armored_idle[0] || sp_armored_idle[1] || sp_armored_idle[2]);
    CHECK(sp_armored_laser[0] || sp_armored_laser[1] || sp_armored_laser[2]);
    CHECK(sp_armored_warning[0] || sp_armored_warning[1] || sp_armored_warning[2]);
    CHECK(check_kind(SP_ENTITY_CHASER,2u,16u,10u)==0);
    CHECK(check_kind(SP_ENTITY_SPRINTER,3u,12u,5u)==0);
    CHECK(check_kind(SP_ENTITY_ARMORED,4u,24u,14u)==0);
    puts("enemy sprite sheet tests: OK");
    return 0;
}
