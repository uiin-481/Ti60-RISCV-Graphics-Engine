#ifndef GAME_H
#define GAME_H
#include <stdint.h>

#define GAME_HZ 60u
#define GAME_WIDTH 960
#define GAME_HEIGHT 720
#define GAME_Q 256
#define GAME_SLOT_BITS 11u
#define GAME_CAPACITY (1u << GAME_SLOT_BITS)
#define GAME_SLOT_MASK (GAME_CAPACITY-1u)
#define GAME_GENERATION_LIMIT (UINT32_MAX >> GAME_SLOT_BITS)
#define GAME_INVALID_HANDLE UINT32_MAX
#define GAME_MAX_SPEED (64 * GAME_Q)
#define GAME_MAX_DENSITY 6400u
enum { GAME_LEFT=1, GAME_RIGHT=2, GAME_UP=4, GAME_DOWN=8,
       GAME_SLOW=16, GAME_SHOOT=32, GAME_SKILL=64, GAME_PAUSE=128, GAME_RESTART=256 };
enum { GAME_ENEMY, GAME_SHOT };
enum { GAME_STRAIGHT, GAME_FAN, GAME_RING, GAME_SPIRAL };
enum { GAME_LINEAR, GAME_RETURN };
enum { GAME_PLAYING, GAME_OVER };

/* Q24.8 coordinates/velocities; one call is one 1/60 s input sample.
 * An 11-bit slot and 21-bit generation form a handle. No heap allocations. */
typedef struct {
    int32_t x, y, vx, vy;
    uint32_t generation;
    uint16_t life, age, position;
    uint8_t kind, pattern, behavior, grazed, alive;
} game_bullet_t;
typedef struct {
    game_bullet_t bullets[GAME_CAPACITY];
    uint16_t active[GAME_CAPACITY], free_slots[GAME_CAPACITY];
    uint32_t seed, rng, input_tick, logic_tick, previous_input;
    uint32_t score, grazes, spawned, dropped, hits, kills;
    int32_t player_x, player_y;
    uint16_t count, free_count, invincible, shot_cooldown, boss_hp, boss_wait;
    uint8_t lives, skills, paused, status;
    /* 100 = original emission density. God mode keeps collision work enabled. */
    uint16_t bullet_density;
    uint8_t god_mode, reserved;
} game_t;

/* Optional CLINT callback records total/spawn/collision ticks separately. */
typedef uint32_t (*game_clock_fn)(void);
typedef struct { uint32_t total, spawn, collision; } game_cost_t;
void game_init(game_t *g, uint32_t seed);
void game_step(game_t *g, uint32_t held, game_clock_fn clock, game_cost_t *cost);
/* Debounced edge input preserves short presses and two presses in adjacent ticks. */
void game_step_events(game_t *g, uint32_t held, uint32_t pressed, game_clock_fn clock, game_cost_t *cost);
uint32_t game_spawn(game_t *g, int32_t x, int32_t y, int32_t vx, int32_t vy,
                    uint16_t life, uint8_t kind, uint8_t pattern, uint8_t behavior);
const game_bullet_t *game_resolve(const game_t *g, uint32_t handle);
int game_remove(game_t *g, uint32_t handle);
uint32_t game_hash(const game_t *g);
/* Returns bit0 collision, bit1 graze. Relative Q8 segment; per-axis movement
 * <= 70 px, radius <= 32 px. Exact integer comparisons after bounding rejection. */
unsigned game_sweep(int32_t x0, int32_t y0, int32_t x1, int32_t y1,
                    uint32_t hit_radius, uint32_t graze_radius);

/* Rational fixed-step wall-clock accumulator. All due steps are retained.
 * Call with paused!=0 when paused/resuming to discard wall time spent paused. */
typedef struct { uint32_t last, hz, late_steps; uint64_t fraction; } game_timer_t;
void game_timer_init(game_timer_t *t, uint32_t now, uint32_t clock_hz);
uint32_t game_timer_due(game_timer_t *t, uint32_t now, int paused);
#endif
