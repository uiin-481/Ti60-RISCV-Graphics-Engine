#include "enemy_geometry_checks.h"
#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#define CHECK(x) do { if (!(x)) { fprintf(stderr,"FAIL at %d: %s\n",__LINE__,#x); return 1; } } while(0)
typedef struct { SP_ALIGNAS_16 unsigned char bytes[512*1024]; } storage;
static int setup(storage *s, sp_game **out) {
    sp_game_config cfg; sp_input in={0};
    sp_game_config_default(&cfg);
    if (sp_game_init(s->bytes,sizeof(s->bytes),&cfg,out)!=SP_GAME_OK) return 0;
    in.pressed=SP_INPUT_CONFIRM;
    return sp_game_update(*out,&in)==SP_GAME_OK;
}
int main(void) {
    static storage a,b;
    sp_game *ga,*gb; sp_game_snapshot sa,sb; sp_input in={0}; char msg[200];
    CHECK(setup(&a,&ga) && setup(&b,&gb));
    CHECK(!sp_demo_console_execute(ga,"demo count 0",msg,sizeof(msg)));
    /* 演示目标上限为核心容量 SP_GAME_MAX_ENEMIES（768）。 */
    CHECK(!sp_demo_console_execute(ga,"demo count 769",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(ga,"demo count 768",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(ga,"demo count 300",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(gb,"demo count 300",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(ga,"demo on",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(gb,"demo on",msg,sizeof(msg)));
    for(int i=0;i<45;i++) { CHECK(sp_game_update(ga,&in)==SP_GAME_OK); CHECK(sp_game_update(gb,&in)==SP_GAME_OK); }
    CHECK(sp_game_get_snapshot(ga,&sa)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(gb,&sb)==SP_GAME_OK);
    CHECK(sa.demo_active && sa.demo_ghost_mode && sa.demo_target==300);
    /* Occupied spawn candidates are rejected. Verify actual legal bodies,
     * not a pre-collision population benchmark. */
    CHECK(sa.active_enemies > 0 && sa.active_enemies <= 310);
    CHECK(test_enemy_spacing(ga) && test_enemy_spacing(gb));
    CHECK(sa.state_hash==sb.state_hash);
    CHECK(sp_demo_console_execute(ga,"status",msg,sizeof(msg)));
    CHECK(strstr(msg,"Demo: ON")!=NULL);
    CHECK(sp_demo_console_execute(ga,"demo off",msg,sizeof(msg)));
    CHECK(sp_game_get_snapshot(ga,&sa)==SP_GAME_OK);
    CHECK(!sa.demo_active && !sa.demo_ghost_mode);
    CHECK(sp_demo_console_execute(ga,"god on",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(ga,"demo on",msg,sizeof(msg)));
    CHECK(sp_demo_console_execute(ga,"demo off",msg,sizeof(msg)));
    CHECK(sp_game_get_snapshot(ga,&sa)==SP_GAME_OK && sa.demo_ghost_mode);
    puts("demo autofill and state restoration: OK");
    return 0;
}
