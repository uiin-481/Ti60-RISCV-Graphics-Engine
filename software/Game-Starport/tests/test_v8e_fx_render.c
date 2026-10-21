/* V8E: Validate axis-correct source frames, edge clipping, dash directions,
 * and run the actual RGB565 software renderer. No Windows API required. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "../src/view/game_view.c"
#include "../platform/pc/boss_laser_fx.h"
#include "../platform/pc/player_dash_fx.h"
#define CK(e) do { if (!(e)) {fprintf(stderr,"V8E FAILED line %d: %s\n",__LINE__,#e);return 1;} }while(0)
static sp_render_command cmds[1024];
static size_t count;
static int cap(const sp_render_command *c,void *u){(void)u;if(count>=1024u)return 0;cmds[count++]=*c;return 1;}
static bool sink(const sp_render_command *c,void *u){return cap(c,u)!=0;}
static sp_view_config cfg;
static sp_view_emit_context ctx;
static uint8_t framebuffer[640u*480u*2u];
static sp_texture textures[5];
static int check_sources(void) {
    size_t i;
    for(i=0;i<count;i++) {
        const sp_render_command *c=&cmds[i];
        CK(c->width && c->height);
        if(c->op==SP_RENDER_KEY){
            uint32_t w=(c->src_asset_id==2)?256u:384u;
            uint32_t h=(c->src_asset_id==2)?288u:256u;
            CK(c->src_x>=0 && c->src_y>=0);
            CK((uint32_t)c->src_x+c->width<=w);
            CK((uint32_t)c->src_y+c->height<=h);
            /* No source rectangle may straddle a 32px laser or 64px dash cell. */
            CK((uint32_t)(c->src_x%((c->src_asset_id==2)?32:64))+c->width<=((c->src_asset_id==2)?32u:64u));
            CK((uint32_t)(c->src_y%((c->src_asset_id==2)?32:64))+c->height<=((c->src_asset_id==2)?32u:64u));
            CK(c->dst_x>=0 && c->dst_x+(int32_t)c->width<=640);
            CK(c->dst_y>=64 && c->dst_y+(int32_t)c->height<=480);
        }
    }
    return 0;
}
static int test_beam(int vertical,int rear,int warning) {
    size_t i; int body=0, flare=0, warn=0, flip=0;
    count=0;
    if(vertical) CK(sp_emit_boss_laser_vertical(&ctx,320,260,
                            rear?64:260,rear?260:480,warning,true,rear!=0));
    else CK(sp_emit_boss_laser_horizontal(&ctx,320,260,0,640,warning,true));
    CK(check_sources()==0);
    for(i=0;i<count;i++) {
        const sp_render_command *c=&cmds[i];
        if(c->op!=SP_RENDER_KEY || c->src_asset_id!=2u)continue;
        if(c->src_y/32==(vertical?2:5))body++;
        if(c->src_y/32==(vertical?(rear?8:3):6))flare++;
        if(c->src_y/32==0)warn++;
        if(!vertical && c->src_y/32==7)flip++;
    }
    if(warning) CK(warn>0);
    else {CK(body>3);CK(flare>0);if(!vertical)CK(flip>0);}
    return 0;
}
static int test_dash(uint8_t direction,int row) {
    sp_game_snapshot snap;
    size_t i; int matched=0;
    memset(&snap,0,sizeof(snap));
    snap.dash_fx_ticks=11u;snap.dash_fx_dir=direction;
    snap.dash_fx_from_x=300*SP_GAME_FIXED_ONE;snap.dash_fx_from_y=270*SP_GAME_FIXED_ONE;
    snap.dash_fx_to_x=350*SP_GAME_FIXED_ONE;snap.dash_fx_to_y=270*SP_GAME_FIXED_ONE;
    count=0;CK(sp_emit_player_dash_fx(&ctx,&snap));CK(check_sources()==0);
    for(i=0;i<count;i++)if(cmds[i].src_asset_id==3u && cmds[i].op==SP_RENDER_KEY){
        CK(cmds[i].src_y/64==row);matched++;
    }
    CK(matched==2);
    return 0;
}
static int draw_ppm(const char *path) {
    sp_surface surface={framebuffer,640u,480u,1280u,sizeof(framebuffer)};
    sp_asset_registry assets={textures,5u};
    sp_render_list commands;
    FILE *fp;
    unsigned x,y;
    size_t i;
    memset(framebuffer,0,sizeof(framebuffer));
    CK(sp_render_list_init(&commands,cmds,1024u)==SP_RENDER_OK);
    count=0;
    CK(sp_emit_fill(&ctx,0,64,640,416,UINT16_C(0x0863)));
    CK(sp_emit_boss_laser_horizontal(&ctx,320,240,0,640,false,true));
    CK(sp_emit_boss_laser_vertical(&ctx,440,260,260,480,false,true,false));
    {
        sp_game_snapshot dash;
        memset(&dash,0,sizeof(dash));
        dash.dash_fx_ticks=6u;
        dash.dash_fx_dir=3u; /* rightward blink */
        dash.dash_fx_from_x=210*SP_GAME_FIXED_ONE;
        dash.dash_fx_to_x=280*SP_GAME_FIXED_ONE;
        dash.dash_fx_from_y=dash.dash_fx_to_y=350*SP_GAME_FIXED_ONE;
        CK(sp_emit_player_dash_fx(&ctx,&dash));
    }
    CK(check_sources()==0);
    for(i=0;i<count;i++)CK(sp_render_list_append(&commands,&cmds[i])==SP_RENDER_OK);
    CK(sp_sw_execute(&surface,&assets,&commands)==SP_RENDER_OK);
    if(!path)return 0;
    fp=fopen(path,"wb");CK(fp!=NULL);
    fprintf(fp,"P6\n640 480\n255\n");
    for(y=0;y<480u;y++)for(x=0;x<640u;x++){
        size_t k=((size_t)y*640u+x)*2u;
        uint16_t pix=(uint16_t)framebuffer[k]|((uint16_t)framebuffer[k+1]<<8);
        unsigned char rgb[3]={(unsigned char)(((pix>>11)&31u)*255u/31u),
                              (unsigned char)(((pix>>5)&63u)*255u/63u),
                              (unsigned char)((pix&31u)*255u/31u)};
        fwrite(rgb,1,3,fp);
    }
    fclose(fp);
    return 0;
}
int main(int argc,char **argv){
    memset(&cfg,0,sizeof(cfg));cfg.world_width=640;cfg.world_height=416;cfg.hud_height=64;
    cfg.assets.color_key=0xF81Fu;cfg.assets.boss_laser_fx_asset=2u;
    cfg.assets.player_dash_fx_asset=3u;
    memset(&ctx,0,sizeof(ctx));ctx.config=&cfg;ctx.layer=3;ctx.sink=sink;
    ctx.run_animation=true;ctx.status=SP_VIEW_OK;ctx.tick=28u;
    textures[2]=(sp_texture){sp_boss_laser_fx,256u,288u,512u,sizeof(sp_boss_laser_fx)};
    textures[3]=(sp_texture){sp_player_dash_fx,384u,256u,768u,sizeof(sp_player_dash_fx)};
    CK(test_beam(0,0,0)==0);CK(test_beam(0,0,1)==0);
    CK(test_beam(1,0,0)==0);CK(test_beam(1,1,0)==0);
    CK(test_beam(1,1,1)==0);
    CK(test_dash(0,3)==0);CK(test_dash(1,1)==0);
    CK(test_dash(2,2)==0);CK(test_dash(3,0)==0);
    CK(draw_ppm(argc>1?argv[1]:NULL)==0);
    puts("V8E REAL RGB565 renderer: laser X/Y and +/- endpoints, dash U/D/L/R, source crop, HUD clipping PASS");
    return 0;
}
