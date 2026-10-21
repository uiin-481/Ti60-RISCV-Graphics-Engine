#ifndef SP_HITSTOP_H
#define SP_HITSTOP_H

/* Presentation-side 2-tick hit-stop controller. It never mutates the game
 * core, so replays, combat timers and RISC-V simulation remain deterministic.
 * Rate limited to one freeze per 14 simulation ticks. */
#include "sp/game.h"

typedef struct sp_hitstop_state {
    uint32_t previous_events;
    uint64_t previous_tick;
    uint64_t next_allowed_tick;
    unsigned frozen_ticks;
} sp_hitstop_state;

static inline void sp_hitstop_observe(sp_hitstop_state *state,
                                      const sp_game_snapshot *snap)
{
    int restarted = snap->tick < state->previous_tick;
    if (restarted || snap->phase != SP_GAME_PHASE_RUNNING) {
        state->frozen_ticks = 0;
        state->next_allowed_tick = 0;
    }
    if (!restarted && snap->phase == SP_GAME_PHASE_RUNNING &&
        snap->enemy_hit_events != state->previous_events &&
        snap->tick >= state->next_allowed_tick) {
        state->frozen_ticks = 2;
        state->next_allowed_tick = snap->tick + 14u;
    }
    state->previous_events = snap->enemy_hit_events;
    state->previous_tick = snap->tick;
}

static inline int sp_hitstop_consume_tick(sp_hitstop_state *state)
{
    if (state->frozen_ticks == 0) return 0;
    --state->frozen_ticks;
    return 1;
}
#endif
