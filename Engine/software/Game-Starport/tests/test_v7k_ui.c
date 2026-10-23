/* Native V7J UI regression and optional renderer-accurate PPM preview.
 * The implementation files are included to validate internal view commands
 * without exposing UI-only entry points in the production core ABI. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include "../src/view/game_view.c"
#include "../platform/pc/ui_art.h"
#include "font_fixture.h"

#define CHECK(x) do { if (!(x)) { fprintf(stderr, "UI test failed at line %d: %s\n", __LINE__, #x); return 1; } } while(0)
#define UI_W 960
#define UI_H 540
#define MAX_UI_COMMANDS 8192

typedef union ui_game_storage { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } ui_game_storage;
static ui_game_storage mem;
static sp_render_command buf[MAX_UI_COMMANDS];
static uint8_t pixels[UI_W * UI_H * 2];
static sp_texture textures[3];

static bool send_command(const sp_render_command *command, void *userdata)
{
    return sp_render_list_append((sp_render_list *)userdata, command) == SP_RENDER_OK;
}
static uint16_t rgb565(int r, int g, int b)
{
    return (uint16_t)((((unsigned)r >> 3) << 11) | (((unsigned)g >> 2) << 5) | ((unsigned)b >> 3));
}
static void demo_background(void)
{
    unsigned x, y;
    for (y = 0; y < UI_H; ++y) for (x = 0; x < UI_W; ++x) {
        uint16_t c;
        unsigned v = (unsigned)(y >= 64u ? (y - 64u)/24u : 0u);
        c = rgb565(18 + (int)v/3, 31 + (int)v/3, 44 + (int)v/2);
        if (x % 48u == 0u || (y >= 64u && (y - 64u) % 48u == 0u)) c=rgb565(27,43,57);
        pixels[(y * UI_W + x) * 2] = (uint8_t)(c & 255u);
        pixels[(y * UI_W + x) * 2 + 1] = (uint8_t)(c >> 8);
    }
}
static int save_ppm(const char *path)
{
    FILE *fp=fopen(path,"wb");
    unsigned x,y;
    if (!fp) return 0;
    fprintf(fp,"P6\n%d %d\n255\n", UI_W, UI_H);
    for(y=0;y<UI_H;++y)for(x=0;x<UI_W;++x){
        uint16_t c=(uint16_t)((uint16_t)pixels[(y*UI_W+x)*2] |
                              ((uint16_t)pixels[(y*UI_W+x)*2+1]<<8));
        unsigned char b[3]={(unsigned char)(((c>>11)&31u)*255u/31u),
                            (unsigned char)(((c>>5)&63u)*255u/63u),
                            (unsigned char)((c&31u)*255u/31u)};
        fwrite(b,1,3,fp);
    }
    fclose(fp);
    return 1;
}
int main(int argc, char **argv)
{
    sp_game *game=NULL;
    sp_game_config game_config;
    sp_game_snapshot snap;
    sp_view_config cfg;
    sp_view_emit_context ctx;
    sp_render_list list;
    sp_surface surface={pixels,UI_W,UI_H,UI_W*2u,sizeof(pixels)};
    sp_asset_registry registry={textures,3u};
    size_t i, icon_commands=0u;
    uint8_t found_icon[3]={0,0,0};
    size_t command_count;
    sp_game_config_default(&game_config);
    CHECK(sp_game_init(mem.bytes,sizeof(mem.bytes),&game_config,&game)==SP_GAME_OK);
    game->player_level=3;
    sp_prepare_upgrade_options(game);
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.phase==SP_GAME_PHASE_UPGRADE);
    snap.selected_upgrade=1u;
    snap.player_hp=70u; snap.player_max_hp=100u;
    snap.experience=32u; snap.experience_to_next=100u;
    snap.score=12345u;
    snap.burst_cooldown_total=180u; snap.burst_cooldown=90u;
    memset(&cfg,0,sizeof(cfg));
    cfg.framebuffer_width=UI_W; cfg.framebuffer_height=UI_H;
    cfg.world_width=UI_W; cfg.world_height=476u; cfg.hud_height=64u;
    cfg.assets.ui_components_asset=1u;
    cfg.assets.upgrade_icon_asset=2u;
    cfg.assets.color_key=0xf81fu;
    CHECK(sp_test_load_font(&textures[0]));
    textures[1]=(sp_texture){sp_ui_components,SP_UI_COMPONENTS_WIDTH,SP_UI_COMPONENTS_HEIGHT,
                             SP_UI_COMPONENTS_WIDTH*2u,sizeof(sp_ui_components)};
    textures[2]=(sp_texture){sp_ui_upgrade_icons,SP_UI_UPGRADE_ICONS_WIDTH,SP_UI_UPGRADE_ICONS_HEIGHT,
                             SP_UI_UPGRADE_ICONS_WIDTH*2u,sizeof(sp_ui_upgrade_icons)};
    CHECK(sp_render_list_init(&list,buf,MAX_UI_COMMANDS)==SP_RENDER_OK);
    memset(&ctx,0,sizeof(ctx));
    ctx.config=&cfg; ctx.sink=send_command; ctx.user=&list; ctx.status=SP_VIEW_OK;
    CHECK(sp_emit_hud(&ctx,&snap));
    CHECK(sp_emit_upgrade(&ctx,game,&snap));
    command_count=list.count;
    CHECK(command_count < 4000u);  /* maximum during three-choice UI */
    for(i=0u;i<list.count;++i){
        const sp_render_command *c=&list.commands[i];
        if (c->src_asset_id==2u && c->op==SP_RENDER_COPY){
            ++icon_commands;
            CHECK(c->width==48u && c->height==48u);
            CHECK(c->src_x % 48==0 && c->src_y % 48==0);
            CHECK(c->src_x>=0 && c->src_x < 192 && c->src_y>=0 && c->src_y < 240);
            CHECK(c->dst_x==176 || c->dst_x==456 || c->dst_x==736);
            if (c->dst_x==176) found_icon[0]=1u;
            if (c->dst_x==456) found_icon[1]=1u;
            if (c->dst_x==736) found_icon[2]=1u;
        }
        if(c->op==SP_RENDER_COPY){
            CHECK(c->dst_x>=0 && c->dst_y>=0);
            CHECK(c->dst_x+(int32_t)c->width<=UI_W);
            CHECK(c->dst_y+(int32_t)c->height<=UI_H);
        }
    }
    CHECK(icon_commands==3u && found_icon[0] && found_icon[1] && found_icon[2]);
    {
        unsigned evo=0u;
        for(i=0u;i<list.count;++i)
            if(list.commands[i].src_asset_id==2u &&
                list.commands[i].src_y>=96 && list.commands[i].op==SP_RENDER_COPY) ++evo;
        CHECK(evo>=2u); /* Lv3 must show both weapon evolution routes */
    }
    demo_background();
    CHECK(sp_sw_execute(&surface,&registry,&list)==SP_RENDER_OK);
    if(argc>1) CHECK(save_ppm(argv[1]));
    printf("V7K evolution UI: 3 icons 48x48, aligned cards, %zu commands, render OK\n",command_count);
    return 0;
}
