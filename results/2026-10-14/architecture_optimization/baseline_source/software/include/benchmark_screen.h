#ifndef BENCHMARK_SCREEN_H
#define BENCHMARK_SCREEN_H
#include "engine.h"
/* Draw the measured comparison table after timing has stopped. */
void benchmark_screen(engine_surface_t *surface,const uint32_t render_fps10[2],const uint32_t shown_fps10[2]);
#endif
