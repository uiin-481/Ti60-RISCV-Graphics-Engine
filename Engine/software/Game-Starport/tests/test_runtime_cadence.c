#include "enemy_geometry_checks.h"
#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define CHECK(x) do {if(!(x)){fprintf(stderr,"CADENCE_FAIL line=%d\n",__LINE__);exit(1);}}while(0)
static SP_ALIGNAS_16 unsigned char storage[2][512*1024];
static sp_runtime runtimes[2];
static sp_render_command commands[2][SP_COMMAND_CAPACITY];
static sp_render_list lists[2];
int main(void)
{
    unsigned hits=0,kills=0,rendered=0;
    for(unsigned i=0;i<2;i++) {
        CHECK(sp_runtime_init(&runtimes[i],storage[i],sizeof(storage[i]))==0);
        CHECK(sp_render_list_init(&lists[i],commands[i],SP_COMMAND_CAPACITY)==SP_RENDER_OK);
    }
    for(unsigned tick=0;tick<3600;tick++) {
        sp_input input={1u<<((tick/120)%4),tick==0 ? SP_INPUT_CONFIRM : tick%90==0 ? SP_INPUT_BURST : 0,0};
        if(tick==1200 || tick==1260) input.pressed|=SP_INPUT_PAUSE;
        if(sp_game_get_phase(runtimes[0].game)==SP_GAME_PHASE_UPGRADE) input.pressed|=SP_INPUT_CONFIRM;
        for(unsigned i=0;i<2;i++) {
            sp_runtime_input(&runtimes[i],input);CHECK(sp_runtime_step(&runtimes[i])==0);
            if(tick==0) {
                uint16_t spawned;
                CHECK(sp_game_debug_set_ghost(runtimes[i].game,true)==SP_GAME_OK);
                CHECK(test_spawn_batch(runtimes[i].game,SP_ENTITY_CHASER,32,&spawned));
            }
        }
        CHECK(sp_runtime_render(&runtimes[0],&lists[0])==0);
        if(tick%3==0) {
            CHECK(sp_runtime_render(&runtimes[1],&lists[1])==0);
            CHECK(lists[0].count==lists[1].count);
            CHECK(memcmp(commands[0],commands[1],lists[0].count*sizeof(commands[0][0]))==0);
            /* 同一逻辑时刻重复绘制也不能消耗命中停顿或震屏状态。 */
            CHECK(sp_runtime_render(&runtimes[1],&lists[1])==0);
            CHECK(memcmp(commands[0],commands[1],lists[0].count*sizeof(commands[0][0]))==0);
            rendered++;
        }
        sp_game_snapshot a,b;
        CHECK(sp_game_get_snapshot(runtimes[0].game,&a)==SP_GAME_OK);
        CHECK(sp_game_get_snapshot(runtimes[1].game,&b)==SP_GAME_OK);
        CHECK(a.state_hash==b.state_hash && a.tick==b.tick && a.phase==b.phase);
        CHECK(memcmp(&runtimes[0].hitstop,&runtimes[1].hitstop,sizeof(runtimes[0].hitstop))==0);
        CHECK(runtimes[0].kill_kick_frames==runtimes[1].kill_kick_frames);
        hits=a.enemy_hit_events;kills=a.enemy_kill_events;
    }
    CHECK(hits>0 && kills>0);
    printf("RUNTIME_CADENCE_PASS steps=3600 compared_frames=%u hits=%u kills=%u\n",rendered,hits,kills);
    return 0;
}
