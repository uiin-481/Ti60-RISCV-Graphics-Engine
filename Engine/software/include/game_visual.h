#ifndef GAME_VISUAL_H
#define GAME_VISUAL_H
#include "game_scene.h"
#include "frame_budget.h"
/* Dedicated history lives in CPU-owned DDR, never in an in-flight scene slot.
 * Generation/epoch/velocity discontinuities forbid interpolation/extrapolation.
 * Interactive policy moves friendly shots only; enemies/player stay authoritative. */
typedef struct { int32_t x,y,vx,vy; uint32_t handle; uint8_t alive,kind,predictable,pad; } game_visual_object_t;
typedef struct { uint32_t input_tick,logic_tick; game_visual_object_t objects[GAME_CAPACITY]; } game_visual_snapshot_t;
typedef struct { game_visual_snapshot_t *previous,*current; uint32_t valid; } game_visual_history_t;
typedef struct { uint32_t changed,max_error_q8; } game_visual_stats_t;
void game_visual_init(game_visual_history_t *h,game_visual_snapshot_t *a,game_visual_snapshot_t *b);
void game_visual_capture(game_visual_history_t *h,const game_t *g);
/* fraction is Q16 [0,65536], extrapolation is limited to one known logic step.
 * Returns an error before changing output for invalid history/mode. */
int game_visual_apply(const game_visual_history_t *h,const game_t *g,const engine_asset_t *assets,
    engine_instance_t *out,uint32_t count,uint32_t kind,uint32_t fraction,unsigned scale,game_visual_stats_t *stats);
#endif
