#ifndef GAME_HUD_H
#define GAME_HUD_H
#include "game_scene.h"
#include "frame_budget.h"
#define GAME_HUD_LABELS 6u
#define GAME_HUD_MAX_INSTANCES (GAME_HUD_LABELS*11u)
typedef struct {
    uint32_t render_fps, present_fps, frames, objects, underflows, read_errors;
    uint32_t anchored, samples;
    uint64_t first_present, render_sum;
} game_hud_t;
/* Immutable label textures; numeric instances reuse the game's digit atlas. */
int game_hud_assets(engine_asset_t *assets, void *pixels, uint32_t address,
                    uint32_t capacity, unsigned scale);
void game_hud_observe(game_hud_t *hud, const frame_record_t *record,
                      uint32_t core_hz, uint32_t pixel_hz);
/* Append to an owned scene only. Values describe the latest completed frames. */
int game_hud_export(const game_hud_t *hud, engine_instance_t *out,
                    uint32_t first, uint32_t capacity, unsigned scale, engine_tile_builder_t *builder);
#endif
