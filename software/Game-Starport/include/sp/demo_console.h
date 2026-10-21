#ifndef SP_DEMO_CONSOLE_H
#define SP_DEMO_CONSOLE_H
#include "sp/game.h"
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
/* ASCII developer console grammar: help [1..5|topic], status, weapons,
 * upgrades, evolutions, spawn TYPE N, god/ghost on/off, demo on/off,
 * demo count N, weapon bolt/drone/boost ARG, upgrade TYPE [1..20],
 * evolve NAME, evolve preset NAME, evolve reset, evolve list.
 * All editing commands require RUNNING or PAUSED phase. */
bool sp_demo_console_execute(sp_game *game, const char *line,
                             char *output, size_t output_capacity);
#ifdef __cplusplus
}
#endif
#endif
