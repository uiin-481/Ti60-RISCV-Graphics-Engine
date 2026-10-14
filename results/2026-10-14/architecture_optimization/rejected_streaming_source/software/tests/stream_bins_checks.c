/* Independent tile-major oracle: intentionally does not use the builder's
 * object-major count/prefix/scatter algorithm. */
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "game_scene.h"
#include "game_hud.h"
#define CAP (GAME_INSTANCE_CAPACITY+GAME_HUD_MAX_INSTANCES)
#define NT 240u
#define NR 32768u
static game_t game;
static engine_asset_t assets[GAME_ASSET_COUNT+GAME_HUD_LABELS];
static engine_instance_t instances[CAP], exported[CAP];
static engine_tile_t tiles[NT];
static uint32_t refs[NR+1], scratch[NT+2*CAP+1];
static unsigned char textures[65536];
static uint32_t rng=0xface1234;
static uint32_t random_word(void) { rng^=rng<<13; rng^=rng>>17; rng^=rng<<5; return rng; }
static void begin(engine_tile_builder_t *b, unsigned count) {
    refs[NR]=scratch[NT+2*CAP]=0xfeedabcd;
    assert(engine_tiles_begin(b,assets,GAME_ASSET_COUNT+GAME_HUD_LABELS,count,1280,720,
        tiles,NT,refs,NR,scratch,NT+2*CAP)==0);
}
static void oracle(unsigned count, uint32_t nr, uint32_t work) {
    uint64_t expected_work=1280u*720u;
    uint32_t cursor=0;
    for(unsigned t=0;t<NT;t++) {
        int left=(t%20)*64,top=(t/20)*64,right=left+64,bottom=top+64;
        if(bottom>720) bottom=720;
        assert(tiles[t].offset==cursor);
        for(unsigned i=0;i<count;i++) {
            const engine_instance_t *v=instances+i; const engine_asset_t *a=assets+v->asset;
            unsigned alpha=v->flags ? v->alpha : a->alpha;
            if((a->mode&2u) && !alpha) continue;
            if(v->x<right && v->x+a->width>left && v->y<bottom && v->y+a->height>top) {
                assert(cursor<nr && refs[cursor++]==i);
            }
        }
        assert(tiles[t].offset+tiles[t].count==cursor);
    }
    for(unsigned i=0;i<count;i++) {
        const engine_instance_t *v=instances+i; const engine_asset_t *a=assets+v->asset;
        int x0=v->x>0?v->x:0,y0=v->y>0?v->y:0,x1=v->x+a->width,y1=v->y+a->height;
        if(x1>1280) x1=1280;
        if(y1>720) y1=720;
        if(x1>x0 && y1>y0) expected_work+=(unsigned)(x1-x0)*(unsigned)(y1-y0);
    }
    assert(cursor==nr && work==expected_work);
    assert(refs[NR]==0xfeedabcd && scratch[NT+2*CAP]==0xfeedabcd);
}
int main(void) {
    int bytes=game_assets_init(assets,textures,0x800000,sizeof(textures),1); assert(bytes>0);
    assert(game_hud_assets(assets,textures+bytes,0x800000+bytes,sizeof(textures)-bytes,1)>0);
    for(unsigned a=0;a<GAME_ASSET_COUNT;a++) { assets[a].mode=a%4; assets[a].alpha=a%5?149:0; }
    engine_tile_builder_t b;
    uint32_t nr,work;
    for(unsigned run=0;run<200;run++) {
        unsigned n=run==0?0:run==1?2048:random_word()%CAP;
        begin(&b,n);
        for(unsigned i=0;i<n;i++) {
            instances[i]=(engine_instance_t){(int16_t)(random_word()%1500-110),
                (int16_t)(random_word()%900-90),(uint16_t)(random_word()%GAME_ASSET_COUNT),
                (uint8_t)random_word(),(uint8_t)(i&1),i/2,i};
            assert(engine_tiles_add(&b,instances+i)==0);
        }
        assert(engine_tiles_finish(&b,&nr,&work,0,0)==0); oracle(n,nr,work);
    }
    game_init(&game,1234); game.bullet_density=1600; game.god_mode=1;
    game_hud_t hud={0};
    for(unsigned tick=0;tick<600;tick++) {
        game_step(&game,GAME_SHOOT,0,0);
        if(tick%3) continue;
        begin(&b,CAP);
        int n=game_export(&game,assets,instances,CAP,1,&b);
        int plain=game_export(&game,assets,exported,CAP,1,0); assert(n==plain && n>0);
        n=game_hud_export(&hud,instances,(uint32_t)n,CAP,1,&b);
        plain=game_hud_export(&hud,exported,(uint32_t)plain,CAP,1,0);
        assert(n==plain && memcmp(instances,exported,(unsigned)n*sizeof(*instances))==0);
        assert(b.count==(unsigned)n && engine_tiles_finish(&b,&nr,&work,0,0)==0); oracle((unsigned)n,nr,work);
    }
    begin(&b,1); engine_instance_t bad={0,0,GAME_ASSET_COUNT+GAME_HUD_LABELS,255,0,0,0};
    assert(engine_tiles_add(&b,&bad)==-2 && engine_tiles_finish(&b,&nr,&work,0,0)==-2 && nr==0);
    begin(&b,2); engine_instance_t v={0,0,0,255,1,1,0};
    assert(engine_tiles_add(&b,&v)==0); v.draw_order=0;
    assert(engine_tiles_add(&b,&v)==-2 && engine_tiles_finish(&b,&nr,&work,0,0)==-2);
    begin(&b,1); b.reference_capacity=0;
    assert(engine_tiles_add(&b,&v)==-4 && engine_tiles_finish(&b,&nr,&work,0,0)==-4 && nr==0);
    puts("STREAM_BINS_PASS random=200 native_hud=200 count_0_2048 clipping alpha order overflow guards");
    return 0;
}
