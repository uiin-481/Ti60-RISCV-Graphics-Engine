/* Link the archived pre-change game_scene.c with renamed public functions. */
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "game_scene.h"
int baseline_game_export(const game_t *,const engine_asset_t *,engine_instance_t *,uint32_t,unsigned);
static game_t game;
static engine_asset_t assets[GAME_ASSET_COUNT];
static engine_instance_t expected[GAME_INSTANCE_CAPACITY],actual[GAME_INSTANCE_CAPACITY];
static uint8_t pixels[GAME_TEXTURE_CAPACITY];
static uint32_t rng=0x28bc193u;
static uint32_t random_word(void){rng^=rng<<13;rng^=rng>>17;rng^=rng<<5;return rng;}
int main(void) {
    unsigned cases=0;
    for(unsigned scale=1;scale<=4;scale+=3) {
        assert(game_assets_init(assets,pixels,0x800000,GAME_TEXTURE_CAPACITY,scale)>0);
        for(unsigned trial=0;trial<600;trial++) {
            game_init(&game,random_word());unsigned count=trial<3 ? (trial==0 ? 0 : trial==1 ? 1 : GAME_CAPACITY) : random_word()%(GAME_CAPACITY+1u);
            for(unsigned i=0;i<count;i++) assert(game_spawn(&game,
                ((int)(random_word()%1200u)-120)*GAME_Q,((int)(random_word()%960u)-120)*GAME_Q,
                0,0,600,random_word()%2u,random_word()%4u,GAME_LINEAR)!=GAME_INVALID_HANDLE);
            /* Exercise sparse handles and non-monotonic active-slot order. */
            for(unsigned i=0;trial>2 && i<count/5u;i++) {unsigned slot=game.active[random_word()%game.count];assert(game_remove(&game,(game.bullets[slot].generation<<GAME_SLOT_BITS)|slot)==1);}
            game.player_x=(int)(random_word()%1000u)*GAME_Q;game.player_y=(int)(random_word()%760u)*GAME_Q;
            game.paused=random_word()%2u;game.status=random_word()%2u;game.god_mode=random_word()%2u;game.invincible=random_word()%10u;
            game.logic_tick=random_word();game.score=random_word();game.grazes=random_word();game.boss_hp=random_word()%1000u;
            for(unsigned a=GAME_ASSET_BULLET;a<=GAME_ASSET_SHOT;a++) {assets[a].width=(uint16_t)(random_word()%127u);assets[a].height=(uint16_t)(random_word()%127u);}
            memset(expected,0xa5,sizeof(expected));memset(actual,0xa5,sizeof(actual));
            uint32_t state=game_hash(&game);
            int n=baseline_game_export(&game,assets,expected,GAME_INSTANCE_CAPACITY,scale);
            assert(game_export(&game,assets,actual,GAME_INSTANCE_CAPACITY,scale)==n);
            assert(memcmp(expected,actual,sizeof(actual))==0 && game_hash(&game)==state);
            for(unsigned phase=0;phase<2;phase++) {
                for(unsigned i=0;i<game.count;i++) {
                    game_bullet_t *b=&game.bullets[game.active[i]];
                    b->x+=(int)(random_word()%513u)-256;b->y+=(int)(random_word()%513u)-256;
                    if(phase) {b->kind=random_word()%2u;b->pattern=random_word()%4u;}
                }
                if(phase && game.count) {unsigned s=game.active[game.count/2u];assert(game_remove(&game,(game.bullets[s].generation<<GAME_SLOT_BITS)|s)==1);}
                n=baseline_game_export(&game,assets,expected,GAME_INSTANCE_CAPACITY,scale);
                assert(game_export(&game,assets,actual,GAME_INSTANCE_CAPACITY,scale)==n);
                assert(memcmp(expected,actual,sizeof(actual))==0);
            }
            assert(game_export(&game,assets,actual,0,scale)==-4);
            cases++;
        }
    }
    assert(game_export(0,assets,actual,GAME_INSTANCE_CAPACITY,1)==-2);
    assert(game_export(&game,0,actual,GAME_INSTANCE_CAPACITY,1)==-2);
    assert(game_export(&game,assets,0,GAME_INSTANCE_CAPACITY,1)==-2);
    assert(game_export(&game,assets,actual,GAME_INSTANCE_CAPACITY,2)==-2);
    printf("EXPORT_EQUIVALENCE_PASS cases=%u clipped_sparse_full_pool_scales=1,4\n",cases);return 0;
}
