/* 实际四层晦蚀图集、16px 方向弹、激光指示与软件像素渲染。 */
#include <stdio.h>
#include <string.h>
#include "sp/assets.h"
#include "../src/view/game_view.c"
#include "../src/view/assets_config.c"
#define CHECK(x) do{if(!(x)){fprintf(stderr,"HUISHI VIEW %d: %s\n",__LINE__,#x);return 1;}}while(0)
static unsigned char pack[SP_ASSET_PACK_CAPACITY],decoded[SP_ASSET_TEXTURE_CAPACITY],fb[960*540*2];
static sp_texture textures[SP_ASSET_COUNT];static sp_render_command commands[128];static sp_render_list list;
static bool capture(const sp_render_command *c,void *u){return sp_render_list_append(u,c)==SP_RENDER_OK;}
int main(void){
 FILE*f=fopen(SP_TEST_ASSET_PACK,"rb");CHECK(f);size_t size=fread(pack,1,sizeof(pack),f);fclose(f);
 CHECK(!sp_assets_load(pack,size,decoded,sizeof(decoded),textures));
 sp_view_config cfg=sp_view_defaults();sp_view_emit_context ctx={0};
 ctx.config=&cfg;ctx.layer=3;ctx.sink=capture;ctx.user=&list;ctx.run_animation=true;
 sp_surface surface={fb,960,540,1920,sizeof(fb)};sp_asset_registry registry={textures,SP_ASSET_COUNT};
 unsigned all_layers=0;
 for(unsigned state=0;state<8;++state)for(unsigned frame=0;frame<16;++frame){
  sp_entity_view boss={0};boss.kind=SP_ENTITY_BOSS;boss.layer=3;boss.width=boss.height=96;
  boss.x=480*SP_GAME_FIXED_ONE;boss.y=210*SP_GAME_FIXED_ONE;boss.alpha=255;
  boss.animation_frame=(uint16_t)(state==7?1+frame%7:frame%8);
  boss.reserved=(uint16_t)(3u|(state<<8));boss.sprite_id=(uint16_t)state;ctx.tick=frame*3;
  sp_game_snapshot sn={0};sn.boss_visual_clock_valid=1;sn.tick=ctx.tick;sn.boss_death_elapsed=frame*3;
  ctx.snapshot=state==5?&sn:NULL;
  CHECK(!sp_render_list_init(&list,commands,128));CHECK(sp_emit_entity(&boss,&ctx));
  CHECK(list.count>=1 && list.count<=128);unsigned seen=0,alpha=0,patches=0;
  for(size_t i=0;i<list.count;++i){const sp_render_command*c=&commands[i];
   if(c->op==SP_RENDER_FILL)continue;
   CHECK(c->op==SP_RENDER_KEY || c->op==SP_RENDER_ALPHA);alpha+=c->op==SP_RENDER_ALPHA;
   if(c->src_asset_id==ASSET_BOSS || c->src_asset_id==ASSET_R4_MIST || c->src_asset_id==ASSET_R4_ARCS || c->src_asset_id==ASSET_R4_GLOW)++patches;
   CHECK(c->src_x>=0 && c->src_y>=0);
   CHECK(c->src_x+(int32_t)c->width<=(int32_t)textures[c->src_asset_id].width);
   CHECK(c->src_y+(int32_t)c->height<=(int32_t)textures[c->src_asset_id].height);
   if(c->src_asset_id==ASSET_BOSS)seen|=1;
   if(c->src_asset_id==ASSET_R4_MIST)seen|=2;
   if(c->src_asset_id==ASSET_R4_ARCS)seen|=4;
   if(c->src_asset_id==ASSET_R4_GLOW)seen|=8;
  }
  all_layers|=seen;CHECK(alpha>0 && patches>=1 && patches<=6);
  if(state==5 && frame>=14)CHECK(!(seen&1u));else CHECK(seen&1u);memset(fb,0,sizeof(fb));CHECK(!sp_sw_execute(&surface,&registry,&list));
 }
 ctx.snapshot=NULL;CHECK(all_layers==15u);
 for(unsigned type=0;type<4;++type)for(unsigned d=0;d<8;++d){
  const int v[8][2]={{8,0},{6,6},{0,8},{-6,6},{-8,0},{-6,-6},{0,-8},{6,-6}};
  sp_entity_view bullet={0};bullet.kind=SP_ENTITY_BOSS_BULLET;bullet.layer=3;bullet.sprite_id=(uint16_t)type;
  bullet.x=200*SP_GAME_FIXED_ONE;bullet.y=210*SP_GAME_FIXED_ONE;
  bullet.vx=v[d][0]*SP_GAME_FIXED_ONE;bullet.vy=v[d][1]*SP_GAME_FIXED_ONE;ctx.tick=5;
  CHECK(!sp_render_list_init(&list,commands,128));CHECK(sp_emit_entity(&bullet,&ctx));CHECK(list.count==1);
  CHECK(commands[0].op==SP_RENDER_KEY && commands[0].src_asset_id==ASSET_BOSS_BULLETS);
  CHECK(commands[0].src_x==(int32_t)((2*d+1)*16) && commands[0].src_y==(int32_t)(type*16));
  CHECK(commands[0].width==16 && commands[0].height==16);
  CHECK(commands[0].dst_x==192 && commands[0].dst_y==266);
  CHECK(!sp_sw_execute(&surface,&registry,&list));
 }
 puts("HUISHI VIEW: 8 poses x 16 frames, 4 layers <=6 patches, alpha and 32 directional bullet cases PASS");return 0;
}
