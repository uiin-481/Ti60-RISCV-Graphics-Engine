#include "sp/game.h"
#include "sp/game_view.h"
#include "sp/camera.h"
#include "sp/render.h"
#include "sp/aligned_storage.h"
#include "infinite_map_art.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CK(x) do { if (!(x)) { fprintf(stderr,"FAIL %s:%d %s\n",__FILE__,__LINE__,#x); return 1; } } while(0)
typedef union { SP_ALIGNAS_16 uint8_t bytes[512*1024]; } storage_t;
static storage_t storage;
static sp_render_command cmds[16384];
static sp_render_command first_map[200];
static uint8_t pixels[640*480*2];
static sp_render_command map_commands[200];
static sp_texture textures[43];

static size_t filtered(const sp_render_list *list, sp_render_command *out)
{
    size_t i,n=0;
    for (i=0;i<list->count;++i)
        if (list->commands[i].src_asset_id==40u || list->commands[i].src_asset_id==41u) {
            if (out) out[n]=list->commands[i];
            ++n;
        }
    return n;
}

int main(void)
{
    sp_game_config gconf;
    sp_game *game=NULL;
    sp_camera camera;
    sp_input in={0};
    sp_game_snapshot snap;
    sp_view_config view;
    sp_render_list list, map_list;
    sp_asset_registry registry={textures,43};
    sp_surface surf={pixels,640,480,1280,sizeof(pixels)};
    sp_fixed px=0,py=0;
    int32_t cx,cy;
    int64_t ox=0,oy=0,old_ox=0,old_oy=0,absx=0,old_abs=0;
    size_t n1,n2,i;
    unsigned tick;

    sp_game_config_default(&gconf);
    gconf.world_width=1024;gconf.world_height=768;
    gconf.run_ticks=100000;
    gconf.infinite_map=1;
    CK(sp_game_init(storage.bytes,sizeof(storage.bytes),&gconf,&game)==SP_GAME_OK);
    in.pressed=SP_INPUT_CONFIRM;
    CK(sp_game_update(game,&in)==SP_GAME_OK);
    CK(sp_game_debug_set_ghost(game,true)==SP_GAME_OK);
    CK(sp_game_get_player_position(game,&px,&py)==SP_GAME_OK);
    sp_camera_init(&camera,1024,768,640,416,px,py);
    sp_camera_enable_unbounded(&camera);
    old_abs=512;
    for (tick=0;tick<1000u;++tick) {
        in.pressed=0;in.held=SP_INPUT_MOVE_RIGHT;
        if (sp_game_get_phase(game)==SP_GAME_PHASE_UPGRADE)
            CK(sp_game_select_upgrade(game,0u)==SP_GAME_OK);
        CK(sp_game_update(game,&in)==SP_GAME_OK);
        CK(sp_game_get_player_position(game,&px,&py)==SP_GAME_OK);
        CK(sp_game_get_world_origin(game,&ox,&oy)==SP_GAME_OK);
        absx=ox+(int64_t)px/SP_GAME_FIXED_ONE;
        CK(absx>=old_abs && absx<=old_abs+10);
        old_abs=absx;
        sp_camera_translate(&camera,(int32_t)(old_ox-ox),(int32_t)(old_oy-oy));
        sp_camera_step(&camera,px,py);
        old_ox=ox;old_oy=oy;
    }
    CK(absx>1024 && ox>0);
    for (tick=0;tick<2200u;++tick) {
        in.held=SP_INPUT_MOVE_LEFT;
        if (sp_game_get_phase(game)==SP_GAME_PHASE_UPGRADE)
            CK(sp_game_select_upgrade(game,0u)==SP_GAME_OK);
        CK(sp_game_update(game,&in)==SP_GAME_OK);
        CK(sp_game_get_player_position(game,&px,&py)==SP_GAME_OK);
        CK(sp_game_get_world_origin(game,&ox,&oy)==SP_GAME_OK);
        absx=ox+(int64_t)px/SP_GAME_FIXED_ONE;
        sp_camera_translate(&camera,(int32_t)(old_ox-ox),(int32_t)(old_oy-oy));
        sp_camera_step(&camera,px,py);
        old_ox=ox;old_oy=oy;
    }
    CK(absx<0 && ox<0);
    sp_camera_offset(&camera,&cx,&cy);
    CK(cx<0 || ox<0);
    CK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    memset(&view,0,sizeof(view));
    view.framebuffer_width=640;view.framebuffer_height=480;
    view.world_width=640;view.world_height=416;view.hud_height=64;
    view.infinite_map=1;view.map_seed=0x6ab93821u;
    view.map_origin_x=ox;view.map_origin_y=oy;
    view.camera_x=cx;view.camera_y=cy;
    view.assets.floor_tile_asset=40;view.assets.scenery_asset=41;
    view.assets.color_key=0xf81fu;
    CK(sp_render_list_init(&list,cmds,16384)==SP_RENDER_OK);
    CK(sp_game_view_build(game,&snap,&view,&list)==SP_VIEW_OK);
    n1=filtered(&list,first_map);
    CK(n1>=2 && n1<200);
    for (i=0;i<n1;++i) {
        const sp_render_command *c=&first_map[i];
        CK(c->dst_x>=0 && c->dst_y>=64);
        CK(c->dst_x+(int32_t)c->width<=640);
        CK(c->dst_y+(int32_t)c->height<=480);
        CK(c->src_x>=0 && c->src_y>=0);
        CK(c->src_x+(int32_t)c->width<=(c->src_asset_id==40?512:960));
        CK(c->src_y+(int32_t)c->height<=(c->src_asset_id==40?512:160));
    }
    textures[40]=(sp_texture){sp_infinite_floor,512,512,1024,sizeof(sp_infinite_floor)};
    textures[41]=(sp_texture){sp_infinite_prefabs,960,160,1920,sizeof(sp_infinite_prefabs)};
    CK(sp_render_list_init(&map_list,map_commands,200)==SP_RENDER_OK);
    memcpy(map_commands,first_map,n1*sizeof(*first_map));map_list.count=n1;
    memset(pixels,0,sizeof(pixels));
    CK(sp_sw_execute(&surf,&registry,&map_list)==SP_RENDER_OK);
    CK(pixels[(64*640+0)*2]!=0 || pixels[(64*640+0)*2+1]!=0);
    CK(pixels[(479*640+639)*2]!=0 || pixels[(479*640+639)*2+1]!=0);
    CK(pixels[0]==0 && pixels[1]==0); /* HUD not covered */

    /* Identical global camera, two different local representations: exact map commands. */
    view.map_origin_x=-256;view.map_origin_y=256;
    view.camera_x=300;view.camera_y=100;
    CK(sp_game_view_build(game,&snap,&view,&list)==SP_VIEW_OK);
    n1=filtered(&list,first_map);
    view.map_origin_x=0;view.map_origin_y=0;
    view.camera_x=44;view.camera_y=356;
    CK(sp_game_view_build(game,&snap,&view,&list)==SP_VIEW_OK);
    n2=filtered(&list,map_commands);
    CK(n1==n2);
    for(i=0;i<n1;++i) CK(memcmp(&first_map[i],&map_commands[i],sizeof(first_map[i]))==0);
    {
        const char *output=getenv("SP_MAP_PREVIEW_PATH");
        if (output && *output) {
            FILE *f;
            view.map_origin_x=0;view.map_origin_y=0;
            view.camera_x=-10;view.camera_y=630; /* whole hangar in chunk (0,1) */
            CK(sp_game_view_build(game,&snap,&view,&list)==SP_VIEW_OK);
            n1=filtered(&list,map_commands);
            CK(n1<200);
            map_list.count=n1;
            memset(pixels,0,sizeof(pixels));
            CK(sp_sw_execute(&surf,&registry,&map_list)==SP_RENDER_OK);
            f=fopen(output,"wb");
            CK(f!=NULL);
            fprintf(f,"P6\n640 480\n255\n");
            for (i=0;i<640u*480u;++i) {
                uint16_t v=(uint16_t)(pixels[i*2u] | ((uint16_t)pixels[i*2u+1u]<<8));
                uint8_t rgb[3]={ (uint8_t)(((v>>11)&31u)*255u/31u),
                                 (uint8_t)(((v>>5)&63u)*255u/63u),
                                 (uint8_t)((v&31u)*255u/31u) };
                CK(fwrite(rgb,1,3,f)==3u);
            }
            CK(fclose(f)==0);
        }
    }
    puts("V8G hand-painted infinite map: rebase, revisits, 64-bit coordinates, crop, real RGB565 PASS");
    return 0;
}
