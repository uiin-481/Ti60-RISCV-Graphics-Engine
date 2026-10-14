#ifndef GAME_SCENE_H
#define GAME_SCENE_H
#include "game.h"
#include "scene.h"

enum { GAME_ASSET_PLAYER, GAME_ASSET_BOSS, GAME_ASSET_BULLET,
       GAME_ASSET_SHOT=6, GAME_ASSET_LIFE, GAME_ASSET_SKILL, GAME_ASSET_DIGIT,
       GAME_ASSET_PAUSE=19, GAME_ASSET_OVER, GAME_ASSET_BORDER,
       GAME_ASSET_MODE_NATIVE, GAME_ASSET_MODE_INTERP, GAME_ASSET_MODE_PREDICT,
       GAME_ASSET_MODE_STRESS, GAME_ASSET_COUNT };
#define GAME_INSTANCE_CAPACITY (GAME_CAPACITY+48u)
#define GAME_TEXTURE_CAPACITY 49152u
#define GAME_BACKGROUND 0x0841u
/* scale=1: 1280x720, scale=4: 320x180 CPU/RTL integration fixture.
 * Geometry is original code-generated artwork. No external image assets. */
int game_assets_init(engine_asset_t *assets, void *pixels, uint32_t pixel_address,
                     uint32_t byte_capacity, unsigned scale);
/* Output storage must be initialized before its first export, then may be
 * reused after the renderer releases it. Every returned record is complete;
 * unchanged metadata is retained to reduce write-through DDR transactions.
 * Returns instance count, or -4 without a submit-ready partial scene. */
int game_export(const game_t *g, const engine_asset_t *assets,
                engine_instance_t *instances, uint32_t capacity, unsigned scale);
#endif
