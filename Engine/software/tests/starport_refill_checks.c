/* Compare complete state after every real update, then time the same inputs.
 * The check script supplies two core translation units and hash-call counters. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "sp/game.h"
#include "sp/aligned_storage.h"

extern sp_game_status before_sp_game_init(void *,size_t,const sp_game_config *,sp_game **);
extern sp_game_status before_sp_game_update(sp_game *,const sp_input *);
extern sp_game_status before_sp_game_debug_demo(sp_game *,bool);
extern sp_game_status before_sp_game_debug_demo_target(sp_game *,uint16_t);
extern unsigned long long audit_before_hash_calls,audit_after_hash_calls;
static SP_ALIGNAS_16 unsigned char before_storage[512*1024],after_storage[512*1024];
#define CHECK(x) do { if (!(x)) { fprintf(stderr,"REFILL_FAIL line=%d %s\n",__LINE__,#x); return 1; } } while (0)

int main(void)
{
    LARGE_INTEGER frequency;
    static const struct { const char *name; unsigned target,runs,ticks; } cases[]={
        {"fill96",96,32,8},{"steady96",96,4,600},{"fill600",600,8,50}
    };
    CHECK(QueryPerformanceFrequency(&frequency));
    CHECK(sp_game_storage_size()<=sizeof(after_storage));
    for (unsigned scenario=0;scenario<sizeof(cases)/sizeof(cases[0]);++scenario) {
        for (unsigned sample=0;sample<7;++sample) {
            long long before_ticks=0,after_ticks=0;
            unsigned long long before_calls,after_calls;
            audit_before_hash_calls=audit_after_hash_calls=0;
            for (unsigned run=0;run<cases[scenario].runs;++run) {
                sp_game_config config;
                sp_game *before,*after;
                sp_input input={0,SP_INPUT_CONFIRM,0};
                sp_game_config_default(&config);
                config.world_width=SP_GAME_WORLD_WIDTH; config.world_height=SP_GAME_WORLD_HEIGHT;
                config.max_enemies=(uint16_t)cases[scenario].target;
                config.gameplay_seed+=run;
                CHECK(before_sp_game_init(before_storage,sizeof(before_storage),&config,&before)==SP_GAME_OK);
                CHECK(sp_game_init(after_storage,sizeof(after_storage),&config,&after)==SP_GAME_OK);
                CHECK(before_sp_game_update(before,&input)==SP_GAME_OK);
                CHECK(sp_game_update(after,&input)==SP_GAME_OK);
                CHECK(before_sp_game_debug_demo_target(before,config.max_enemies)==SP_GAME_OK);
                CHECK(sp_game_debug_demo_target(after,config.max_enemies)==SP_GAME_OK);
                CHECK(before_sp_game_debug_demo(before,true)==SP_GAME_OK);
                CHECK(sp_game_debug_demo(after,true)==SP_GAME_OK);
                for (unsigned tick=0;tick<cases[scenario].ticks;++tick) {
                    LARGE_INTEGER a,b,c;
                    input=(sp_input){1u<<((tick/90u)%4u),tick%120u==0 ? SP_INPUT_BURST : 0,0};
                    CHECK(QueryPerformanceCounter(&a));
                    if (sample&1u) {
                        CHECK(sp_game_update(after,&input)==SP_GAME_OK);
                        CHECK(QueryPerformanceCounter(&b));
                        CHECK(before_sp_game_update(before,&input)==SP_GAME_OK);
                        CHECK(QueryPerformanceCounter(&c));
                        after_ticks+=b.QuadPart-a.QuadPart;before_ticks+=c.QuadPart-b.QuadPart;
                    } else {
                        CHECK(before_sp_game_update(before,&input)==SP_GAME_OK);
                        CHECK(QueryPerformanceCounter(&b));
                        CHECK(sp_game_update(after,&input)==SP_GAME_OK);
                        CHECK(QueryPerformanceCounter(&c));
                        before_ticks+=b.QuadPart-a.QuadPart;after_ticks+=c.QuadPart-b.QuadPart;
                    }
                    CHECK(memcmp(before_storage,after_storage,sp_game_storage_size())==0);
                }
            }
            before_calls=audit_before_hash_calls;after_calls=audit_after_hash_calls;
            printf("%s %u %.6f %.6f %llu %llu %u\n",cases[scenario].name,sample,
                (double)before_ticks*1000.0/(double)frequency.QuadPart,
                (double)after_ticks*1000.0/(double)frequency.QuadPart,
                before_calls,after_calls,cases[scenario].runs*cases[scenario].ticks);
        }
    }
    puts("REFILL_PASS complete_state_byte_equality_every_tick");
    return 0;
}
