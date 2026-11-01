#ifndef SP_BOSS_JADE_ART_H
#define SP_BOSS_JADE_ART_H

#include <stdint.h>
#include "sp/boss_patterns.h"

/* V56_02: appearance only. All types share the existing 5px hit center.
 * The three directional forms use 32 baked bearings, avoiding new rotation
 * operations in the hardware command protocol. Round forms share one row. */
enum sp_boss_jade_kind {
    SP_BOSS_JADE_PEARL = 0,
    SP_BOSS_JADE_BLADE,
    SP_BOSS_JADE_FEATHER,
    SP_BOSS_JADE_SUN,
    SP_BOSS_JADE_TABLET,
    SP_BOSS_JADE_COUNT
};
#define SP_BOSS_JADE_SIDE 24u
#define SP_BOSS_JADE_FRAMES 2u
#define SP_BOSS_JADE_DIRECTIONS 32u
#define SP_BOSS_JADE_ATLAS_W 48u
#define SP_BOSS_JADE_ATLAS_H 2352u
#define SP_BOSS_JADE_UI_W 224u
#define SP_BOSS_JADE_UI_H 96u

static inline uint8_t sp_boss_jade_for_attack(uint8_t attack)
{
    switch(attack) {
    case SP_BOSS_ATTACK_AIMED:return SP_BOSS_JADE_BLADE;
    case SP_BOSS_ATTACK_PETAL:return SP_BOSS_JADE_FEATHER;
    case SP_BOSS_ATTACK_RING:return SP_BOSS_JADE_SUN;
    case SP_BOSS_ATTACK_SPIRAL:
    case SP_BOSS_ATTACK_DRIFT:return SP_BOSS_JADE_TABLET;
    default:return SP_BOSS_JADE_PEARL;
    }
}

static inline uint32_t sp_boss_jade_row(uint8_t kind,uint8_t direction)
{
    static const uint8_t base[SP_BOSS_JADE_COUNT]={0u,1u,33u,65u,66u};
    if(kind>=SP_BOSS_JADE_COUNT)kind=SP_BOSS_JADE_PEARL;
    return base[kind]+((kind==SP_BOSS_JADE_PEARL||kind==SP_BOSS_JADE_SUN)?0u:(direction&31u));
}

#endif
