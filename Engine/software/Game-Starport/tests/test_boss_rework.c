/* Boss 重做的白盒检查：阶段线护盾、转场消弹、无敌窗口、破甲倍率、
 * 爆破路线伤 Boss、Boss 弹上限与火花回收。直接包含核心以访问内部状态。 */
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <stdio.h>
#define CHECK(x) do { if (!(x)) { fprintf(stderr, "BOSS_REWORK FAIL line %d: %s\n", __LINE__, #x); return 1; } } while (0)
static SP_ALIGNAS_16 unsigned char storage[512u * 1024u];

static int run(sp_game *game, unsigned n)
{
    sp_input input = {0};
    unsigned i;
    for (i = 0u; i < n; ++i) CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    return 0;
}

int main(void)
{
    sp_game *game;
    sp_game_config config;
    sp_input input = {0};
    sp_entity_slot *boss;
    sp_game_snapshot snap;
    uint32_t cancels, i, sparks = 0u;
    uint16_t hp;
    sp_game_config_default(&config);
    CHECK(sp_game_init(storage, sizeof(storage), &config, &game) == SP_GAME_OK);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game, &input) == SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(game, true) == SP_GAME_OK);
    CHECK(sp_game_debug_boss_spawn(game) == SP_GAME_OK);
    boss = sp_find_boss(game);
    CHECK(boss != NULL);

    /* 入场演出期间无敌。 */
    sp_damage_boss(game, boss, 100u);
    CHECK(boss->view.hp == SP_BOSS_MAX_HP);
    CHECK(run(game, SP_BOSS_ENTRY_TICKS + 30u) == 0);
    CHECK(game->boss_stage == 1u && game->boss_attack == SP_BOSS_ATTACK_LOCKDOWN);
    CHECK(game->boss_bullets_alive > 0u);

    /* 招式未放完：一发重击也只把血量压到 70% 阶段线，护盾吸收其余伤害。 */
    sp_damage_boss(game, boss, 5000u);
    CHECK(boss->view.hp == SP_BOSS_FLOOR_2 && game->boss_shielded == 1u);
    CHECK(game->boss_shield_hits == 1u);
    CHECK(run(game, 2u) == 0);
    CHECK(game->boss_stage == 1u && game->boss_transition == 0u);

    /* 招式轮完一遍后护盾解除：下一步转入第二段，场上弹幕全部变成火花。 */
    cancels = game->boss_cancel_events;
    game->boss_rotation_done = 1u;
    CHECK(run(game, 1u) == 0);
    CHECK(game->boss_stage == 2u && game->boss_shielded == 0u);
    CHECK(game->boss_transition == SP_BOSS_TRANSITION_TICKS - 1u);
    CHECK(game->boss_bullets_alive == 0u && game->boss_cancel_events == cancels + 1u);
    for (i = 1u; i < game->entity_limit; ++i) {
        const sp_entity_slot *s = &game->entities[i];
        CHECK(!s->alive || s->view.kind != SP_ENTITY_BOSS_BULLET);
        if (s->alive && s->view.kind == SP_ENTITY_EXPLOSION && s->view.sprite_id == SP_SPRITE_BOSS_SPARK)
            ++sparks;
    }
    CHECK(sparks > 0u);
    /* 转场期间无敌；火花 16 步内全部回收。 */
    hp = boss->view.hp;
    sp_damage_boss(game, boss, 100u);
    CHECK(boss->view.hp == hp);
    CHECK(run(game, SP_BOSS_TRANSITION_TICKS) == 0);
    for (i = 1u; i < game->entity_limit; ++i) {
        const sp_entity_slot *s = &game->entities[i];
        CHECK(!s->alive || s->view.kind != SP_ENTITY_EXPLOSION || s->view.sprite_id != SP_SPRITE_BOSS_SPARK);
    }
    CHECK(game->boss_attack == SP_BOSS_ATTACK_HELIX && game->boss_transition == 0u);

    /* 破甲：超过本段预期时长后每 4 秒 +0.25 倍，伤害随之放大。 */
    CHECK(game->boss_armor_q8 == 256u);
    game->boss_stage_ticks = sp_boss_expected_ticks[1] + SP_BOSS_ARMOR_STEP_TICKS - 1u;
    CHECK(run(game, 1u) == 0);
    CHECK(game->boss_armor_q8 == 256u + SP_BOSS_ARMOR_STEP_Q8);
    hp = boss->view.hp;
    sp_damage_boss(game, boss, 40u);
    CHECK(hp - boss->view.hp == 50u);

    /* 爆破弹打 Boss：溅射伤害和爆炸特效都结算到 Boss 身上。 */
    {
        sp_entity_slot bolt;
        memset(&bolt, 0, sizeof(bolt));
        bolt.view.x = boss->view.x;
        bolt.view.y = boss->view.y;
        bolt.damage = 20u;
        bolt.evolution_branch = 3u;
        boss->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
        hp = boss->view.hp;
        sp_blast_boss(game, boss, &bolt);
        CHECK(boss->view.hp < hp);
    }

    /* 弹幕上限：任意时刻 Boss 弹不超过 360 发。 */
    for (i = 0u; i < 1500u; ++i) {
        CHECK(run(game, 1u) == 0);
        CHECK(sp_game_get_snapshot(game, &snap) == SP_GAME_OK);
        CHECK(snap.boss_bullet_count <= SP_BOSS_BULLET_LIMIT);
    }
    puts("BOSS_REWORK shield lock, transition cancel, invulnerability, armor break, blast route, bullet cap: PASS");
    return 0;
}
