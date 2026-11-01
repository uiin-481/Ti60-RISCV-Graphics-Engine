#ifndef SP_BOSS_PATTERNS_H
#define SP_BOSS_PATTERNS_H

#include <stdbool.h>
#include <stdint.h>

/* One readable theme per 400-tick phrase, with A/B themes alternating.
 * 0..23: tell; 24..175: cast; 176..199: recover; 200..223: laser tell;
 * 224..240: laser; 241..399: recovery/rest. Phase entry pauses this clock. */
#define SP_BOSS_PATTERN_TICKS UINT32_C(400)
#define SP_BOSS_CAST_TELL_TICKS UINT32_C(24)
#define SP_BOSS_CAST_END UINT32_C(176)
#define SP_BOSS_LASER_TELL_BEGIN UINT32_C(200)
#define SP_BOSS_LASER_FIRE_BEGIN UINT32_C(224)
#define SP_BOSS_LASER_FIRE_END UINT32_C(241)
#define SP_BOSS_WEAKPOINT_BEGIN UINT32_C(245)
#define SP_BOSS_BULLET_BORN_TICKS UINT16_C(12)
/* 发射频率与弹池按模式区分；预警、休息和轨迹共用。 */
typedef struct sp_boss_emission {
    uint8_t fan_interval, aimed_interval, spiral_interval, petal_interval;
    uint8_t ring_interval, drift_interval, curtain_interval, aimed_count;
} sp_boss_emission;
static const sp_boss_emission sp_boss_normal_emission = {12,12,4,6,12,12,16,3};
static const sp_boss_emission sp_boss_demo_emission = {3,2,2,2,3,3,3,5};
#define SP_BOSS_BULLET_LIFETIME UINT16_C(300)
#define SP_BOSS_BULLET_CAPACITY UINT32_C(768)
#define SP_BOSS_DEMO_BULLET_CAPACITY UINT32_C(1664)
#define SP_BOSS_BULLET_CULL_DISTANCE INT32_C(900)
#define SP_BOSS_BULLET_KEEP_X INT32_C(640)
#define SP_BOSS_BULLET_KEEP_Y INT32_C(400)

enum sp_boss_attack_kind {
    SP_BOSS_ATTACK_NONE = 0,
    SP_BOSS_ATTACK_FAN = 1,
    SP_BOSS_ATTACK_SPIRAL = 2,
    SP_BOSS_ATTACK_RING = 3,
    SP_BOSS_ATTACK_LASER_TELL = 4,
    SP_BOSS_ATTACK_LASER = 5,
    SP_BOSS_ATTACK_AIMED = 6,
    SP_BOSS_ATTACK_PETAL = 7,
    SP_BOSS_ATTACK_DRIFT = 8
};

enum sp_boss_bullet_motion {
    SP_BOSS_BULLET_LINEAR = 0,
    SP_BOSS_BULLET_CURVE = 1,
    SP_BOSS_BULLET_DRIFT = 2
};

static inline uint8_t sp_boss_primary_attack(uint8_t phase, uint8_t variant)
{
    if (phase >= 3u) return variant ? SP_BOSS_ATTACK_DRIFT : SP_BOSS_ATTACK_RING;
    if (phase == 2u) return variant ? SP_BOSS_ATTACK_PETAL : SP_BOSS_ATTACK_SPIRAL;
    return variant ? SP_BOSS_ATTACK_AIMED : SP_BOSS_ATTACK_FAN;
}

static inline uint8_t sp_boss_attack_at(uint8_t phase, uint16_t cycle, uint8_t variant)
{
    if (cycle < SP_BOSS_CAST_END) return sp_boss_primary_attack(phase, variant);
    if (cycle >= SP_BOSS_LASER_TELL_BEGIN && cycle < SP_BOSS_LASER_FIRE_BEGIN)
        return SP_BOSS_ATTACK_LASER_TELL;
    if (cycle >= SP_BOSS_LASER_FIRE_BEGIN && cycle < SP_BOSS_LASER_FIRE_END)
        return SP_BOSS_ATTACK_LASER;
    return SP_BOSS_ATTACK_NONE;
}

static inline bool sp_boss_attack_is_warning(uint16_t cycle)
{
    return cycle < SP_BOSS_CAST_TELL_TICKS ||
        (cycle >= SP_BOSS_LASER_TELL_BEGIN && cycle < SP_BOSS_LASER_FIRE_BEGIN);
}

#endif
