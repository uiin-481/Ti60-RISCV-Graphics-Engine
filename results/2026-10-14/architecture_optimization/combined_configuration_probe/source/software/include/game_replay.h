#ifndef GAME_REPLAY_H
#define GAME_REPLAY_H
#include "game.h"
#define GAME_REPLAY_SEED 20260921u
#define GAME_REPLAY_TICKS 1800u
/* Versioned fixed input schedule; actual recording stores held mask per tick. */
uint32_t game_demo_input(uint32_t input_tick);
#endif
