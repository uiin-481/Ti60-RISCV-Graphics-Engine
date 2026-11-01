/* Deterministic bounded AEGIS-OMEGA gameplay integration test. */
#include "sp/game.h"
#include "sp/boss_patterns.h"
#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#define CHECK(x) do {if(!(x)){fprintf(stderr,"boss FAIL %s:%d: %s\n",__FILE__,__LINE__,#x);return 1;}}while(0)
static SP_ALIGNAS_16 unsigned char memory_a[512u*1024u];
static SP_ALIGNAS_16 unsigned char memory_b[512u*1024u];
static int start(sp_game **game, void *mem) {
    sp_game_config config; sp_input input={0};
    sp_game_config_default(&config);
    config.gameplay_seed=4343u; config.visual_seed=432u;
    CHECK(sp_game_init(mem,512u*1024u,&config,game)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(*game,&input)==SP_GAME_OK);
    return 0;
}
static int ticks(sp_game *game, unsigned n) {
    sp_input input={0}; unsigned i;
    for(i=0;i<n;++i) CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    return 0;
}
int main(void) {
    sp_game *a, *b; sp_game_snapshot sa, sb; char out[512]; unsigned i;
    CHECK(start(&a,memory_a)==0 && start(&b,memory_b)==0);
    CHECK(ticks(a,45u)==0 && ticks(b,45u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.boss_max_hp==0u);
    CHECK(sp_demo_console_execute(a,"help boss",out,sizeof(out)));
    CHECK(strstr(out,"boss phase")!=NULL);
    CHECK(sp_demo_console_execute(a,"boss spawn",out,sizeof(out)));
    CHECK(sp_demo_console_execute(b,"boss spawn",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"boss spawn",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_mode==1u && sa.boss_hp==1600u && sa.boss_phase==1u);
    CHECK(ticks(a,130u)==0 && ticks(b,130u)==0); /* entry + full barrage tell */
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK);
    CHECK(sa.boss_bullet_count>0u && sa.boss_bullet_count<=SP_BOSS_BULLET_CAPACITY);
    CHECK(sa.state_hash==sb.state_hash);
    CHECK(sp_demo_console_execute(a,"boss phase 2",out,sizeof(out)));
    CHECK(sp_demo_console_execute(b,"boss phase 2",out,sizeof(out)));
    CHECK(ticks(a,145u)==0 && ticks(b,145u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_phase==2u && sa.boss_bullet_count<=SP_BOSS_BULLET_CAPACITY);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sa.state_hash==sb.state_hash);
    CHECK(sp_demo_console_execute(a,"boss phase 3",out,sizeof(out)));
    CHECK(sp_demo_console_execute(b,"boss phase 3",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.boss_phase==3u);
    CHECK(ticks(a,165u)==0 && ticks(b,165u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_bullet_count<=SP_BOSS_BULLET_CAPACITY);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sa.state_hash==sb.state_hash);
    for(i=0;i<154u;++i) { /* phase entry now freezes the 400-tick phrase */
        CHECK(ticks(a,1u)==0 && ticks(b,1u)==0);
        CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
        CHECK(sa.boss_bullet_count<=SP_BOSS_BULLET_CAPACITY);
    }
    CHECK(sa.boss_weakpoint==1u);
    CHECK(sp_demo_console_execute(a,"boss status",out,sizeof(out)));
    CHECK(strstr(out,"weak=1")!=NULL);
    CHECK(sp_demo_console_execute(a,"boss kill",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_victory==1u && sa.phase==SP_GAME_PHASE_RUNNING);
    CHECK(sa.score>=5000u);
    CHECK(ticks(a,48u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.phase==SP_GAME_PHASE_SETTLEMENT);
    CHECK(sp_demo_console_execute(b,"boss mode off",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sb.boss_mode==0u);
    CHECK(ticks(b,4u)==0);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sb.boss_hp==0u && sb.boss_bullet_count==0u);
    puts("V7T AEGIS boss patterns, commands, stages, victory, determinism: OK");
    return 0;
}
