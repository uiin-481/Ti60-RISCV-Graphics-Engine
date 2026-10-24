/* 32px silver-haired player: six visual states x four directions.
 * Test the real C view command builder and the real RGB565 software renderer. */
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include "../src/view/game_view.c"
#include "../platform/pc/player_anim.h"
#define CHECK(x) do { if(!(x)) {fprintf(stderr,"player view %d: %s\n",__LINE__,#x);return 1;} }while(0)
static sp_render_command commands[24];
static unsigned count;
static bool sink(const sp_render_command *c, void *user){(void)user;if(count>=24u)return false;commands[count++]=*c;return true;}
static int emit(uint32_t dir,uint32_t mode,uint32_t age,int32_t *sx,int32_t *sy){
    sp_view_config config;
    sp_view_emit_context ctx;
    sp_entity_view view;
    unsigned i;
    memset(&config,0,sizeof(config));
    memset(&ctx,0,sizeof(ctx));
    memset(&view,0,sizeof(view));
    config.world_width=640u;config.world_height=416u;
    config.hud_height=64u;
    config.assets.color_key=0xf81fu;
    config.assets.player_asset=1u;
    config.title_animation_tick=age;
    ctx.config=&config;
    ctx.sink=sink;
    ctx.tick=age;
    ctx.run_animation=true;
    ctx.layer=5u;
    ctx.status=SP_VIEW_OK;
    view.kind=SP_ENTITY_PLAYER;
    view.layer=5u;
    view.width=view.height=18u;
    view.x=view.y=200*SP_GAME_FIXED_ONE;
    view.sprite_id=(uint16_t)dir;
    view.max_hp=view.hp=100u;
    view.alpha=255u;
    switch(mode){
    case 0: break;
    case 1:view.vx=SP_GAME_FIXED_ONE*3;break;
    case 2:view.vx=SP_GAME_FIXED_ONE*5;break;
    case 3:view.reserved=8u;break;
    case 4:view.flags=SP_ENTITY_HIT_FLASH;view.animation_frame=
        (uint16_t)(dir==0u?SP_PLAYER_HURT_DOWN:dir==1u?SP_PLAYER_HURT_UP:
                   dir==2u?SP_PLAYER_HURT_LEFT:SP_PLAYER_HURT_RIGHT);break;
    case 5:view.flags=SP_ENTITY_DYING;view.alpha=96u;break;
    }
    count=0u;
    CHECK(sp_emit_entity(&view,&ctx));
    for(i=0;i<count;++i) if(commands[i].src_asset_id==1u){
        const sp_render_command *c=&commands[i];
        CHECK(c->width==32u&&c->height==32u);
        CHECK(c->src_x>=0&&c->src_x+32<=192);
        CHECK(c->src_y>=0&&c->src_y+32<=768);
        CHECK(c->color_key==UINT16_C(0xf81f));
        *sx=c->src_x;*sy=c->src_y;
        return 0;
    }
    CHECK(0); return 1;
}
int main(int argc,char **argv){
    unsigned mode,dir;
    int32_t sx,sy;
    uint8_t frame_pixels[192u*768u*2u];
    sp_texture texture[2];
    sp_asset_registry registry={texture,2u};
    sp_surface surface={frame_pixels,192u,768u,192u*2u,sizeof(frame_pixels)};
    sp_render_list list;
    sp_render_command draw[24];
    unsigned i;
    CHECK(sp_render_list_init(&list,draw,24u)==SP_RENDER_OK);
    texture[1]=(sp_texture){sp_player_anim_rgb565,SP_PLAYER_ANIM_WIDTH,
      SP_PLAYER_ANIM_HEIGHT,SP_PLAYER_ANIM_WIDTH*2u,sizeof(sp_player_anim_rgb565)};
    for(mode=0;mode<6u;++mode) for(dir=0;dir<4u;++dir){
        unsigned maxframe=mode==0u||mode==5u?4u:mode==4u?3u:6u;
        for(i=0;i<maxframe;++i){
            int32_t tick=(int32_t)(i*(mode==0u?22u:mode==1u?6u:mode==2u?4u:mode==4u?4u:8u));
            CHECK(emit(dir,mode,(uint32_t)tick,&sx,&sy)==0);
            CHECK(sy==(int32_t)((mode*4u+dir)*32u));
            if(mode!=3u)CHECK(sx==(int32_t)(i*32u));
        }
    }
    /* One known frame from every mode/direction drawn into a native-sized montage. */
    for(i=0u;i<sizeof(frame_pixels);i+=2u){frame_pixels[i]=0x00u;frame_pixels[i+1u]=0x10u;}
    for(mode=0;mode<6u;++mode)for(dir=0;dir<4u;++dir){
        unsigned frame;
        unsigned maxframe=mode==4u?3u:(mode==0u||mode==5u?4u:6u);
        for(frame=0u;frame<maxframe;++frame){
            sp_render_command c;
            memset(&c,0,sizeof(c));
            c.op=SP_RENDER_KEY;
            c.src_asset_id=1u;
            c.src_x=(int32_t)(frame*32u);
            c.src_y=(int32_t)((mode*4u+dir)*32u);
            c.dst_x=(int32_t)(frame*32u);
            c.dst_y=(int32_t)((mode*4u+dir)*32u);
            c.width=c.height=32u;
            c.color_key=0xf81fu;
            CHECK(sp_render_list_init(&list,draw,24u)==SP_RENDER_OK);
            CHECK(sp_render_list_append(&list,&c)==SP_RENDER_OK);
            CHECK(sp_sw_execute(&surface,&registry,&list)==SP_RENDER_OK);
        }
    }
    if(argc>1){
        FILE *out=fopen(argv[1],"wb");
        unsigned j;
        CHECK(out!=NULL);
        fprintf(out,"P6\n192 768\n255\n");
        for(j=0;j<192u*768u;++j){
            uint16_t color=(uint16_t)(frame_pixels[j*2u]|((uint16_t)frame_pixels[j*2u+1u]<<8));
            uint8_t rgb[3]={(uint8_t)(((color>>11)&31u)*255u/31u),
                (uint8_t)(((color>>5)&63u)*255u/63u),
                (uint8_t)((color&31u)*255u/31u)};
            fwrite(rgb,1,3,out);
        }
        fclose(out);
    }
    puts("V7S player RGB565 6 actions x 4 directions, source bounds/render: OK");
    return 0;
}
