#ifndef TEST_ENEMY_GEOMETRY_CHECKS_H
#define TEST_ENEMY_GEOMETRY_CHECKS_H
#include "sp/game.h"
#include <stdio.h>

typedef struct test_enemy_geometry {
    sp_entity_view enemies[SP_GAME_MAX_ENEMIES];
    unsigned count;
    int invalid;
} test_enemy_geometry;

static bool test_collect_enemy(const sp_entity_view *v, void *user)
{
    test_enemy_geometry *g = (test_enemy_geometry *)user;
    if (!((v->kind >= SP_ENTITY_CHASER && v->kind <= SP_ENTITY_ARMORED) || v->kind == SP_ENTITY_STEALTH) ||
        (v->flags & SP_ENTITY_DYING)) return true;
    if (g->count == SP_GAME_MAX_ENEMIES) {g->invalid = 1; return false;}
    for (unsigned i = 0; i < g->count; ++i) {
        int64_t dx = (int64_t)v->x - g->enemies[i].x;
        int64_t dy = (int64_t)v->y - g->enemies[i].y;
        if (dx * dx + dy * dy < INT64_C(484) * 65536 * 65536) g->invalid = 1;
    }
    g->enemies[g->count++] = *v;
    return true;
}

static inline int test_enemy_spacing(const sp_game *game)
{
    test_enemy_geometry geometry = {0};
    sp_game_snapshot snapshot;
    if (sp_game_visit_entities(game, test_collect_enemy, &geometry) != SP_GAME_OK ||
        sp_game_get_snapshot(game, &snapshot) != SP_GAME_OK) return 0;
    return !geometry.invalid && geometry.count == snapshot.active_enemies;
}

/* A batch attempts each requested random location once. Occupied candidates
 * produce a truthful partial count, not overlapping bodies. Test fixtures
 * accept this contract while checking status, actual delta and geometry. */
static inline int test_spawn_batch(sp_game *game, sp_entity_kind kind, uint16_t requested, uint16_t *added)
{
    sp_game_snapshot before, after;
    sp_game_status status;
    if (sp_game_get_snapshot(game, &before) != SP_GAME_OK) return 0;
    status = sp_game_debug_spawn_enemies(game, kind, requested, added);
    if (sp_game_get_snapshot(game, &after) != SP_GAME_OK) return 0;
    return *added > 0 && *added <= requested &&
           status == (*added == requested ? SP_GAME_OK : SP_GAME_CAPACITY) &&
           after.active_enemies == before.active_enemies + *added && test_enemy_spacing(game);
}
#endif
