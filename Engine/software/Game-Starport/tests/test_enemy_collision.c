#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../src/core/game.c"
#include "sp/aligned_storage.h"

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"COLLISION_FAIL %d: %s\n",__LINE__,#x); exit(1); } } while (0)
static SP_ALIGNAS_16 unsigned char storage[2][512 * 1024];
static unsigned invariant_steps;

static sp_game *start(unsigned slot)
{
    sp_game_config cfg;
    sp_game *game;
    sp_input input = {0, SP_INPUT_CONFIRM, 0};
    sp_game_config_default(&cfg);
    cfg.world_width = 1024; cfg.world_height = 768;
    CHECK(sp_game_init(storage[slot], sizeof(storage[slot]), &cfg, &game) == SP_GAME_OK);
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    game->demo_ghost_mode = 1;
    return game;
}

static sp_entity_slot *add(sp_game *game, sp_entity_kind kind, int x, int y)
{
    uint32_t i;
    CHECK(sp_spawn_enemy_at(game, kind, 17, x, y));
    for (i = 1; i < game->entity_limit; ++i) {
        sp_entity_slot *e = &game->entities[i];
        if (e->alive && !e->pending_destroy && e->view.kind == kind &&
            e->view.x == sp_fixed_from_int(x) && e->view.y == sp_fixed_from_int(y)) return e;
    }
    CHECK(0); return NULL;
}

/* Independent full-pair invariant: no production grid or segment predicate. */
static void invariant(const sp_game *game)
{
    uint16_t live[SP_GAME_MAX_ENEMIES];
    unsigned char seen[SP_GAME_MAX_ENTITIES] = {0};
    unsigned count = 0, links = 0;
    for (uint32_t i = 1; i < game->entity_limit; ++i) {
        const sp_entity_slot *e = &game->entities[i];
        if (!e->alive || e->pending_destroy || !sp_is_enemy_kind(e->view.kind)) continue;
        CHECK(count < SP_GAME_MAX_ENEMIES);
        CHECK(e->view.x >= sp_fixed_from_int(sp_world_min_x(game)) &&
              e->view.x <= sp_fixed_from_int(sp_world_max_x(game)));
        CHECK(e->view.y >= sp_fixed_from_int(sp_world_min_y(game)) &&
              e->view.y <= sp_fixed_from_int(sp_world_max_y(game)));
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
            CHECK((unsigned)(e->view.x / 65536 / 32) == cell % SP_GAME_GRID_COLUMNS);
            CHECK((unsigned)(e->view.y / 65536 / 32) == cell / SP_GAME_GRID_COLUMNS);
        }
    }
    CHECK(links == count);
    for (unsigned i = 0; i < count; ++i) CHECK(seen[live[i]]);
    {
        uint16_t counts[SP_ENTITY_BOSS_BULLET+1u] = {0};
        unsigned popups=0;
        for (uint32_t i=0;i<game->entity_limit;++i) {
            const sp_entity_slot *e=&game->entities[i];
            if (!e->alive || e->pending_destroy) continue;
            ++counts[sp_kind_group(e->view.kind)];
            if (e->view.kind==SP_ENTITY_EXPLOSION &&
                (e->view.sprite_id==SP_SPRITE_KILL_10 || e->view.sprite_id==SP_SPRITE_KILL_30)) ++popups;
        }
        CHECK(memcmp(counts,game->group_count,sizeof(counts))==0);
        CHECK(popups==game->score_popup_count);
    }
    ++invariant_steps;
}

static void test_spawn_and_lifecycle(void)
{
    sp_game *g = start(0);
    sp_entity_slot *a = add(g, SP_ENTITY_CHASER, 100, 200);
    uint16_t index = a->view.handle.index, generation = a->generation;
    CHECK(!sp_spawn_enemy_at(g, SP_ENTITY_CHASER, 0, 90, 200)); /* clamp then test */
    CHECK(!sp_spawn_enemy_at(g, SP_ENTITY_STEALTH, 0, 121, 200));
    CHECK(sp_spawn_enemy_at(g, SP_ENTITY_ARMORED, 0, 122, 200)); /* exact tangency */
    invariant(g);
    a->steering_side = -1;
    sp_mark_destroy(g, a);
    invariant(g);
    CHECK(sp_spawn_enemy_at(g, SP_ENTITY_SPRINTER, 0, 100, 200));
    sp_flush_destroyed(g);
    CHECK(sp_spawn_enemy_at(g, SP_ENTITY_CHASER, 0, 200, 200));
    CHECK(g->entities[index].generation != generation && g->entities[index].steering_side == 0);
    invariant(g);
    sp_game_reset(g);
    invariant(g);
    CHECK(sp_game_get_phase(g) == SP_GAME_PHASE_TITLE);
}

static void test_unblocked_speeds(void)
{
    const sp_entity_kind kinds[] = {SP_ENTITY_CHASER, SP_ENTITY_ARMORED, SP_ENTITY_SPRINTER, SP_ENTITY_STEALTH};
    const int directions[][2] = {{1,0},{-1,0},{0,1},{0,-1},{3,2},{-3,2},{3,-2},{-3,-2}};
    for (unsigned k = 0; k < 4; ++k) for (unsigned d = 0; d < 8; ++d) {
        sp_game *g = start(0);
        sp_entity_slot *e = add(g, kinds[k], 400, 300);
        int speed = kinds[k] == SP_ENTITY_SPRINTER ? 2 : 1;
        int dx = directions[d][0], dy = directions[d][1];
        int scale = abs(dx) > abs(dy) ? abs(dx) : abs(dy);
        sp_fixed vx = (sp_fixed)((int64_t)dx * speed * 65536 / scale);
        sp_fixed vy = (sp_fixed)((int64_t)dy * speed * 65536 / scale);
        g->entities[0].view.x = sp_fixed_from_int(400 + dx * 40);
        g->entities[0].view.y = sp_fixed_from_int(300 + dy * 40);
        e->cooldown = 100; e->behavior_timer = 100;
        sp_update_enemies(g);
        CHECK(e->view.vx == vx && e->view.vy == vy);
        CHECK(e->view.x == sp_fixed_from_int(400) + vx && e->view.y == sp_fixed_from_int(300) + vy);
        invariant(g);
    }
}

static void test_steering(void)
{
    sp_game *g = start(0);
    sp_entity_slot *a = add(g, SP_ENTITY_CHASER, 200, 300);
    add(g, SP_ENTITY_ARMORED, 222, 300);
    g->entities[0].view.x = sp_fixed_from_int(400); g->entities[0].view.y = sp_fixed_from_int(300);
    for (unsigned tick = 0; tick < 160; ++tick) {
        sp_fixed x = a->view.x, y = a->view.y;
        sp_normalized_velocity(a, &g->entities[0], 1, &a->view.vx, &a->view.vy);
        sp_enemy_move(g, a, true);
        CHECK(llabs((int64_t)a->view.x - x) <= 65536 && llabs((int64_t)a->view.y - y) <= 65536);
        invariant(g);
    }
    CHECK(a->view.x > sp_fixed_from_int(270)); /* actually pass the obstacle */
    g = start(0); a = add(g, SP_ENTITY_CHASER, 100, 200);
    add(g, SP_ENTITY_ARMORED, 100, 222);
    g->entities[0].view.x = sp_fixed_from_int(100); g->entities[0].view.y = sp_fixed_from_int(400);
    a->view.vy = 65536;
    sp_enemy_move(g, a, true);
    CHECK(a->view.x > sp_fixed_from_int(100)); /* wall blocks one tangent */
    invariant(g);
    g = start(0); a = add(g, SP_ENTITY_CHASER, 200, 300);
    add(g, SP_ENTITY_ARMORED, 222, 300);
    add(g, SP_ENTITY_ARMORED, 200, 278); add(g, SP_ENTITY_ARMORED, 200, 322);
    g->entities[0].view.x = sp_fixed_from_int(400); g->entities[0].view.y = sp_fixed_from_int(300);
    a->view.vx = 65536;
    sp_enemy_move(g, a, true);
    CHECK(a->view.x == sp_fixed_from_int(200) && a->view.y == sp_fixed_from_int(300));
    invariant(g);
}

static void test_dash(void)
{
    sp_game *g = start(0);
    sp_entity_slot *a = add(g, SP_ENTITY_SPRINTER, 200, 300);
    sp_entity_slot *b = add(g, SP_ENTITY_ARMORED, 224, 300);
    b->behavior_state = SP_ARMORED_STATE_LOCKED; b->behavior_timer = 100;
    g->entities[0].view.x = sp_fixed_from_int(400); g->entities[0].view.y = sp_fixed_from_int(300);
    a->behavior_state = SP_SPRINTER_WARNING; a->behavior_timer = 1;
    sp_update_enemies(g);
    CHECK(a->behavior_state == SP_SPRINTER_DASH && a->behavior_timer == 16);
    CHECK(a->view.x == sp_fixed_from_int(200) && a->view.vx == 6 * 65536 && !a->view.vy);
    g->entities[0].view.y = sp_fixed_from_int(500);
    for (unsigned tick = 0; tick < 5; ++tick) {
        sp_update_enemies(g);
        CHECK(a->view.x == sp_fixed_from_int(200) && !a->view.vy && !a->steering_side);
        invariant(g);
    }
    sp_mark_destroy(g, b); /* removal opens the path during the same dash */
    sp_update_enemies(g);
    CHECK(a->view.x == sp_fixed_from_int(206) && a->behavior_timer == 10 && !a->view.vy);
    for (unsigned tick = 0; tick < 10; ++tick) sp_update_enemies(g);
    CHECK(a->behavior_state == SP_SPRINTER_RECOVER && a->behavior_timer == 32);
    CHECK(!a->view.vx && !a->view.vy);
    invariant(g);
    /* Endpoints outside a disk must not allow a segment through its center. */
    g = start(0); a = add(g, SP_ENTITY_CHASER, 200, 300);
    add(g, SP_ENTITY_ARMORED, 250, 300);
    a->view.vx = 100 * 65536;
    sp_enemy_move(g, a, false);
    CHECK(a->view.x == sp_fixed_from_int(200));
    invariant(g);
}

static unsigned blink_effects(const sp_game *g)
{
    unsigned n = 0;
    for (uint32_t i = 1; i < g->entity_limit; ++i) {
        const sp_entity_slot *e = &g->entities[i];
        if (e->alive && e->view.kind == SP_ENTITY_EXPLOSION &&
            (e->view.sprite_id == SP_SPRITE_STEALTH_CLOAK_IN || e->view.sprite_id == SP_SPRITE_STEALTH_CLOAK_OUT)) ++n;
    }
    return n;
}

static void test_blink(void)
{
    sp_game *g = start(0);
    sp_entity_slot *a = add(g, SP_ENTITY_STEALTH, 200, 300);
    add(g, SP_ENTITY_ARMORED, 222, 300);
    CHECK(sp_enemy_blink(g, a, sp_fixed_from_int(244), sp_fixed_from_int(300)));
    invariant(g); /* jump over another enemy, including a grid boundary */
    CHECK(!sp_enemy_blink(g, a, sp_fixed_from_int(222), sp_fixed_from_int(300)));
    CHECK(a->view.x == sp_fixed_from_int(244));
    invariant(g);
    for (unsigned occupied = 0; occupied < 2; ++occupied) {
        uint32_t rng, random;
        int jitter_x, jitter_y;
        g = start(0); a = add(g, SP_ENTITY_STEALTH, 200, 300);
        g->entities[0].view.x = sp_fixed_from_int(400); g->entities[0].view.y = sp_fixed_from_int(300);
        for (uint32_t seed = 1;; ++seed) {
            rng = seed; random = sp_rng_next(&rng);
            jitter_x = (int)((random >> 8) % 17u) - 8;
            jitter_y = (int)((random >> 13) % 17u) - 8;
            if (jitter_x >= 2) {g->gameplay_rng = seed; break;}
        }
        if (occupied) {
            sp_entity_slot *b = add(g, SP_ENTITY_ARMORED, 222 + jitter_x, 300 + jitter_y);
            b->behavior_state = SP_ARMORED_STATE_LOCKED; b->behavior_timer = 100;
        }
        a->view.sprite_id = 1; a->behavior_timer = 1;
        sp_update_enemies(g);
        CHECK(g->gameplay_rng == rng);
        CHECK(a->behavior_timer == SP_STEALTH_BLINK_INTERVAL_TICKS && a->view.sprite_id == 0);
        CHECK(blink_effects(g) == (occupied ? 0u : 2u));
        CHECK(occupied ? llabs((int64_t)a->view.x - 200 * 65536) <= 65536 : a->view.x > 220 * 65536);
        CHECK(sp_grid_find_target(g, a, 0) == a);
        invariant(g);
    }
}

static void test_dense_and_replay(void)
{
    const sp_entity_kind kinds[] = {SP_ENTITY_CHASER, SP_ENTITY_SPRINTER, SP_ENTITY_ARMORED, SP_ENTITY_STEALTH};
    for (unsigned population_case = 0; population_case < 2; ++population_case) {
        unsigned population = population_case ? 768 : 96;
        sp_game *a = start(0), *b = start(1);
        for (unsigned i = 0; i < population; ++i) {
            add(a, kinds[i % 4], 110 + (int)(i % 32) * 24, 110 + (int)(i / 32) * 24);
            add(b, kinds[i % 4], 110 + (int)(i % 32) * 24, 110 + (int)(i / 32) * 24);
        }
        for (unsigned tick = 0; tick < 240; ++tick) {
            /* Reversing chains must not change the chosen blocker or side. */
            for (unsigned cell = 0; cell < SP_GRID_CELL_COUNT; ++cell) {
                uint16_t i = b->grid_heads[cell], previous = SP_INVALID_SLOT;
                while (i != SP_INVALID_SLOT) {
                    uint16_t next = b->grid_next[i]; b->grid_next[i] = previous; previous = i; i = next;
                }
                b->grid_heads[cell] = previous;
            }
            a->entities[0].view.x = b->entities[0].view.x = sp_fixed_from_int(400 + (int)(tick % 100));
            a->entities[0].view.y = b->entities[0].view.y = sp_fixed_from_int(350 + (int)(tick % 75));
            sp_update_enemies(a); sp_update_enemies(b); ++a->tick; ++b->tick;
            sp_update_effects(a); sp_update_effects(b); sp_flush_destroyed(a); sp_flush_destroyed(b);
            invariant(a); invariant(b);
            sp_refresh_hash(a); sp_refresh_hash(b);
            CHECK(a->state_hash == b->state_hash);
            CHECK(memcmp(a->entities, b->entities, sizeof(a->entities)) == 0);
        }
        printf("DENSE_PASS population=%u ticks=240 two_instances\n", population);
    }
    {
        sp_game *a = start(0), *b = start(1);
        sp_input input = {0};
        CHECK(sp_game_debug_demo_target(a, 96) == SP_GAME_OK && sp_game_debug_demo_target(b, 96) == SP_GAME_OK);
        CHECK(sp_game_debug_demo(a, true) == SP_GAME_OK && sp_game_debug_demo(b, true) == SP_GAME_OK);
        for (unsigned tick = 0; tick < 1200; ++tick) {
            input.held = 1u << ((tick / 100) % 4);
            input.pressed = tick == 200 || tick == 240 ? SP_INPUT_PAUSE : tick % 90 == 0 ? SP_INPUT_BURST : 0;
            if (a->phase == SP_GAME_PHASE_UPGRADE) input.pressed = SP_INPUT_CONFIRM;
            CHECK(sp_game_update(a, &input) == SP_GAME_OK && sp_game_update(b, &input) == SP_GAME_OK);
            invariant(a); invariant(b);
            CHECK(a->state_hash == b->state_hash);
            CHECK(memcmp(a, b, sizeof(*a)) == 0);
        }
        CHECK(a->enemy_hit_events > 0 && a->enemy_kill_events > 0);
        CHECK(sp_game_debug_boss_spawn(a) == SP_GAME_OK);
        invariant(a); /* pending mobs no longer block or remain in the grid */
        sp_game_reset(a); invariant(a);
    }
}

int main(int argc, char **argv)
{
    if (argc == 2 && strcmp(argv[1], "--geometry") == 0) {
        int64_t dx, dy, mx, my;
        while (scanf("%" SCNd64 " %" SCNd64 " %" SCNd64 " %" SCNd64, &dx,&dy,&mx,&my) == 4) {
            sp_enemy_sweep sweep = sp_enemy_prepare_sweep(mx,my);
            printf("%d\n", sp_enemy_segment_blocked(dx,dy,&sweep) ? 1 : 0);
        }
        return 0;
    }
    test_spawn_and_lifecycle(); test_unblocked_speeds(); test_steering();
    test_dash(); test_blink(); test_dense_and_replay();
    printf("COLLISION_PASS invariant_steps=%u speeds=32 steering dash blink lifecycle replay\n", invariant_steps);
    return 0;
}
