#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include "game_hud.h"
#include "platform.h"
static unsigned char textures[65536+16];
static engine_asset_t assets[GAME_ASSET_COUNT+GAME_HUD_LABELS];
static engine_instance_t instances[GAME_HUD_MAX_INSTANCES+1];
static void check_scale(unsigned scale) {
    int used=game_assets_init(assets,textures,0x800000,GAME_TEXTURE_CAPACITY,scale);
    assert(used>0);
    textures[65536]=0xa5;
    int labels=game_hud_assets(assets,textures+used,0x800000+(unsigned)used,65536u-(unsigned)used,scale);
    assert(labels>0 && used+labels<=65536 && textures[65536]==0xa5);
    game_hud_t h={0}; h.render_fps=51; h.present_fps=30; h.frames=3589; h.objects=2048;
    int n=game_hud_export(&h,instances,0,GAME_HUD_MAX_INSTANCES,scale, 0);
    assert(n>6 && (unsigned)n<=GAME_HUD_MAX_INSTANCES);
    for(int i=0;i<n;i++) {
        const engine_asset_t *a=&assets[instances[i].asset];
        assert(instances[i].draw_order==(unsigned)i && instances[i].x>=1000/(int)scale);
        assert((unsigned)instances[i].x+a->width<=1280u/scale && (unsigned)instances[i].y+a->height<=720u/scale);
    }
    if(scale==1) {
        FILE *f=fopen("hud_scene.bin","wb"); assert(f);
        uint32_t head[3]={GAME_ASSET_COUNT+GAME_HUD_LABELS,(uint32_t)n,(uint32_t)(used+labels)};
        assert(fwrite(head,sizeof(head),1,f)==1);
        assert(fwrite(assets,sizeof(assets),1,f)==1);
        assert(fwrite(instances,sizeof(*instances),(size_t)n,f)==(size_t)n);
        assert(fwrite(textures,(size_t)(used+labels),1,f)==1); fclose(f);
    }
    h.render_fps=h.present_fps=h.frames=h.objects=h.underflows=h.read_errors=UINT32_MAX;
    assert(game_hud_export(&h,instances,0,GAME_HUD_MAX_INSTANCES,scale, 0)==GAME_HUD_MAX_INSTANCES);
    instances[0].object_handle=0x12345678;
    assert(game_hud_export(&h,instances,0,GAME_HUD_MAX_INSTANCES-1,scale, 0)==-4);
    assert(instances[0].object_handle==0x12345678);
}
int main(void) {
    check_scale(1); check_scale(4);
    game_hud_t h={0}; frame_record_t r={0};
    r.presented_time=UINT32_MAX-100u; r.serial=1; r.render_ticks=25000;
    r.perf[PERF_RENDER_BUSY]=20000;
    game_hud_observe(&h,&r,1000000,74250000);
    for(unsigned i=1;i<=30;i++) {
        r.presented_time+=2475000; r.serial++;
        game_hud_observe(&h,&r,1000000,74250000);
        if(i<30) assert(h.present_fps==0);
    }
    assert(h.render_fps==50 && h.present_fps==30 && h.frames==31);
    r.render_ticks=17000; r.perf[PERF_RENDER_BUSY]=10000; r.underflow_frames=3; r.read_errors=2;
    for(unsigned i=0;i<60;i++) {r.presented_time+=1237500; r.serial++; game_hud_observe(&h,&r,1000000,74250000);}
    assert(h.render_fps==100 && h.present_fps==60 && h.frames==91);
    assert(h.underflows==3 && h.read_errors==2);
    puts("HUD_PASS texture_bounds=65536 metrics=50/30,100/60 clock64_wrap=PASS capacity=PASS");
    return 0;
}
