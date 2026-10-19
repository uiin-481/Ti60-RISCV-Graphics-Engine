#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include "survivor.h"

static sv_game_t game;
static struct { uint32_t before[4],data[SV_WORKSPACE_BYTES/4],after[4]; } memory;
static int check_bounds(int perimeter) {
    unsigned count=0;
    for(unsigned i=0;i<game.target_enemies;i++) if(game.enemy[i].alive) {
        const sv_enemy_t *e=&game.enemy[i];count++;
        if(e->x < -12*SV_Q || e->x > ((int)SV_WIDTH+12)*SV_Q ||
           e->y < -12*SV_Q || e->y > ((int)SV_HEIGHT+12)*SV_Q) {
            printf("ARENA_BOUNDS_FAIL slot=%u x=%ld y=%ld canvas=%ux%u\n",i,
                (long)e->x/SV_Q,(long)e->y/SV_Q,SV_WIDTH,SV_HEIGHT);return 1;
        }
        if(perimeter && e->x!=-12*SV_Q && e->x!=((int)SV_WIDTH+12)*SV_Q &&
           e->y!=-12*SV_Q && e->y!=((int)SV_HEIGHT+12)*SV_Q) return 2;
    }
    if(count!=game.enemies) return 3;
    for(unsigned i=0;i<4;i++) if(memory.before[i]!=0x13579bdf || memory.after[i]!=0x2468ace0) return 4;
    return 0;
}
int main(void) {
    for(unsigned i=0;i<4;i++) {memory.before[i]=0x13579bdf;memory.after[i]=0x2468ace0;}
    sv_use_workspace(memory.data);sv_init(&game,7);
    int code=check_bounds(1);if(code) return code;
    unsigned initial=game.enemies;
    for(unsigned i=0;i<180;i++) {
        sv_step(&game,(i<60 ? SV_RIGHT : i<120 ? SV_DOWN : SV_LEFT),0,SV_Q);
        code=check_bounds(0);if(code) return code;
    }
    sv_set_population(&game,0);
    if(game.enemies) return 5;
    sv_set_population(&game,64);code=check_bounds(1);if(code) return code;
    if(game.enemies!=64 || game.x<12*SV_Q || game.x>((int)SV_WIDTH-12)*SV_Q ||
       game.y<12*SV_Q || game.y>((int)SV_HEIGHT-12)*SV_Q) return 6;
    puts("ARENA_PASS 960x540 spawn_perimeter+movement+population+workspace_guards");
    printf("initial_spawn_count=%u\n",initial);return 0;
}
