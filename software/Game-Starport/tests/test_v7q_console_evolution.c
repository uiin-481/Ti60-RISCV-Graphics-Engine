/* Console evolution / full help / deterministic debug build regression. */
#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#define CHECK(c) do { if (!(c)) { fprintf(stderr,"FAIL %s:%d %s\n",__FILE__,__LINE__,#c); return 1; } } while(0)
typedef union { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } game_memory;
static game_memory mem[3];
static int new_game(unsigned n, sp_game **g)
{
    sp_game_config cfg; sp_input in = {0};
    sp_game_config_default(&cfg);
    cfg.gameplay_seed=999;
    CHECK(sp_game_init(mem[n].bytes,sizeof(mem[n].bytes),&cfg,g)==SP_GAME_OK);
    in.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(*g,&in)==SP_GAME_OK);
    return 0;
}
static int same(sp_game *a,sp_game *b,const char *cmd)
{
    char s[360],t[360]; sp_game_snapshot x,y;
    CHECK(sp_demo_console_execute(a,cmd,s,sizeof(s)));
    CHECK(sp_demo_console_execute(b,cmd,t,sizeof(t)));
    CHECK(strcmp(s,t)==0);
    CHECK(sp_game_get_snapshot(a,&x)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b,&y)==SP_GAME_OK);
    CHECK(x.state_hash==y.state_hash);
    return 0;
}
int main(void)
{
    sp_game *a,*b,*c; sp_game_snapshot snap,old;
    sp_game_debug_upgrade_stats stats;
    char out[360]; unsigned i;
    sp_input start={0};
    CHECK(new_game(0,&a)==0 && new_game(1,&b)==0);
    CHECK(sp_game_init(mem[2].bytes,sizeof(mem[2].bytes),NULL,&c)==SP_GAME_INVALID_ARGUMENT);
    {sp_game_config cfg;sp_game_config_default(&cfg);
     CHECK(sp_game_init(mem[2].bytes,sizeof(mem[2].bytes),&cfg,&c)==SP_GAME_OK);}
    CHECK(sp_demo_console_execute(c,"help",out,sizeof(out)));
    CHECK(strstr(out,"1/5")!=NULL);
    CHECK(sp_demo_console_execute(c,"help 5",out,sizeof(out)));
    CHECK(strstr(out,"preset")!=NULL && strstr(out,"reset")!=NULL);
    CHECK(sp_demo_console_execute(c,"help upgrade",out,sizeof(out)));
    CHECK(strstr(out,"damage")!=NULL);
    CHECK(sp_demo_console_execute(c,"help keys",out,sizeof(out)));
    CHECK(strstr(out,"UP/DOWN")!=NULL);
    CHECK(!sp_demo_console_execute(c,"help mystery",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(c,"evolve pierce",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(c,"evolve reset",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"evolve plasma",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&old)==SP_GAME_OK);
    CHECK(same(a,b,"evolve preset plasma")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK);
    CHECK(snap.bolt_mode==SP_BOLT_BLAST && snap.evolution_stage==2 && snap.evolution_branch==4);
    CHECK(sp_game_debug_get_upgrade_stats(a,&stats)==SP_GAME_OK);
    CHECK(stats.levels[SP_UPGRADE_BLAST-1] && stats.levels[SP_UPGRADE_PLASMA_FIELD-1]);
    CHECK(!stats.levels[SP_UPGRADE_PIERCE-1]);
    CHECK(sp_demo_console_execute(a,"evolutions",out,sizeof(out)));
    CHECK(strstr(out,"BLAST")!=NULL && strstr(out,"PLASMA")!=NULL);
    CHECK(!sp_demo_console_execute(a,"evolve pierce",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"evolve preset lance",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"evolve cluster",out,sizeof(out)));
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK && snap.evolution_branch==4u);
    CHECK(same(a,b,"evolve nova")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK && snap.evolution_stage==3u);
    CHECK(!sp_demo_console_execute(a,"evolve nova",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"evolve preset nova",out,sizeof(out)));
    CHECK(same(a,b,"evolve hunt")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK && snap.drone_mode==SP_DRONE_HUNT);
    CHECK(same(a,b,"evolve reset")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK);
    CHECK(snap.bolt_mode==SP_BOLT_NORMAL && snap.drone_mode==SP_DRONE_ORBIT && snap.evolution_stage==0u);
    CHECK(same(a,b,"evolve preset lance")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK);
    CHECK(snap.bolt_mode==SP_BOLT_PIERCE && snap.evolution_stage==3 && snap.evolution_branch==1);
    CHECK(!sp_demo_console_execute(a,"evolve armor",out,sizeof(out)));
    CHECK(same(a,b,"evolve reset")==0);
    CHECK(same(a,b,"evolve pierce")==0);
    CHECK(same(a,b,"evolve armor")==0);
    CHECK(same(a,b,"evolve preset lance")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK && snap.evolution_branch==2u);
    CHECK(same(a,b,"evolve reset")==0);
    CHECK(same(a,b,"evolve preset cluster")==0);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK && snap.evolution_branch==3u);
    CHECK(same(a,b,"evolve preset nova")==0);
    CHECK(same(a,b,"evolve reset")==0);
    CHECK(!sp_demo_console_execute(a,"evolve preset nonsense",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"evolve preset lance extra",out,sizeof(out)));
    CHECK(!sp_demo_console_execute(a,"evolve unknown",out,sizeof(out)));
    CHECK(same(a,b,"upgrade damage 2")==0); /* basics remain intact */
    CHECK(sp_game_debug_get_upgrade_stats(a,&stats)==SP_GAME_OK);
    CHECK(stats.levels[SP_UPGRADE_BOLT_DAMAGE-1]==2u);
    for(i=0;i<9u;++i) CHECK(stats.levels[SP_UPGRADE_PIERCE-1u+i]==0u);
    CHECK(sp_game_get_snapshot(a,&snap)==SP_GAME_OK);
    CHECK(snap.tick==old.tick); /* command does not advance simulation */
    CHECK(sp_game_get_phase(a)==SP_GAME_PHASE_RUNNING);
    start.pressed=SP_INPUT_PAUSE;
    CHECK(sp_game_update(a,&start)==SP_GAME_OK);
    CHECK(sp_game_update(b,&start)==SP_GAME_OK);
    CHECK(same(a,b,"evolve preset plasma")==0);
    CHECK(sp_game_get_phase(a)==SP_GAME_PHASE_PAUSED);
    puts("V7Q console evolution/help/validation/determinism: OK");
    return 0;
}
