/* Deterministic bounded AEGIS-OMEGA gameplay integration test. */
#include "sp/game.h"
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
/* 逐步推进并检查 Boss 弹数不超过上限 360。 */
static int capped_ticks(sp_game *game, unsigned n) {
    sp_game_snapshot snap; unsigned i;
    for(i=0;i<n;++i) {
        CHECK(ticks(game,1u)==0);
        CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
        CHECK(snap.boss_bullet_count<=360u);
    }
    return 0;
}
int main(void) {
    sp_game *a, *b; sp_game_snapshot sa, sb; char out[512]; unsigned i;
    CHECK(start(&a,memory_a)==0 && start(&b,memory_b)==0);
    CHECK(ticks(a,45u)==0 && ticks(b,45u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.boss_max_hp==0u);
    CHECK(sp_demo_console_execute(a,"help boss",out,sizeof(out)));
    CHECK(strstr(out,"boss phase")!=NULL);
    /* 幽灵模式只让玩家不受伤，长时间推进各阶段时玩家不会先阵亡。 */
    CHECK(sp_game_debug_set_ghost(a,true)==SP_GAME_OK && sp_game_debug_set_ghost(b,true)==SP_GAME_OK);
    CHECK(sp_demo_console_execute(a,"boss spawn",out,sizeof(out)));
    CHECK(sp_demo_console_execute(b,"boss spawn",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"boss spawn",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_mode==1u && sa.boss_hp==SP_BOSS_HP_MAX && sa.boss_max_hp==SP_BOSS_HP_MAX && sa.boss_phase==1u);
    CHECK(sa.boss_entry_ticks>0u && sa.boss_attack==SP_BOSS_ATTACK_NONE);
    CHECK(capped_ticks(a,118u)==0 && ticks(b,118u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK);
    CHECK(sa.boss_entry_ticks==0u && sa.boss_attack==SP_BOSS_ATTACK_LOCKDOWN);
    CHECK(sa.boss_bullet_count>0u);
    CHECK(sa.state_hash==sb.state_hash);
    /* 转场：场上弹幕全部消成火花，转场 120 步内 Boss 不出招。 */
    CHECK(sp_demo_console_execute(a,"boss phase 2",out,sizeof(out)));
    CHECK(sp_demo_console_execute(b,"boss phase 2",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_phase==2u && sa.boss_bullet_count==0u && sa.boss_transition_ticks==120u);
    CHECK(sa.boss_hp==SP_BOSS_HP_FLOOR2 && sa.boss_cancel_events>0u);
    CHECK(capped_ticks(a,145u)==0 && ticks(b,145u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_phase==2u && sa.boss_attack==SP_BOSS_ATTACK_HELIX && sa.boss_bullet_count>0u);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sa.state_hash==sb.state_hash);
    /* 第三段三招放完后进入核心暴露。 */
    CHECK(sp_demo_console_execute(a,"boss phase 3",out,sizeof(out)));
    CHECK(sp_demo_console_execute(b,"boss phase 3",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.boss_phase==3u);
    for(i=0;i<1200u && !sa.boss_weakpoint;++i) {
        CHECK(capped_ticks(a,1u)==0 && ticks(b,1u)==0);
        CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    }
    CHECK(sa.boss_weakpoint==1u && sa.boss_attack==SP_BOSS_ATTACK_CORE);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sa.state_hash==sb.state_hash);
    CHECK(sp_demo_console_execute(a,"boss status",out,sizeof(out)));
    CHECK(strstr(out,"attack=11")!=NULL);
    CHECK(sp_demo_console_execute(b,"boss mode off",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sb.boss_mode==0u);
    CHECK(ticks(b,4u)==0);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sb.boss_hp==0u && sb.boss_bullet_count==0u);
    /* 最终段：90 步转场后 15 秒内不击破则核心过载自爆，同样算击破但没有时间奖励。 */
    CHECK(sp_demo_console_execute(a,"boss phase 4",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_phase==4u && sa.boss_hp==SP_BOSS_HP_FLOOR4 && sa.boss_transition_ticks==90u && sa.boss_overload_ticks==900u);
    CHECK(capped_ticks(a,90u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_attack==SP_BOSS_ATTACK_LAST_STAND && sa.boss_weakpoint==0u);
    CHECK(capped_ticks(a,899u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.boss_victory==0u && sa.boss_overload_ticks==1u);
    CHECK(ticks(a,1u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_victory==1u && sa.boss_death_ticks==180u && sa.boss_bullet_count==0u);
    CHECK(sa.phase==SP_GAME_PHASE_RUNNING && sa.score>=5000u);
    CHECK(ticks(a,180u)==0);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK && sa.phase==SP_GAME_PHASE_SETTLEMENT);
    puts("V7T AEGIS boss patterns, phase lock, last stand, commands, victory, determinism: OK");
    return 0;
}
