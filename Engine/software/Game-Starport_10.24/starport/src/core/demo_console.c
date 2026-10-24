#include "sp/demo_console.h"

#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <errno.h>

static bool sp_parse_amount(const char *value, unsigned long upper, unsigned long *out)
{
    char *end = NULL;
    unsigned long v;
    if (value == NULL || value[0] < '0' || value[0] > '9') return false;
    errno = 0;
    v = strtoul(value, &end, 10);
    if (errno != 0 || end == value || *end != '\0' || v < 1ul || v > upper)
        return false;
    *out = v;
    return true;
}

static sp_upgrade_id sp_parse_upgrade(const char *name)
{
    if (strcmp(name, "damage") == 0 || strcmp(name, "bolt") == 0)
        return SP_UPGRADE_BOLT_DAMAGE;
    if (strcmp(name, "rate") == 0 || strcmp(name, "firerate") == 0)
        return SP_UPGRADE_FIRE_RATE;
    if (strcmp(name, "count") == 0 || strcmp(name, "bullets") == 0)
        return SP_UPGRADE_BOLT_COUNT;
    if (strcmp(name, "hp") == 0 || strcmp(name, "maxhp") == 0)
        return SP_UPGRADE_MAX_HP;
    if (strcmp(name, "speed") == 0) return SP_UPGRADE_MOVE_SPEED;
    if (strcmp(name, "pickup") == 0) return SP_UPGRADE_PICKUP_RADIUS;
    if (strcmp(name, "drone") == 0) return SP_UPGRADE_DRONE;
    if (strcmp(name, "wave") == 0 || strcmp(name, "shockwave") == 0)
        return SP_UPGRADE_SHOCKWAVE;
    return (sp_upgrade_id)0;
}

/* New evolution names are deliberately short enough for the in-game input. */
static sp_upgrade_id sp_parse_evolution(const char *name)
{
    if (strcmp(name, "pierce") == 0) return SP_UPGRADE_PIERCE;
    if (strcmp(name, "blast") == 0) return SP_UPGRADE_BLAST;
    if (strcmp(name, "hunt") == 0) return SP_UPGRADE_HUNT_DRONE;
    if (strcmp(name, "rail") == 0 || strcmp(name, "spike") == 0) return SP_UPGRADE_RAIL_SPIKE;
    if (strcmp(name, "armor") == 0 || strcmp(name, "breaker") == 0) return SP_UPGRADE_ARMOR_BREAKER;
    if (strcmp(name, "cluster") == 0) return SP_UPGRADE_CLUSTER_BURST;
    if (strcmp(name, "plasma") == 0) return SP_UPGRADE_PLASMA_FIELD;
    if (strcmp(name, "lance") == 0) return SP_UPGRADE_RAIL_LANCE;
    if (strcmp(name, "nova") == 0) return SP_UPGRADE_NOVA_CHAIN;
    return (sp_upgrade_id)0;
}

static const char *sp_evolution_name(sp_upgrade_id id)
{
    switch (id) {
    case SP_UPGRADE_PIERCE: return "PIERCE";
    case SP_UPGRADE_BLAST: return "BLAST";
    case SP_UPGRADE_HUNT_DRONE: return "HUNT";
    case SP_UPGRADE_RAIL_SPIKE: return "RAIL SPIKE";
    case SP_UPGRADE_ARMOR_BREAKER: return "ARMOR BREAKER";
    case SP_UPGRADE_CLUSTER_BURST: return "CLUSTER BURST";
    case SP_UPGRADE_PLASMA_FIELD: return "PLASMA FIELD";
    case SP_UPGRADE_RAIL_LANCE: return "RAIL LANCE";
    case SP_UPGRADE_NOVA_CHAIN: return "NOVA CHAIN";
    default: return "UNKNOWN";
    }
}

static bool sp_console_help(const char *topic, char *out, size_t capacity)
{
    const char *message = NULL;
    if (strcmp(topic, "") == 0 || strcmp(topic, "1") == 0 || strcmp(topic, "index") == 0)
        message = "HELP 1/5: help 1..5|boss|keys. Commands: spawn, demo, god, weapon, upgrade, evolve, boss. status, weapons, upgrades, evolutions. TAB/F1 console.";
    else if (strcmp(topic, "2") == 0 || strcmp(topic, "spawn") == 0 || strcmp(topic, "demo") == 0)
        message = "HELP 2/5: spawn chaser|sprinter|armored|stealth N (1..768); god|ghost on/off; demo on/off; demo count N (1..600); status.";
    else if (strcmp(topic, "3") == 0 || strcmp(topic, "weapon") == 0)
        message = "HELP 3/5: weapon bolt normal|pierce|blast; weapon drone orbit|hunt; weapon boost on/off. weapons shows current modes; debug switches do NOT unlock evolution perks.";
    else if (strcmp(topic, "4") == 0 || strcmp(topic, "upgrade") == 0)
        message = "HELP 4/5: upgrade damage|rate|count|hp|speed|pickup|drone|wave|all [1..20]; aliases bolt,firerate,bullets,maxhp,shockwave (no space in firerate). upgrades lists stats.";
    else if (strcmp(topic, "5") == 0 || strcmp(topic, "evolve") == 0 || strcmp(topic, "evolution") == 0)
        message = "HELP 5/5: evolve list; evolve pierce|blast|hunt|rail|armor|cluster|plasma|lance|nova; evolve preset NAME (auto prerequisites); evolve reset. Route conflicts require reset.";
    else if (strcmp(topic, "boss") == 0)
        message = "BOSS: boss spawn (immediate), boss mode on/off (auto appears at 3:30 elapsed), boss phase 1/2/3, boss kill, boss status. SHIFT forward dash in current movement / facing direction. 3 Touhou phases.";
    else if (strcmp(topic, "keys") == 0)
        message = "KEYS: TAB/F1/Ctrl+Shift+C toggle; ENTER run; BACKSPACE edit; UP/DOWN recall commands; ESC close. Commands use lowercase; help works at title; game edits after ENTER.";
    if (!message) return false;
    (void)snprintf(out,capacity,"%s",message);
    return true;
}

static unsigned sp_upgrade_stat_value(const sp_game_debug_upgrade_stats *s,
                                      sp_upgrade_id id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return s->bolt_damage;
    case SP_UPGRADE_FIRE_RATE: return s->fire_interval;
    case SP_UPGRADE_BOLT_COUNT: return s->projectile_count;
    case SP_UPGRADE_MAX_HP: return s->player_max_hp;
    case SP_UPGRADE_MOVE_SPEED: return s->player_speed;
    case SP_UPGRADE_PICKUP_RADIUS: return s->pickup_radius;
    case SP_UPGRADE_DRONE: return s->drone_damage;
    case SP_UPGRADE_SHOCKWAVE: return s->shockwave_damage;
    default: return 0;
    }
}

bool sp_demo_console_execute(sp_game *game, const char *line,
                             char *output, size_t capacity)
{
    char word1[24] = {0}, word2[24] = {0}, word3[24] = {0}, extra[2] = {0};
    int count;
    if (game == NULL || line == NULL || output == NULL || capacity == 0)
        return false;
    output[0] = '\0';
    count = sscanf(line, " %23s %23s %23s %1s", word1, word2, word3, extra);
    if (count == EOF || count == 0) {
        (void)snprintf(output, capacity, "Type help for commands.");
        return false;
    }
    if (strcmp(word1, "help") == 0) {
        if (count <= 2 && sp_console_help(count == 2 ? word2 : "", output, capacity))
            return true;
        (void)snprintf(output, capacity,
                       "Help topics: 1..5, boss, spawn, demo, weapon, upgrade, evolve, keys.");
        return false;
    }
    if (strcmp(word1, "boss") == 0) {
        sp_game_status result = SP_GAME_INVALID_ARGUMENT;
        if (count == 1 || (count == 2 && strcmp(word2,"status") == 0)) {
            sp_game_snapshot snap;
            if (sp_game_get_snapshot(game, &snap) != SP_GAME_OK) return false;
            (void)snprintf(output, capacity,
                           "AEGIS-OMEGA: mode=%s phase=%u hp=%u/%u bullets=%u weak=%u victory=%u. help boss",
                           snap.boss_mode ? "ON" : "OFF", (unsigned)snap.boss_phase,
                           (unsigned)snap.boss_hp,(unsigned)snap.boss_max_hp,
                           (unsigned)snap.boss_bullet_count,(unsigned)snap.boss_weakpoint,
                           (unsigned)snap.boss_victory);
            return true;
        }
        if (count == 2 && strcmp(word2,"spawn") == 0)
            result = sp_game_debug_boss_spawn(game);
        else if (count == 2 && strcmp(word2,"kill") == 0)
            result = sp_game_debug_boss_kill(game);
        else if (count == 3 && strcmp(word2,"mode") == 0 &&
                 (strcmp(word3,"on") == 0 || strcmp(word3,"off") == 0))
            result = sp_game_debug_boss_mode(game, strcmp(word3,"on") == 0);
        else if (count == 3 && strcmp(word2,"phase") == 0 &&
                 word3[0] >= '1' && word3[0] <= '3' && word3[1] == '\0')
            result = sp_game_debug_boss_phase(game,(uint8_t)(word3[0]-'0'));
        (void)snprintf(output, capacity, result == SP_GAME_OK ?
                       "Boss command OK: %s %s. Use boss status." :
                       "Boss command unavailable. Use help boss. Start game first; phase needs live Boss.",
                       word2, word3);
        return result == SP_GAME_OK;
    }
    if (count == 1 && strcmp(word1, "status") == 0) {
        sp_game_snapshot snap;
        if (sp_game_get_snapshot(game, &snap) != SP_GAME_OK) return false;
        (void)snprintf(output, capacity, "Enemies: %u / %u | Ghost: %s | Demo: %s | Target: %u | Tick: %lu",
                       (unsigned)snap.active_enemies, (unsigned)SP_GAME_MAX_ENEMIES,
                       snap.demo_ghost_mode ? "ON" : "OFF",
                       snap.demo_active ? "ON" : "OFF", (unsigned)snap.demo_target, (unsigned long)snap.tick);
        return true;
    }
    if (count == 2 &&
        (strcmp(word1, "god") == 0 || strcmp(word1, "ghost") == 0) &&
        (strcmp(word2, "on") == 0 || strcmp(word2, "off") == 0)) {
        bool enabled = strcmp(word2, "on") == 0;
        if (sp_game_debug_set_ghost(game, enabled) != SP_GAME_OK) {
            (void)snprintf(output, capacity, "Start a game with ENTER first.");
            return false;
        }
        (void)snprintf(output, capacity, "Ghost + invincibility: %s", enabled ? "ON" : "OFF");
        return true;
    }
    if (strcmp(word1, "demo") == 0 && count == 2) {
        if (strcmp(word2, "on") == 0 || strcmp(word2, "off") == 0) {
            bool enabled = strcmp(word2, "on") == 0;
            if (sp_game_debug_demo(game, enabled) != SP_GAME_OK) {
                (void)snprintf(output, capacity, "Start a game first.");
                return false;
            }
            (void)snprintf(output, capacity, "Demo %s (auto refill + ghost).", enabled ? "ON" : "OFF");
            return true;
        }
    }
    if (strcmp(word1, "demo") == 0 && count == 3 && strcmp(word2, "count") == 0) {
        unsigned long amount;
        if (!sp_parse_amount(word3, 600ul, &amount)) {
            (void)snprintf(output, capacity, "Demo target must be 1..600.");
            return false;
        }
        if (sp_game_debug_demo_target(game, (uint16_t)amount) != SP_GAME_OK) {
            (void)snprintf(output, capacity, "Start a game first.");
            return false;
        }
        (void)snprintf(output, capacity, "Demo enemy target: %lu.", amount);
        return true;
    }
    if (count == 1 && strcmp(word1, "evolutions") == 0) {
        sp_game_snapshot snap;
        sp_game_debug_upgrade_stats stats;
        unsigned id;
        char owned[144];
        size_t written = 0u;
        if (sp_game_get_snapshot(game, &snap) != SP_GAME_OK ||
            sp_game_debug_get_upgrade_stats(game, &stats) != SP_GAME_OK) return false;
        owned[0] = '\0';
        for (id = SP_UPGRADE_PIERCE; id <= SP_UPGRADE_NOVA_CHAIN; ++id) {
            if (stats.levels[id - 1u]) {
                int count_written = snprintf(owned + written, sizeof(owned) - written,
                                             "%s%s", written ? "," : "",
                                             sp_evolution_name((sp_upgrade_id)id));
                if (count_written < 0 || (size_t)count_written >= sizeof(owned) - written) break;
                written += (size_t)count_written;
            }
        }
        (void)snprintf(output, capacity, "Evo stage:%u branch:%u unlocked:%s",
                       (unsigned)snap.evolution_stage, (unsigned)snap.evolution_branch,
                       owned[0] ? owned : "NONE");
        return true;
    }
    if (strcmp(word1, "evolve") == 0) {
        sp_upgrade_id id;
        bool preset = false;
        uint8_t unlocked = 0;
        sp_game_status status;
        const char *name;
        if (count == 1 || (count == 2 && strcmp(word2, "list") == 0)) {
            (void)snprintf(output, capacity,
                           "Evolve: pierce blast hunt rail armor cluster plasma lance nova | preset NAME | reset | evolutions (show owned). Help: help evolve");
            return true;
        }
        if (count == 2 && strcmp(word2, "reset") == 0) {
            status = sp_game_debug_evolve_reset(game);
            (void)snprintf(output, capacity,
                           status == SP_GAME_OK ? "Evolution reset: Bolt NORMAL, Drone ORBIT, perks cleared. Base stats untouched." : "Evolution reset requires RUNNING or PAUSED game.");
            return status == SP_GAME_OK;
        }
        if (count == 3 && strcmp(word2, "preset") == 0) {
            preset = true;
            name = word3;
        } else if (count == 2) {
            name = word2;
        } else {
            (void)snprintf(output, capacity, "Usage: evolve NAME | evolve preset NAME | evolve reset | evolve list");
            return false;
        }
        id = sp_parse_evolution(name);
        if (!id) {
            (void)snprintf(output, capacity, "Evolution names: pierce blast hunt rail armor cluster plasma lance nova");
            return false;
        }
        status = sp_game_debug_evolve(game, id, preset, &unlocked);
        if (status == SP_GAME_WRONG_PHASE) {
            (void)snprintf(output, capacity, "Start a game first (RUNNING/PAUSED); no XP/level needed for console evolution.");
            return false;
        }
        if (status != SP_GAME_OK) {
            (void)snprintf(output, capacity,
                           "Cannot unlock %s: already owned, missing prerequisite, or conflicting route. Try 'evolve preset %s'; 'evolve reset' to switch branches.",
                           sp_evolution_name(id), name);
            return false;
        }
        (void)snprintf(output, capacity, "%s unlocked (%u evolution steps). Type evolutions to inspect build.",
                       sp_evolution_name(id), (unsigned)unlocked);
        return true;
    }
    if (count == 1 && strcmp(word1, "weapons") == 0) {
        sp_game_snapshot snap;
        if (sp_game_get_snapshot(game, &snap) != SP_GAME_OK) return false;
        (void)snprintf(output, capacity, "Bolt:%s Drone:%s Boost:%s",
                       snap.bolt_mode == SP_BOLT_PIERCE ? "PIERCE" :
                       snap.bolt_mode == SP_BOLT_BLAST ? "BLAST" : "NORMAL",
                       snap.drone_mode == SP_DRONE_HUNT ? "HUNT" : "ORBIT",
                       snap.weapon_boost ? "ON" : "OFF");
        return true;
    }
    if (count == 3 && strcmp(word1, "weapon") == 0) {
        sp_game_status status = SP_GAME_INVALID_ARGUMENT;
        if (strcmp(word2, "bolt") == 0) {
            if (strcmp(word3, "normal") == 0) status = sp_game_debug_bolt_mode(game, SP_BOLT_NORMAL);
            else if (strcmp(word3, "pierce") == 0) status = sp_game_debug_bolt_mode(game, SP_BOLT_PIERCE);
            else if (strcmp(word3, "blast") == 0) status = sp_game_debug_bolt_mode(game, SP_BOLT_BLAST);
        } else if (strcmp(word2, "drone") == 0) {
            if (strcmp(word3, "orbit") == 0) status = sp_game_debug_drone_mode(game, SP_DRONE_ORBIT);
            else if (strcmp(word3, "hunt") == 0) status = sp_game_debug_drone_mode(game, SP_DRONE_HUNT);
        } else if (strcmp(word2, "boost") == 0) {
            if (strcmp(word3, "on") == 0) status = sp_game_debug_weapon_boost(game, true);
            else if (strcmp(word3, "off") == 0) status = sp_game_debug_weapon_boost(game, false);
        }
        if (status != SP_GAME_OK) {
            (void)snprintf(output, capacity,
                           "Usage: weapon bolt normal/pierce/blast; drone orbit/hunt; boost on/off (in game)");
            return false;
        }
        (void)snprintf(output, capacity, "Weapon %s: %s", word2, word3);
        return true;
    }
    if (count == 1 && strcmp(word1, "upgrades") == 0) {
        sp_game_debug_upgrade_stats stats;
        if (sp_game_debug_get_upgrade_stats(game, &stats) != SP_GAME_OK)
            return false;
        (void)snprintf(output, capacity,
                       "Dmg:%u Rate:%u Count:%u HP:%u Speed:%u Pickup:%u Drone:%u Wave:%u/CD:%u",
                       (unsigned)stats.bolt_damage, (unsigned)stats.fire_interval,
                       (unsigned)stats.projectile_count, (unsigned)stats.player_max_hp,
                       (unsigned)stats.player_speed, (unsigned)stats.pickup_radius,
                       (unsigned)stats.drone_damage, (unsigned)stats.shockwave_damage,
                       (unsigned)stats.shockwave_interval);
        return true;
    }
    if ((count == 2 || count == 3) && strcmp(word1, "upgrade") == 0) {
        sp_upgrade_id id;
        unsigned long requested = 1ul;
        unsigned total = 0;
        unsigned before_value, after_value;
        uint8_t applied;
        sp_game_status result;
        sp_game_debug_upgrade_stats before, after;
        if (count == 3 && !sp_parse_amount(word3, 20ul, &requested)) {
            (void)snprintf(output, capacity, "Levels must be 1..20.");
            return false;
        }
        if (sp_game_get_phase(game) != SP_GAME_PHASE_RUNNING &&
            sp_game_get_phase(game) != SP_GAME_PHASE_PAUSED) {
            (void)snprintf(output, capacity, "Start a game first (not while choosing upgrades).");
            return false;
        }
        if (strcmp(word2, "all") == 0) {
            unsigned id_num;
            unsigned affected = 0;
            for (id_num = 1; id_num <= (unsigned)SP_UPGRADE_SHOCKWAVE; ++id_num) {
                applied = 0;
                result = sp_game_debug_upgrade(game, (sp_upgrade_id)id_num,
                                               (uint8_t)requested, &applied);
                if (result != SP_GAME_OK && result != SP_GAME_CAPACITY)
                    return false;
                total += (unsigned)applied;
                if (applied != 0) ++affected;
            }
            (void)snprintf(output, capacity,
                           "Upgrade all x%lu: %u effective levels across %u stats (caps respected).",
                           requested, total, affected);
            return total != 0;
        }
        id = sp_parse_upgrade(word2);
        if (id == 0) {
            (void)snprintf(output, capacity, "Types: damage rate count hp speed pickup drone wave, all");
            return false;
        }
        if (sp_game_debug_get_upgrade_stats(game, &before) != SP_GAME_OK)
            return false;
        applied = 0;
        result = sp_game_debug_upgrade(game, id, (uint8_t)requested, &applied);
        if (result != SP_GAME_OK && result != SP_GAME_CAPACITY) return false;
        if (sp_game_debug_get_upgrade_stats(game, &after) != SP_GAME_OK)
            return false;
        before_value = sp_upgrade_stat_value(&before, id);
        after_value = sp_upgrade_stat_value(&after, id);
        (void)snprintf(output, capacity,
                       "%s: +%u/%lu levels (Lv%u), value %u->%u%s",
                       word2, (unsigned)applied, requested,
                       (unsigned)after.levels[id - 1u], before_value, after_value,
                       applied < requested ? " [CAP]" : "");
        return applied != 0;
    }
    if (count == 3 && strcmp(word1, "spawn") == 0) {
        sp_entity_kind kind;
        char *end = NULL;
        unsigned long requested;
        uint16_t added = 0;
        sp_game_status status;
        if (strcmp(word2, "chaser") == 0) kind = SP_ENTITY_CHASER;
        else if (strcmp(word2, "sprinter") == 0) kind = SP_ENTITY_SPRINTER;
        else if (strcmp(word2, "armored") == 0) kind = SP_ENTITY_ARMORED;
        else if (strcmp(word2, "stealth") == 0) kind = SP_ENTITY_STEALTH;
        else {
            (void)snprintf(output, capacity, "Unknown enemy type: %s", word2);
            return false;
        }
        errno = 0;
        requested = strtoul(word3, &end, 10);
        if (errno != 0 || end == word3 || *end != '\0' ||
            word3[0] < '0' || word3[0] > '9' ||
            requested < 1ul || requested > SP_GAME_MAX_ENEMIES) {
            (void)snprintf(output, capacity, "Count must be 1..768.");
            return false;
        }
        status = sp_game_debug_spawn_enemies(game, kind, (uint16_t)requested, &added);
        if (status == SP_GAME_WRONG_PHASE) {
            (void)snprintf(output, capacity, "Start a game with ENTER first.");
            return false;
        }
        (void)snprintf(output, capacity, "Spawned %u/%lu %s (total limit 768).",
                       (unsigned)added, requested, word2);
        return status == SP_GAME_OK;
    }
    (void)snprintf(output, capacity, "Invalid command. Try: help");
    return false;
}
