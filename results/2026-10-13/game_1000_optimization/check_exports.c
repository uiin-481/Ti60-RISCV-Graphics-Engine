#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "game_scene.h"
int baseline_game_export(const game_t *,const engine_asset_t *,engine_instance_t *,uint32_t,unsigned);
int baseline_game_assets_init(engine_asset_t *,void *,uint32_t,uint32_t,unsigned);
static game_t game;
static engine_asset_t assets[GAME_ASSET_COUNT], original_assets[GAME_ASSET_COUNT];
static unsigned char pixels[GAME_TEXTURE_CAPACITY], original_pixels[GAME_TEXTURE_CAPACITY];
static engine_instance_t a[GAME_INSTANCE_CAPACITY], b[GAME_INSTANCE_CAPACITY];
static unsigned checked;
static void compare(unsigned scale) {
    memset(a,0xa5,sizeof(a)); memset(b,0xa5,sizeof(b));
    int na=game_export(&game,assets,a,GAME_INSTANCE_CAPACITY,scale);
    int nb=baseline_game_export(&game,original_assets,b,GAME_INSTANCE_CAPACITY,scale);
    assert(na==nb && na>0 && memcmp(a,b,sizeof(a))==0);
    checked++;
}
int main(void) {
    for(unsigned scale=1;scale<=4;scale+=3) {
        int n=game_assets_init(assets,pixels,0x800000,sizeof(pixels),scale);
        assert(n==baseline_game_assets_init(original_assets,original_pixels,0x800000,sizeof(original_pixels),scale));
        assert(memcmp(assets,original_assets,sizeof(assets))==0 && memcmp(pixels,original_pixels,sizeof(pixels))==0);
        game_init(&game,123);
        uint32_t handle=game_spawn(&game,0,0,0,0,480,GAME_ENEMY,GAME_RING,GAME_RETURN);
        assert(handle!=GAME_INVALID_HANDLE);
        game_bullet_t *bullet=&game.bullets[handle&GAME_SLOT_MASK];
        for(int q=-256*GAME_Q;q<=(GAME_WIDTH+256)*GAME_Q;q+=17) {
            bullet->x=q; bullet->y=(q*7)%(900*GAME_Q);
            compare(scale);
        }
        game_init(&game,123);
        for(unsigned k=0;k<GAME_CAPACITY;k++)
            assert(game_spawn(&game,(int)(k%1024)*GAME_Q,(int)(k%768)*GAME_Q,
                (int)(k%17)-8,(int)(k%19)-9,480,k%2,k%4,k%2)!=GAME_INVALID_HANDLE);
        game.god_mode=1; game.bullet_density=1000;
        for(unsigned tick=0;tick<1800;tick++) {
            unsigned keys=GAME_SHOOT | (tick%120<60 ? GAME_LEFT : GAME_RIGHT);
            game_step(&game,keys,0,0); compare(scale);
        }
    }
    printf("EXPORT_EQUIVALENCE_PASS cases=%u scales=1,4 capacity=2048\n",checked);
    return 0;
}
