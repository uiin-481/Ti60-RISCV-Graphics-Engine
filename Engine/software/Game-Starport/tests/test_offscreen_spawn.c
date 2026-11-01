#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CHECK(x) do { if (!(x)) { fprintf(stderr, "OFFSCREEN_FAIL line=%d %s\n", __LINE__, #x); exit(1); } } while (0)
static SP_ALIGNAS_16 unsigned char storage[512 * 1024];
static sp_runtime runtime;
static uint16_t generations[SP_GAME_MAX_ENTITIES];
static unsigned births, entered, sides;

static bool check_enemy(const sp_entity_view *v, void *unused)
{
    int32_t x, y, half;
    bool outside;
    (void)unused;
    if (!((v->kind >= SP_ENTITY_CHASER && v->kind <= SP_ENTITY_ARMORED) ||
          v->kind == SP_ENTITY_STEALTH)) return true;
    x = v->x / SP_GAME_FIXED_ONE - runtime.view.camera_x + runtime.view.world_shake_x;
    y = v->y / SP_GAME_FIXED_ONE - runtime.view.camera_y + runtime.view.world_shake_y;
    /* 按实际贴图检查，重甲含出生时的护盾，不能只检查实体中心。 */
    half = v->kind == SP_ENTITY_ARMORED ? 32 : v->kind == SP_ENTITY_STEALTH ? 20 : 16;
    outside = x + half <= 0 || x - half >= SP_SCREEN_W ||
              y + half <= 0 || y - half >= SP_WORLD_H;
    if (generations[v->handle.index] != v->handle.generation) {
        if (!outside) fprintf(stderr, "visible birth: kind=%u screen=(%d,%d)\n", (unsigned)v->kind, x, y);
        CHECK(outside);
        generations[v->handle.index] = v->handle.generation;
        ++births;
        if (x + half <= 0) sides |= 1u;
        if (x - half >= SP_SCREEN_W) sides |= 2u;
        if (y + half <= 0) sides |= 4u;
        if (y - half >= SP_WORLD_H) sides |= 8u;
    } else if (!outside) ++entered;
    return true;
}

static void run_case(unsigned demo, unsigned fast)
{
    unsigned tick;
    uint8_t applied;
    births = entered = sides = 0;
    memset(generations, 0, sizeof(generations));
    CHECK(sp_runtime_init(&runtime, storage, sizeof(storage)) == 0);
    sp_runtime_input(&runtime, (sp_input){0, SP_INPUT_CONFIRM, 0});
    CHECK(sp_runtime_step(&runtime) == 0);
    CHECK(sp_game_debug_set_ghost(runtime.game, true) == SP_GAME_OK);
    if (fast) {
        CHECK(sp_game_debug_upgrade(runtime.game, SP_UPGRADE_MOVE_SPEED, 4, &applied) == SP_GAME_OK);
        CHECK(applied == 4);
    }
    if (demo) {
        /* 四种直接生成与演示自动补员都必须遵守同一个屏外规则。 */
        static const sp_entity_kind kinds[] = {
            SP_ENTITY_CHASER, SP_ENTITY_SPRINTER, SP_ENTITY_ARMORED, SP_ENTITY_STEALTH
        };
        for (unsigned i = 0; i < 4; ++i) {
            uint16_t added;
            sp_game_status status = sp_game_debug_spawn_enemies(runtime.game, kinds[i], 12, &added);
            CHECK(status == SP_GAME_OK || status == SP_GAME_CAPACITY);
            CHECK(added > 0);
            CHECK(sp_game_visit_entities(runtime.game, check_enemy, NULL) == SP_GAME_OK);
        }
        CHECK(sp_game_debug_demo_target(runtime.game, 384) == SP_GAME_OK);
        CHECK(sp_game_debug_demo(runtime.game, true) == SP_GAME_OK);
        runtime.snapshot_current = 0;
    }
    for (tick = 0; tick < 2400; ++tick) {
        static const sp_input_bits dirs[] = {
            SP_INPUT_MOVE_RIGHT, SP_INPUT_MOVE_LEFT,
            SP_INPUT_MOVE_DOWN, SP_INPUT_MOVE_UP,
            SP_INPUT_MOVE_RIGHT | SP_INPUT_MOVE_DOWN,
            SP_INPUT_MOVE_LEFT | SP_INPUT_MOVE_UP
        };
        /* 前段往返并连续冲刺，末段静止，确认已有敌人能够从边缘进入。 */
        sp_input input = {fast && tick < 1800 ? dirs[tick / 300] : 0,
                          fast && tick < 1800 && tick % 18 == 0 ? SP_INPUT_FOCUS : 0, 0};
        if (sp_game_get_phase(runtime.game) == SP_GAME_PHASE_UPGRADE) input.pressed |= SP_INPUT_CONFIRM;
        sp_runtime_input(&runtime, input);
        CHECK(sp_runtime_step(&runtime) == 0);
        CHECK(sp_game_visit_entities(runtime.game, check_enemy, NULL) == SP_GAME_OK);
    }
    CHECK(births >= 20 && sides == 15 && entered > 0);
    printf("OFFSCREEN_PASS demo=%u fast=%u births=%u entered=%u\n", demo, fast, births, entered);
}

int main(void)
{
    for (unsigned demo = 0; demo < 2; ++demo)
        for (unsigned fast = 0; fast < 2; ++fast) run_case(demo, fast);
    return 0;
}
