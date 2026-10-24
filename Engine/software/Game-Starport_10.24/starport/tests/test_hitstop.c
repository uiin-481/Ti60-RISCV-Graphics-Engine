#include "sp/hitstop.h"
#include <stdio.h>
#include <string.h>
#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL line %d: %s\n", __LINE__, #c); return 1; } } while (0)
int main(void)
{
    sp_game_snapshot snap;
    sp_hitstop_state stop = {0};
    memset(&snap, 0, sizeof(snap));
    snap.phase = SP_GAME_PHASE_RUNNING;
    snap.tick = 50;
    sp_hitstop_observe(&stop, &snap);
    CHECK(!sp_hitstop_consume_tick(&stop));
    snap.enemy_hit_events = 1;
    ++snap.tick;
    sp_hitstop_observe(&stop, &snap);
    CHECK(sp_hitstop_consume_tick(&stop));
    CHECK(sp_hitstop_consume_tick(&stop));
    CHECK(!sp_hitstop_consume_tick(&stop));
    snap.enemy_hit_events = 2;
    snap.tick = 55;
    sp_hitstop_observe(&stop, &snap);
    CHECK(!sp_hitstop_consume_tick(&stop)); /* cooldown */
    snap.enemy_hit_events = 3;
    snap.tick = 65;
    sp_hitstop_observe(&stop, &snap);
    CHECK(sp_hitstop_consume_tick(&stop));
    snap.phase = SP_GAME_PHASE_PAUSED;
    sp_hitstop_observe(&stop, &snap);
    CHECK(!sp_hitstop_consume_tick(&stop));
    snap.phase = SP_GAME_PHASE_RUNNING;
    snap.tick = 0; /* restart */
    snap.enemy_hit_events = 0;
    sp_hitstop_observe(&stop, &snap);
    CHECK(!sp_hitstop_consume_tick(&stop));
    puts("hitstop pacing tests: OK");
    return 0;
}
