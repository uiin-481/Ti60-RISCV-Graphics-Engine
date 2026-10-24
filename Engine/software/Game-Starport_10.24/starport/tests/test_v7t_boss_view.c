/* Actual C view region/laser command validation + RGB565 boss sprite render. */
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include "../src/view/game_view.c"
#include "../platform/pc/boss_aegis.h"
#define CHECK(x) do{if(!(x)){fprintf(stderr,"boss view %d: %s\n",__LINE__,#x);return 1;}}while(0)
static sp_render_command commands[64];
static unsigned count;
static bool capture(const sp_render_command *c,void *u) {
    (void)u; if(count>=64u)return false;commands[count++]=*c;return true;
}
static int emit_boss(int stage, int state) {
    sp_view_config cfg;
    sp_view_emit_context ctx;
    sp_entity_view boss;
    unsigned i, matched=0u, filled=0u;
    memset(&cfg,0,sizeof(cfg));
    memset(&ctx,0,sizeof(ctx));
    memset(&boss,0,sizeof(boss));
    cfg.world_width=640;cfg.world_height=416;cfg.hud_height=64;
    cfg.assets.boss_asset=3;cfg.assets.color_key=0xf81fu;
    ctx.config=&cfg;ctx.layer=3;ctx.sink=capture;ctx.status=SP_VIEW_OK;
    ctx.tick=24;ctx.run_animation=true;
    boss.kind=SP_ENTITY_BOSS;boss.layer=3;
    boss.width=boss.height=96;
    boss.x=320*SP_GAME_FIXED_ONE;boss.y=130*SP_GAME_FIXED_ONE;
    boss.alpha=255;boss.animation_frame=2;boss.reserved=(uint16_t)(stage | ((uint16_t)state << 8));
    boss.sprite_id=(uint16_t)state;
    count=0u;
    CHECK(sp_emit_entity(&boss,&ctx));
    for(i=0;i<count;++i){
        const sp_render_command *c=&commands[i];
        if(c->src_asset_id==3u&&(c->op==SP_RENDER_KEY||c->op==SP_RENDER_ALPHA)){
            CHECK(c->src_x==192&&c->src_y==state*96);
            CHECK(c->width==96u&&c->height==96u);
            CHECK(c->dst_x==272&&c->dst_y==146);
            matched++;
        }
        if(c->op==SP_RENDER_FILL)filled++;
    }
    CHECK(matched==1u);
    if(state==1||state==2)CHECK(filled>=1u);
    if(stage==3&&(state==1||state==2))CHECK(filled>=2u);
    return 0;
}

static int emit_boss_bullet_24px(void) {
    sp_view_config cfg;
    sp_view_emit_context ctx;
    sp_entity_view bullet;
    memset(&cfg,0,sizeof(cfg));
    memset(&ctx,0,sizeof(ctx));
    memset(&bullet,0,sizeof(bullet));
    cfg.world_width=640;cfg.world_height=416;cfg.hud_height=64;
    cfg.assets.boss_bullet_asset=5u;cfg.assets.color_key=0xf81fu;
    ctx.config=&cfg;ctx.layer=3;ctx.sink=capture;ctx.status=SP_VIEW_OK;
    ctx.tick=5;ctx.run_animation=true;
    bullet.kind=SP_ENTITY_BOSS_BULLET;bullet.layer=3;bullet.sprite_id=2u;
    bullet.handle.index=0u;bullet.x=200*SP_GAME_FIXED_ONE;bullet.y=210*SP_GAME_FIXED_ONE;
    count=0u;
    CHECK(sp_emit_entity(&bullet,&ctx));
    CHECK(count==1u);
    CHECK(commands[0].op==SP_RENDER_KEY&&commands[0].src_asset_id==5u);
    CHECK(commands[0].src_x==120&&commands[0].src_y==0);
    CHECK(commands[0].dst_x==188&&commands[0].dst_y==262);
    CHECK(commands[0].width==24u&&commands[0].height==24u);
    return 0;
}

int main(void){
    uint8_t fb[192*96*2u]={0};
    sp_texture textures[4];
    sp_asset_registry registry={textures,4u};
    sp_surface surface={fb,192u,96u,192u*2u,sizeof(fb)};
    sp_render_command cmd;
    sp_render_list list;
    unsigned i;
    CHECK(emit_boss_bullet_24px()==0);
    CHECK(emit_boss(1,0)==0);
    CHECK(emit_boss(1,1)==0);
    CHECK(emit_boss(3,1)==0);
    CHECK(emit_boss(3,2)==0);
    CHECK(emit_boss(3,3)==0);
    CHECK(emit_boss(3,4)==0);
    CHECK(emit_boss(3,5)==0);
    memset(textures,0,sizeof(textures));
    textures[3]=(sp_texture){sp_boss_aegis_actions,768u,1152u,768u*2u,sizeof(sp_boss_aegis_actions)};
    CHECK(sp_render_list_init(&list,&cmd,1u)==SP_RENDER_OK);
    memset(&cmd,0,sizeof(cmd));cmd.op=SP_RENDER_KEY;cmd.src_asset_id=3u;
    cmd.color_key=0xf81fu;cmd.src_x=0;cmd.src_y=0;cmd.dst_x=48;cmd.dst_y=0;
    cmd.width=cmd.height=96u;
    CHECK(sp_render_list_append(&list,&cmd)==SP_RENDER_OK);
    CHECK(sp_sw_execute(&surface,&registry,&list)==SP_RENDER_OK);
    for(i=0;i<sizeof(fb);++i)if(fb[i]!=0)break;
    CHECK(i<sizeof(fb));
    puts("V7T boss frame bounds, 24px boss bullet, warning beam, actual RGB565 draw: PASS");
    return 0;
}
