/* 使用真实资源包检查四类弹丸的八方向裁剪与软件渲染。 */
#include "sp/assets.h"
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include "../src/view/game_view.c"
#include <stdio.h>
#include <stdlib.h>
#define CHECK(x) do { if(!(x)){fprintf(stderr,"DIRECTION FAIL %d: %s\n",__LINE__,#x);return 1;} } while(0)
static unsigned char pack[SP_ASSET_PACK_CAPACITY],pixels[SP_ASSET_TEXTURE_CAPACITY],fb[960*540*2];
static sp_texture textures[SP_ASSET_COUNT];
static sp_render_command commands[32];
static bool append(const sp_render_command *c,void *user){return sp_render_list_append(user,c)==SP_RENDER_OK;}
int main(void)
{
    FILE *f=fopen(SP_TEST_ASSET_PACK,"rb");CHECK(f);size_t size=fread(pack,1,sizeof(pack),f);fclose(f);
    CHECK(!sp_assets_load(pack,size,pixels,sizeof(pixels),textures));
    sp_view_config cfg={0};cfg.world_width=960;cfg.world_height=476;cfg.hud_height=64;
    cfg.framebuffer_width=960;cfg.framebuffer_height=540;cfg.assets.color_key=SP_COLOR_KEY;
    cfg.assets.bolt_asset=ASSET_BOLT;cfg.assets.bolt_pierce_asset=ASSET_BOLT_PIERCE;
    cfg.assets.bolt_blast_asset=ASSET_BOLT_BLAST;cfg.assets.divine_feather_asset=ASSET_DIVINE_FEATHER;
    const int v[8][2]={{8,0},{6,6},{0,8},{-6,6},{-8,0},{-6,-6},{0,-8},{6,-6}};
    const unsigned kinds[4]={SP_BOLT_NORMAL,SP_BOLT_PIERCE,SP_BOLT_BLAST,SP_SPRITE_DIVINE_FEATHER};
    for(unsigned k=0;k<4;++k)for(unsigned d=0;d<8;++d)for(unsigned frame=0;frame<6;++frame){
        sp_render_list list;CHECK(!sp_render_list_init(&list,commands,32));
        sp_view_emit_context ctx={0};ctx.config=&cfg;ctx.sink=append;ctx.user=&list;ctx.layer=5;ctx.tick=frame*3;
        sp_entity_view view={0};view.kind=SP_ENTITY_BOLT;view.layer=5;view.alpha=255;view.sprite_id=(uint16_t)kinds[k];
        view.x=480*SP_GAME_FIXED_ONE;view.y=240*SP_GAME_FIXED_ONE;view.vx=v[d][0]*SP_GAME_FIXED_ONE;view.vy=v[d][1]*SP_GAME_FIXED_ONE;
        CHECK(sp_emit_entity(&view,&ctx));CHECK(list.count==1);
        const sp_render_command *cmd=&commands[0];unsigned side=(k==1 || k==2)?36:24;
        CHECK(cmd->width==side && cmd->height==side && cmd->src_x==(int32_t)(frame*side));
        CHECK(cmd->src_y==(int32_t)(d*side));CHECK(cmd->flags==0 && cmd->op==SP_RENDER_KEY);
        CHECK(cmd->src_x+(int32_t)side<=(int32_t)textures[cmd->src_asset_id].width);
        CHECK(cmd->src_y+(int32_t)side<=(int32_t)textures[cmd->src_asset_id].height);
        memset(fb,0,sizeof(fb));sp_surface surface={fb,960,540,1920,sizeof(fb)};sp_asset_registry registry={textures,SP_ASSET_COUNT};
        CHECK(!sp_sw_execute(&surface,&registry,&list));unsigned changed=0;
        for(size_t i=0;i<sizeof(fb);++i)changed+=fb[i]!=0;CHECK(changed>8);
    }
    /* 从实际核心发射，防止形状初始化覆盖了武器模式，导致三种武器全画成普通弹。 */
    static SP_ALIGNAS_16 unsigned char game_memory[512*1024];
    sp_game_config gc;sp_game *game;sp_input in={0};uint16_t added;
    sp_game_config_default(&gc);CHECK(!sp_game_init(game_memory,sizeof(game_memory),&gc,&game));
    in.pressed=SP_INPUT_CONFIRM;CHECK(!sp_game_update(game,&in));in.pressed=0;
    CHECK(!sp_game_debug_spawn_enemies(game,SP_ENTITY_CHASER,1,&added));CHECK(added==1);
    for(unsigned i=1;i<game->entity_limit;++i)if(sp_slot_kind(game,i)==SP_ENTITY_CHASER){
        game->entities[i].view.x=game->entities[0].view.x+100*SP_GAME_FIXED_ONE;
        game->entities[i].view.y=game->entities[0].view.y;game->entities[i].view.hp=1000;
    }
    const unsigned expected_assets[3]={ASSET_BOLT,ASSET_BOLT_PIERCE,ASSET_BOLT_BLAST};
    for(unsigned mode=0;mode<3;++mode){
        for(unsigned i=1;i<game->entity_limit;++i)if(sp_slot_kind(game,i)==SP_ENTITY_BOLT)sp_mark_destroy(game,&game->entities[i]);
        sp_flush_destroyed(game);game->bolt_mode=(uint8_t)mode;game->fire_cooldown=0;
        CHECK(!sp_game_update(game,&in));const sp_entity_view *shot=NULL;
        for(unsigned i=1;i<game->entity_limit;++i)if(sp_slot_kind(game,i)==SP_ENTITY_BOLT && game->entities[i].view.sprite_id<3)shot=&game->entities[i].view;
        CHECK(shot && shot->sprite_id==mode);
        sp_render_list list;CHECK(!sp_render_list_init(&list,commands,32));sp_view_emit_context ctx={0};
        ctx.config=&cfg;ctx.sink=append;ctx.user=&list;ctx.layer=shot->layer;
        CHECK(sp_emit_entity(shot,&ctx));CHECK(list.count==1 && commands[0].src_asset_id==expected_assets[mode]);
    }
    puts("DIRECTION: 4 assets x 8 directions x 6 frames, native hardware commands PASS");return 0;
}
