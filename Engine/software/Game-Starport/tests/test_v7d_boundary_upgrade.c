/* V7D integration regression: clip all 8 ray directions at both map and
 * viewport boundaries, and ensure upgrade icons and descriptions are emitted. */
#include <stdio.h>
#include <string.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include "../src/view/game_view.c"

#define CHECK(expr) do { if (!(expr)) { fprintf(stderr, "FAIL:%d %s\n", __LINE__, #expr); return 1; } } while (0)

typedef union test_storage { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } test_storage;
typedef struct capture {
    sp_render_command commands[4096];
    size_t count;
    uint32_t asset;
} capture;

static bool capture_command(const sp_render_command *command, void *userdata)
{
    capture *out=(capture*)userdata;
    if (out->count >= 4096) return false;
    out->commands[out->count++] = *command;
    return true;
}

static int check_rays(void)
{
    const int coords[8][2] = {
        {150, 4}, {297, 3}, {296, 112}, {296, 237},
        {140, 236}, {4, 235}, {3, 125}, {3, 3}
    };
    uint32_t dir, state, camera;
    for (camera = 0; camera < 2; ++camera) {
        sp_view_config config;
        sp_view_emit_context ctx;
        capture out;
        memset(&config, 0, sizeof(config));
        memset(&ctx, 0, sizeof(ctx));
        config.world_width=200;
        config.world_height=160;
        config.hud_height=32;
        config.camera_x = camera ? 85 : 0;
        config.camera_y = camera ? 65 : 0;
        config.assets.armored_laser_asset=11;
        config.assets.armored_warning_asset=12;
        config.assets.color_key=0xf81f;
        ctx.config=&config;
        ctx.map_width=300;
        ctx.map_height=240;
        ctx.sink=capture_command;
        ctx.user=&out;
        ctx.status=SP_VIEW_OK;
        ctx.tick=30;
        for (dir=0; dir<8; ++dir) {
            int32_t ex=coords[dir][0], ey=coords[dir][1];
            int32_t center_x=ex-config.camera_x;
            int32_t center_y=ey-config.camera_y+config.hud_height;
            int32_t length=sp_armored_ray_limit(ex,ey,300,240,dir);
            int32_t vx=sp_armored_ray_unit[dir][0],vy=sp_armored_ray_unit[dir][1];
            int32_t endx=ex+(int32_t)((int64_t)vx*length/1024);
            int32_t endy=ey+(int32_t)((int64_t)vy*length/1024);
            CHECK(length >= 0 && length <= SP_ARMORED_RAY_MAX_LENGTH);
            CHECK(endx >= 0 && endx < 300);
            CHECK(endy >= 0 && endy < 240);
            for (state=2; state<=5; ++state) {
                size_t i;
                memset(&out,0,sizeof(out));
                CHECK(sp_emit_armored_ray(&ctx,center_x,center_y,dir,state));
                for(i=0;i<out.count;++i) {
                    const sp_render_command *cmd=&out.commands[i];
                    int32_t world_left= -config.camera_x;
                    int32_t world_top= config.hud_height-config.camera_y;
                    int32_t minx = world_left>0 ? world_left : 0;
                    int32_t miny = world_top>config.hud_height ? world_top : config.hud_height;
                    int32_t maxx = world_left+300<config.world_width ? world_left+300:config.world_width;
                    int32_t maxy = world_top+240<config.hud_height+config.world_height ? world_top+240:config.hud_height+config.world_height;
                    CHECK(cmd->op==SP_RENDER_KEY);
                    CHECK(cmd->width>0 && cmd->height>0);
                    CHECK(cmd->dst_x>=minx && cmd->dst_y>=miny);
                    CHECK(cmd->dst_x+(int32_t)cmd->width<=maxx);
                    CHECK(cmd->dst_y+(int32_t)cmd->height<=maxy);
                    CHECK(cmd->src_x>=0 && cmd->src_x+(int32_t)cmd->width<=288);
                    CHECK(cmd->src_y>=0 && cmd->src_y+(int32_t)cmd->height<=384);
                    CHECK(cmd->width<=48 && cmd->height<=48);
                }
            }
        }
    }
    /* Larger scrolling maps stop at the walkable floor, not PNG art edges. */
    CHECK(sp_armored_ray_limit(900,400,1024,768,2u)==23); /* east wall x=923 */
    CHECK(sp_armored_ray_limit(110,400,1024,768,6u)==10); /* west wall x=100 */
    CHECK(sp_armored_ray_limit(500,120,1024,768,0u)==24); /* north wall y=96 */
    CHECK(sp_armored_ray_limit(500,660,1024,768,4u)==11); /* south wall y=671 */
    {
        static const int32_t cases[4][5] = {
            /* world x,y, camera x,y, direction */
            {915,420,480,200,2}, {112,420,0,200,6},
            {520,105,200,0,0}, {520,655,200,400,4}
        };
        uint32_t k;
        for(k=0;k<4u;++k){
            sp_view_config config;
            sp_view_emit_context ctx;
            capture out;
            size_t i;
            int32_t minx,miny,maxx,maxy;
            memset(&config,0,sizeof(config));memset(&ctx,0,sizeof(ctx));
            memset(&out,0,sizeof(out));
            config.world_width=640;config.world_height=448;config.hud_height=32;
            config.camera_x=cases[k][2];config.camera_y=cases[k][3];
            config.assets.armored_laser_asset=11;
            ctx.config=&config;ctx.map_width=1024;ctx.map_height=768;
            ctx.status=SP_VIEW_OK;ctx.sink=capture_command;ctx.user=&out;
            CHECK(sp_emit_armored_ray(&ctx,cases[k][0]-config.camera_x,
                  cases[k][1]-config.camera_y+32,(uint32_t)cases[k][4],4u));
            CHECK(out.count>0u);
            minx=100-config.camera_x; maxx=924-config.camera_x;
            miny=96-config.camera_y+32; maxy=672-config.camera_y+32;
            for(i=0;i<out.count;++i){
                const sp_render_command *c=&out.commands[i];
                CHECK(c->dst_x>=minx && c->dst_y>=miny);
                CHECK(c->dst_x+(int32_t)c->width<=maxx);
                CHECK(c->dst_y+(int32_t)c->height<=maxy);
            }
        }
    }
    return 0;
}

static int check_damage_range(void)
{
    test_storage storage;
    sp_game *game=NULL;
    sp_game_config cfg;
    sp_entity_slot *enemy, *player;
    sp_game_config_default(&cfg);
    cfg.world_width=320;
    cfg.world_height=240;
    CHECK(sp_game_init(storage.bytes, sizeof(storage.bytes), &cfg, &game)==SP_GAME_OK);
    player=&game->entities[SP_PLAYER_SLOT];
    enemy=sp_allocate_entity(game,SP_ENTITY_ARMORED);
    CHECK(enemy!=NULL);
    enemy->view.x=sp_fixed_from_int(290);
    enemy->view.y=sp_fixed_from_int(120);
    enemy->view.sprite_id=2; /* east */
    player->view.width=18;
    player->view.x=sp_fixed_from_int(319);
    player->view.y=sp_fixed_from_int(120);
    CHECK(sp_armored_laser_hits_player(game,enemy,player));
    player->view.x=sp_fixed_from_int(340);
    CHECK(!sp_armored_laser_hits_player(game,enemy,player));
    enemy->view.sprite_id=0; /* north */
    enemy->view.x=sp_fixed_from_int(60);
    enemy->view.y=sp_fixed_from_int(2);
    player->view.x=sp_fixed_from_int(60);
    player->view.y=sp_fixed_from_int(-15);
    CHECK(!sp_armored_laser_hits_player(game,enemy,player));
    return 0;
}

static int check_ui(void)
{
    test_storage storage;
    sp_game *game=NULL;
    sp_game_config cfg;
    sp_game_snapshot snapshot;
    sp_view_config config;
    sp_view_emit_context ctx;
    capture out;
    size_t i;
    int seen_left=0,seen_middle=0,seen_right=0,icon_pixels=0;
    sp_game_config_default(&cfg);
    CHECK(sp_game_init(storage.bytes,sizeof(storage.bytes),&cfg,&game)==SP_GAME_OK);
    game->player_level=2;
    sp_prepare_upgrade_options(game);
    CHECK(game->phase==SP_GAME_PHASE_UPGRADE);
    CHECK(game->upgrade_count==3);
    CHECK(sp_game_get_snapshot(game,&snapshot)==SP_GAME_OK);
    memset(&config,0,sizeof(config));
    memset(&ctx,0,sizeof(ctx));
    memset(&out,0,sizeof(out));
    config.assets.ui_components_asset=1; config.assets.upgrade_relic_asset=2;
    config.framebuffer_width=960;config.framebuffer_height=540;config.world_width=960;config.world_height=476;config.hud_height=64;
    ctx.config=&config;
    ctx.user=&out;
    ctx.sink=capture_command;
    ctx.status=SP_VIEW_OK;
    CHECK(sp_emit_upgrade(&ctx,game,&snapshot));
    CHECK(out.count > 30 && out.count < 300);
    for(i=0;i<out.count;++i){
        const sp_render_command *c=&out.commands[i];
        CHECK(c->dst_x>=40 && c->dst_x+(int32_t)c->width<=920);
        CHECK(c->dst_y>=80 && c->dst_y+(int32_t)c->height<=504);
        if(c->src_asset_id==2 && c->op==SP_RENDER_KEY && c->width==64u){
            CHECK(c->width==64 && c->height==64 && (c->dst_y==220 || c->dst_y==224));
            ++icon_pixels;
            if(c->dst_x==184)seen_left=1;
            if(c->dst_x==448)seen_middle=1;
            if(c->dst_x==712)seen_right=1;
        }
    }
    CHECK(icon_pixels==3);
    CHECK(seen_left && seen_middle && seen_right);
    for(i=1;i<=8;++i){
        CHECK(strlen(sp_upgrade_label((uint16_t)i))>=7u);
        CHECK(strlen(sp_upgrade_hint_top((uint16_t)i))>0u);
        CHECK(strlen(sp_upgrade_hint_bottom((uint16_t)i))>0u);
        CHECK(strlen(sp_upgrade_hint_top((uint16_t)i))<=54u);
        CHECK(strlen(sp_upgrade_hint_bottom((uint16_t)i))<=54u);
    }
    return 0;
}
int main(void)
{
    CHECK(check_rays()==0);
    CHECK(check_damage_range()==0);
    CHECK(check_ui()==0);
    puts("V7D eight-way boundary clipping, collision alignment and icon cards OK");
    return 0;
}
