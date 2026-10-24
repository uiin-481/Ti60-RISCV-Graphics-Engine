/* Deterministic worst-case command and shaded-area budget for laser spam.
 * Measures submitted pixels, not an unverified Windows FPS estimate. */
#include <stdio.h>
#include <string.h>
#include "../src/view/game_view.c"

#define REQUIRE(x) do { if (!(x)) { fprintf(stderr,"FAIL:%d %s\n",__LINE__,#x); return 1; } } while(0)

typedef struct ray_budget {
    uint64_t ray_pixels;
    size_t commands;
    unsigned caps;
    int failure;
    uint32_t ray_asset;
} ray_budget;

static bool budget_sink(const sp_render_command *cmd,void *userdata)
{
    ray_budget *budget=(ray_budget *)userdata;
    budget->commands++;
    if (cmd->src_asset_id == budget->ray_asset) {
        budget->ray_pixels += (uint64_t)cmd->width*cmd->height;
        if (cmd->width==48 && cmd->height==48) budget->caps++;
        if (cmd->src_x<0 || cmd->src_x+(int32_t)cmd->width>288 ||
            cmd->src_y<0 || cmd->src_y+(int32_t)cmd->height>384)
            budget->failure=1;
    }
    return true;
}

static int check_kind(uint32_t direction, uint32_t state)
{
    sp_view_config config;
    sp_view_emit_context ctx;
    sp_entity_view ent;
    ray_budget budget;
    unsigned i;
    memset(&config,0,sizeof(config));
    config.world_width=640;
    config.world_height=448;
    config.hud_height=32;
    config.assets.armored_asset=4;
    config.assets.armored_laser_asset=11;
    config.assets.armored_warning_asset=12;
    config.assets.color_key=0xf81f;
    memset(&ctx,0,sizeof(ctx));
    memset(&ent,0,sizeof(ent));
    memset(&budget,0,sizeof(budget));
    ctx.config=&config;
    ctx.sink=budget_sink;
    ctx.layer=3;
    ctx.run_animation=true;
    ctx.status=SP_VIEW_OK;
    ctx.tick=22;
    ctx.user=&budget;
    ent.kind=SP_ENTITY_ARMORED;
    ent.layer=3;
    ent.sprite_id=(uint16_t)direction;
    ent.animation_frame=(uint16_t)state;
    ent.x=320 * SP_GAME_FIXED_ONE;
    ent.y=210 * SP_GAME_FIXED_ONE;
    ent.width=24;
    ent.height=24;
    ent.alpha=255;
    budget.ray_asset=state<4u ? 12u : 11u;
    for (i=0; i<40u; ++i) {
        ent.handle.index=i;
        REQUIRE(sp_emit_entity(&ent,&ctx));
    }
    REQUIRE(!budget.failure);
    REQUIRE(budget.commands < 40u*16u);
    REQUIRE(budget.ray_pixels <= 40u * 27648u);
    if ((direction%2u)==0u) {
        /* Cardinal rays are narrowly cropped in the source command. */
        REQUIRE(budget.ray_pixels <= 40u*12288u);
    }
    return 0;
}
int main(void)
{
    uint32_t dir;
    for(dir=0;dir<8;dir++) {
        REQUIRE(check_kind(dir,2u)==0);
        REQUIRE(check_kind(dir,3u)==0);
        REQUIRE(check_kind(dir,4u)==0);
        REQUIRE(check_kind(dir,5u)==0);
    }
    puts("40 armored beams: bounded command count, RGB565 cropped texel-area, and 8-way state check OK");
    return 0;
}
