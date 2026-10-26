/* 无限地图核心不变量：长距离移动、整步平移、碰撞网格、Boss 牵引与可复现性。 */
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../src/core/game.c"
#include "sp/aligned_storage.h"

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"INFINITE_CORE_FAIL %d: %s\n",__LINE__,#x); exit(1); } } while (0)
static SP_ALIGNAS_16 unsigned char storage[2][512 * 1024];
static unsigned rebases, boss_ticks, tethered_ticks;

static sp_game *start(unsigned slot)
{
    sp_game_config cfg;
    sp_game *game;
    sp_input input = {0, SP_INPUT_CONFIRM, 0};
    sp_game_config_default(&cfg);
    cfg.world_width = 1024; cfg.world_height = 768;
    cfg.max_enemies = 256; cfg.infinite_map = 1u;
    cfg.run_ticks = 1000000u;
    CHECK(sp_game_init(storage[slot], sizeof(storage[slot]), &cfg, &game) == SP_GAME_OK);
    CHECK(game->grid_columns == 64u && game->grid_rows == 48u && game->grid_column_shift == 6u);
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(game, true) == SP_GAME_OK);
    return game;
}

/* 独立于生产查询的全量检查：网格归属、敌人不重叠、所有坐标远离 Q16.16 上限。 */
static void invariant(const sp_game *game)
{
    uint16_t live[SP_GAME_MAX_ENEMIES];
    unsigned char seen[SP_GAME_MAX_ENTITIES] = {0};
    unsigned count = 0, links = 0;
    const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    int32_t px = sp_fixed_to_int(player->view.x), py = sp_fixed_to_int(player->view.y);
    CHECK(px >= 384 && px <= 640 && py >= 256 && py <= 512);
    for (uint32_t i = 1; i < game->entity_limit; ++i) {
        const sp_entity_slot *e = &game->entities[i];
        if (!e->alive) continue;
        CHECK(e->view.x > -sp_fixed_from_int(2048) && e->view.x < sp_fixed_from_int(3072));
        CHECK(e->view.y > -sp_fixed_from_int(2048) && e->view.y < sp_fixed_from_int(3072));
        if (e->pending_destroy || !sp_is_enemy_kind(e->view.kind)) continue;
        CHECK(count < SP_GAME_MAX_ENEMIES);
        for (unsigned j = 0; j < count; ++j) {
            const sp_entity_slot *other = &game->entities[live[j]];
            int64_t dx = (int64_t)e->view.x - other->view.x;
            int64_t dy = (int64_t)e->view.y - other->view.y;
            CHECK(dx * dx + dy * dy >= INT64_C(484) * 65536 * 65536);
        }
        live[count++] = (uint16_t)i;
    }
    for (unsigned cell = 0; cell < SP_GRID_CELL_COUNT; ++cell) {
        for (uint16_t i = game->grid_heads[cell]; i != SP_INVALID_SLOT; i = game->grid_next[i]) {
            const sp_entity_slot *e;
            CHECK(i < SP_GAME_MAX_ENTITIES && !seen[i]);
            seen[i] = 1; ++links; e = &game->entities[i];
            CHECK(e->alive && !e->pending_destroy && sp_is_enemy_kind(e->view.kind));
            CHECK(game->grid_cell[i] == cell);
            CHECK(sp_grid_cell_for_position(game, e->view.x, e->view.y) == cell);
        }
    }
    CHECK(links == count);
}

/* 斜向持续移动并定期冲刺；途中补满敌人、刷 Boss，并检查每一步。 */
static void run(sp_game *game, sp_game *twin)
{
    int64_t prev_abs_x = 0, prev_abs_y = 0, ox, oy;
    uint32_t tick;
    for (tick = 0; tick < 9000u; ++tick) {
        /* 静止段让敌人围上来以产生击杀；Boss 在第 5 段斜向奔跑时出现。 */
        static const sp_input_bits dirs[6] = {
            SP_INPUT_MOVE_RIGHT | SP_INPUT_MOVE_DOWN, SP_INPUT_MOVE_LEFT, 0,
            SP_INPUT_MOVE_UP, SP_INPUT_MOVE_RIGHT | SP_INPUT_MOVE_UP, 0 };
        sp_input in = {dirs[(tick / 1500u) % 6u], 0, 0};
        sp_fixed px, py;
        int64_t abs_x, abs_y;
        sp_game *g[2] = {game, twin};
        if (in.held && tick % 20u == 0u) in.pressed |= SP_INPUT_FOCUS;
        for (unsigned k = 0; k < 2u; ++k) {
            uint16_t spawned;
            if (sp_game_get_phase(g[k]) == SP_GAME_PHASE_UPGRADE)
                CHECK(sp_game_select_upgrade(g[k], 0u) == SP_GAME_OK);
            if (tick % 30u == 0u && tick < 6000u && sp_game_get_phase(g[k]) == SP_GAME_PHASE_RUNNING)
                (void)sp_game_debug_spawn_enemies(g[k], SP_ENTITY_CHASER, 24u, &spawned);
            if (tick == 6000u) CHECK(sp_game_debug_boss_spawn(g[k]) == SP_GAME_OK);
            CHECK(sp_game_update(g[k], &in) == SP_GAME_OK);
        }
        CHECK(game->state_hash == twin->state_hash);
        if (sp_game_get_phase(game) != SP_GAME_PHASE_RUNNING &&
            sp_game_get_phase(game) != SP_GAME_PHASE_UPGRADE) break;
        invariant(game);
        CHECK(sp_game_get_player_position(game, &px, &py) == SP_GAME_OK);
        CHECK(sp_game_get_world_origin(game, &ox, &oy) == SP_GAME_OK);
        abs_x = ox + px / SP_GAME_FIXED_ONE;
        abs_y = oy + py / SP_GAME_FIXED_ONE;
        /* 平移前后绝对位置连续：单步位移只来自移动或一次冲刺。 */
        if (tick) {
            CHECK(abs_x - prev_abs_x <= 80 && prev_abs_x - abs_x <= 80);
            CHECK(abs_y - prev_abs_y <= 80 && prev_abs_y - abs_y <= 80);
        }
        prev_abs_x = abs_x; prev_abs_y = abs_y;
        if (tick >= 6000u) {
            for (uint32_t i = 1; i < game->entity_limit; ++i) {
                const sp_entity_slot *b = &game->entities[i];
                if (!b->alive || b->pending_destroy || b->view.kind != SP_ENTITY_BOSS) continue;
                ++boss_ticks;
                CHECK(b->view.x - game->entities[0].view.x <= sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_X + 3));
                CHECK(game->entities[0].view.x - b->view.x <= sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_X + 3));
                CHECK(b->view.y - game->entities[0].view.y <= sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_Y + 3));
                CHECK(game->entities[0].view.y - b->view.y <= sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_Y + 3));
                if (b->view.x - game->entities[0].view.x >= sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_X) ||
                    game->entities[0].view.x - b->view.x >= sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_X))
                    ++tethered_ticks;
            }
        }
    }
    CHECK(tick == 9000u);
    CHECK(game->map_origin_x != 0 || game->map_origin_y != 0);
}

int main(void)
{
    sp_game *a = start(0), *b = start(1);
    run(a, b);
    /* 平移次数可由原点反推：每次恰好 256px。 */
    CHECK(a->map_origin_x % 256 == 0 && a->map_origin_y % 256 == 0);
    rebases = (unsigned)((a->map_origin_x < 0 ? -a->map_origin_x : a->map_origin_x) / 256);
    CHECK(boss_ticks > 1000u);
    CHECK(a->enemy_kill_events > 0u);
    printf("INFINITE_CORE_OK origin=(%" PRId64 ",%" PRId64 ") x_rebases>=%u boss_ticks=%u tethered=%u score=%u\n",
           a->map_origin_x, a->map_origin_y, rebases, boss_ticks, tethered_ticks, a->score);
    return 0;
}
