#include "sp/game.h"
#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>

#define REQUIRE(e) do { if (!(e)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #e); return 1; } } while (0)
typedef struct { SP_ALIGNAS_16 unsigned char data[512 * 1024]; } aligned_game;
static aligned_game memory[4];

typedef struct stats {
    uint32_t enemy_hp;
    uint32_t enemy_count;
    uint32_t bolts;
} stats;
static bool measure(const sp_entity_view *v, void *state)
{
    stats *s = (stats *)state;
    if (v->kind >= SP_ENTITY_CHASER && v->kind <= SP_ENTITY_ARMORED) {
        s->enemy_hp += v->hp;
        ++s->enemy_count;
    }
    if (v->kind == SP_ENTITY_BOLT) ++s->bolts;
    return true;
}
static int create(unsigned idx, sp_game **out)
{
    sp_game_config cfg;
    sp_input start = {0};
    sp_game_config_default(&cfg);
    cfg.world_width = 1024;
    cfg.world_height = 768;
    cfg.gameplay_seed = 1234;
    cfg.visual_seed = 5678;
    if (sp_game_init(memory[idx].data, sizeof(memory[idx].data), &cfg, out) != SP_GAME_OK)
        return 0;
    start.pressed = SP_INPUT_CONFIRM;
    return sp_game_update(*out, &start) == SP_GAME_OK;
}
int main(void)
{
    sp_game *normal, *pierce, *pierce2, *blast;
    sp_game_snapshot sn, sp, sp2, sb;
    sp_input idle = {0};
    stats a = {0}, b = {0}, c = {0};
    uint16_t added;
    char feedback[220];
    int step;
    REQUIRE(create(0, &normal) && create(1, &pierce) &&
            create(2, &pierce2) && create(3, &blast));
    REQUIRE(!sp_demo_console_execute(normal, "weapon bolt bogus", feedback, sizeof(feedback)));
    REQUIRE(!sp_demo_console_execute(normal, "weapon drone attack", feedback, sizeof(feedback)));
    REQUIRE(!sp_demo_console_execute(normal, "weapon boost maybe", feedback, sizeof(feedback)));
    REQUIRE(!sp_demo_console_execute(normal, "weapon bolt pierce extra", feedback, sizeof(feedback)));
    REQUIRE(sp_game_debug_bolt_mode(normal, (sp_bolt_mode)200) == SP_GAME_INVALID_ARGUMENT);
    REQUIRE(sp_game_debug_drone_mode(normal, (sp_drone_mode)200) == SP_GAME_INVALID_ARGUMENT);
    REQUIRE(sp_demo_console_execute(pierce, "weapon bolt pierce", feedback, sizeof(feedback)));
    REQUIRE(sp_demo_console_execute(pierce2, "weapon bolt pierce", feedback, sizeof(feedback)));
    REQUIRE(sp_demo_console_execute(blast, "weapon bolt blast", feedback, sizeof(feedback)));
    REQUIRE(sp_demo_console_execute(pierce, "weapons", feedback, sizeof(feedback)));
    REQUIRE(strstr(feedback, "PIERCE") != NULL);
    REQUIRE(sp_demo_console_execute(pierce, "weapon drone hunt", feedback, sizeof(feedback)));
    REQUIRE(sp_demo_console_execute(pierce2, "weapon drone hunt", feedback, sizeof(feedback)));
    {
        sp_game_debug_upgrade_stats before, after;
        REQUIRE(sp_game_debug_get_upgrade_stats(pierce, &before) == SP_GAME_OK);
        REQUIRE(sp_demo_console_execute(pierce, "weapon boost on", feedback, sizeof(feedback)));
        REQUIRE(sp_game_debug_get_upgrade_stats(pierce, &after) == SP_GAME_OK);
        REQUIRE(memcmp(&before, &after, sizeof(before)) == 0);
    }
    REQUIRE(sp_demo_console_execute(pierce2, "weapon boost on", feedback, sizeof(feedback)));
    for (unsigned n = 0; n < 4; ++n) {
        sp_game *game = n == 0 ? normal : n == 1 ? pierce : n == 2 ? pierce2 : blast;
        REQUIRE(sp_game_debug_set_ghost(game, true) == SP_GAME_OK);
        REQUIRE(sp_game_debug_spawn_enemies(game, SP_ENTITY_CHASER, 160, &added) == SP_GAME_OK);
        REQUIRE(added == 160);
    }
    for (step = 0; step < 300; ++step) {
        REQUIRE(sp_game_update(normal, &idle) == SP_GAME_OK);
        REQUIRE(sp_game_update(pierce, &idle) == SP_GAME_OK);
        REQUIRE(sp_game_update(pierce2, &idle) == SP_GAME_OK);
        REQUIRE(sp_game_update(blast, &idle) == SP_GAME_OK);
        /* XP pickups can enter the normal 3-choice upgrade phase; resume
         * the simulation instead of silently measuring a paused game. */
        for (unsigned k = 0; k < 4; ++k) {
            sp_game *g = k == 0 ? normal : k == 1 ? pierce : k == 2 ? pierce2 : blast;
            if (sp_game_get_phase(g) == SP_GAME_PHASE_UPGRADE)
                REQUIRE(sp_game_select_upgrade(g, 0) == SP_GAME_OK);
        }
        if ((step % 20) == 0) {
            REQUIRE(sp_game_get_snapshot(pierce, &sp) == SP_GAME_OK);
            REQUIRE(sp_game_get_snapshot(pierce2, &sp2) == SP_GAME_OK);
            REQUIRE(sp.state_hash == sp2.state_hash);
        }
    }
    REQUIRE(sp_game_get_snapshot(normal, &sn) == SP_GAME_OK);
    REQUIRE(sp_game_get_snapshot(pierce, &sp) == SP_GAME_OK);
    REQUIRE(sp_game_get_snapshot(pierce2, &sp2) == SP_GAME_OK);
    REQUIRE(sp_game_get_snapshot(blast, &sb) == SP_GAME_OK);
    REQUIRE(sp.bolt_mode == SP_BOLT_PIERCE && sp.drone_mode == SP_DRONE_HUNT && sp.weapon_boost);
    REQUIRE(sb.bolt_mode == SP_BOLT_BLAST && !sb.weapon_boost);
    REQUIRE(sn.bolt_mode == SP_BOLT_NORMAL && sn.drone_mode == SP_DRONE_ORBIT && !sn.weapon_boost);
    REQUIRE(sp.state_hash == sp2.state_hash);
    REQUIRE(sp_game_visit_entities(normal, measure, &a) == SP_GAME_OK);
    REQUIRE(sp_game_visit_entities(pierce, measure, &b) == SP_GAME_OK);
    REQUIRE(sp_game_visit_entities(blast, measure, &c) == SP_GAME_OK);
    printf("V3 scenarios: normal score=%u hp=%u | pierce/hunt/boost score=%u hp=%u | blast score=%u hp=%u\n",
           sn.score, a.enemy_hp, sp.score, b.enemy_hp, sb.score, c.enemy_hp);
    REQUIRE(sp.score > sn.score || b.enemy_hp < a.enemy_hp);
    REQUIRE(sb.score > sn.score || c.enemy_hp < a.enemy_hp);
    REQUIRE(sp_demo_console_execute(pierce, "weapon boost off", feedback, sizeof(feedback)));
    REQUIRE(sp_demo_console_execute(pierce, "weapon bolt normal", feedback, sizeof(feedback)));
    REQUIRE(sp_demo_console_execute(pierce, "weapon drone orbit", feedback, sizeof(feedback)));
    REQUIRE(sp_game_get_snapshot(pierce, &sp) == SP_GAME_OK);
    REQUIRE(sp.bolt_mode == SP_BOLT_NORMAL && sp.drone_mode == SP_DRONE_ORBIT && !sp.weapon_boost);
    sp_game_reset(pierce);
    REQUIRE(sp_game_get_snapshot(pierce, &sp) == SP_GAME_OK);
    REQUIRE(!sp.bolt_mode && !sp.drone_mode && !sp.weapon_boost);
    /* Isolate projectile modes from boost and hunter, to avoid conflating
     * their gameplay impact with the separate demo damage multiplier. */
    REQUIRE(create(0, &normal) && create(1, &pierce) && create(3, &blast));
    REQUIRE(sp_game_debug_bolt_mode(pierce, SP_BOLT_PIERCE) == SP_GAME_OK);
    REQUIRE(sp_game_debug_bolt_mode(blast, SP_BOLT_BLAST) == SP_GAME_OK);
    for (unsigned k = 0; k < 3; ++k) {
        sp_game *g = k == 0 ? normal : k == 1 ? pierce : blast;
        REQUIRE(sp_game_debug_set_ghost(g, true) == SP_GAME_OK);
        REQUIRE(sp_game_debug_spawn_enemies(g, SP_ENTITY_CHASER, 240, &added) == SP_GAME_OK);
        REQUIRE(added == 240);
    }
    for (step = 0; step < 360; ++step) {
        REQUIRE(sp_game_update(normal, &idle) == SP_GAME_OK);
        REQUIRE(sp_game_update(pierce, &idle) == SP_GAME_OK);
        REQUIRE(sp_game_update(blast, &idle) == SP_GAME_OK);
        for (unsigned k = 0; k < 3; ++k) {
            sp_game *g = k == 0 ? normal : k == 1 ? pierce : blast;
            if (sp_game_get_phase(g) == SP_GAME_PHASE_UPGRADE)
                REQUIRE(sp_game_select_upgrade(g, 0) == SP_GAME_OK);
        }
    }
    REQUIRE(sp_game_get_snapshot(normal, &sn) == SP_GAME_OK);
    REQUIRE(sp_game_get_snapshot(pierce, &sp) == SP_GAME_OK);
    REQUIRE(sp_game_get_snapshot(blast, &sb) == SP_GAME_OK);
    a = (stats){0}; b = (stats){0}; c = (stats){0};
    REQUIRE(sp_game_visit_entities(normal, measure, &a) == SP_GAME_OK);
    REQUIRE(sp_game_visit_entities(pierce, measure, &b) == SP_GAME_OK);
    REQUIRE(sp_game_visit_entities(blast, measure, &c) == SP_GAME_OK);
    printf("V3 unboosted: normal score=%u hp=%u | pierce score=%u hp=%u | blast score=%u hp=%u\n",
           sn.score, a.enemy_hp, sp.score, b.enemy_hp, sb.score, c.enemy_hp);
    REQUIRE(sp.score > sn.score || b.enemy_hp < a.enemy_hp);
    REQUIRE(sb.score > sn.score || c.enemy_hp < a.enemy_hp);
    puts("weapon modes, AOE, unboosted damage and replay determinism OK");
    return 0;
}
