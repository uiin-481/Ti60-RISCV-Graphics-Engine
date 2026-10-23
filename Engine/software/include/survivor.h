#ifndef SURVIVOR_H
#define SURVIVOR_H
#include <stdint.h>
#include "scene.h"

#define SV_WIDTH 960u
#define SV_HEIGHT 540u
#define SV_HZ 60u
#define SV_Q 256
#define SV_ENEMIES 4096u
#define SV_SHOTS 48u
#define SV_INSTANCES (SV_ENEMIES+SV_SHOTS+256u)
#define SV_TEXTURE_BYTES 65536u
#define SV_WORKSPACE_BYTES 40512u
enum { SV_LEFT=1,SV_RIGHT=2,SV_UP=4,SV_DOWN=8,SV_MELEE=16,
       SV_FIRE=32,SV_WAVE=64,SV_PAUSE=128,SV_RESTART=256 };
enum { SV_PLAYER,SV_ENEMY,SV_HEAVY,SV_FLASH,SV_BULLET,SV_SLASH,
       SV_WAVE_DOT,SV_AIM,SV_BAR,SV_RED,SV_CYAN,SV_DIGIT,
       SV_LETTER=SV_DIGIT+10,SV_DOT=SV_LETTER+26,SV_SLASH_CHAR,SV_DASH,SV_COLON,SV_PLUS,SV_ASSETS };
typedef struct {
    uint32_t fps10,logic_us,scene_us,render_us,instances,repeats,errors,step_us;
} sv_metrics_t;
typedef struct {
    int32_t x,y,old_x,old_y,vx,vy;
    uint32_t melee_tag,wave_tag;
    uint16_t hp;
    uint8_t alive;
    int8_t turn;
    uint16_t flash;
} sv_enemy_t;
typedef struct { int32_t x,y,vx,vy; uint16_t life,pad; } sv_shot_t;
typedef struct {
    uint32_t tick,revision,rng,kills,shots_fired,melee_casts,wave_casts;
    int32_t x,y,wave_x,wave_y;
    uint16_t hp,invincible,fire_cd,melee_cd,wave_cd,melee_left,wave_age;
    uint8_t facing,melee_dir,wave_dir,paused,dead,wave_active;
    uint16_t enemies,shots;
    uint16_t target_enemies,spawn_cursor;
    uint8_t god_mode,time_fraction;
    uint32_t contacts;
    sv_enemy_t enemy[SV_ENEMIES];
    sv_shot_t shot[SV_SHOTS];
} sv_game_t;
/* Durations use Q8 units of 1/60 second: 256 is one nominal tick.
 * Retain the conversion remainder so fractional elapsed time is never lost. */
static inline uint32_t sv_elapsed(uint64_t elapsed,uint32_t hz,uint32_t *remainder) {
    uint64_t scaled=elapsed*(SV_HZ*SV_Q)+*remainder;
    uint32_t duration=(uint32_t)(scaled/hz);
    *remainder=(uint32_t)(scaled%hz);return duration;
}
void sv_init(sv_game_t *g,uint32_t seed);
/* Bind aligned transient memory before initialization or stepping. May be reused for scene
 * binning between calls; it holds no persistent gameplay state. */
void sv_use_workspace(void *memory);
void sv_set_population(sv_game_t *g,unsigned target);
/* All weapons fire automatically on cooldown. Input controls movement,
 * pause and restart; melee/wave direction is fixed at each cast. */
void sv_step(sv_game_t *g,uint32_t held,uint32_t pressed,uint32_t duration);
#ifdef SV_PROFILE
extern uint32_t sv_profile_ticks[3];
extern uint32_t sv_profile_parts[4];
uint32_t sv_profile_clock(void);
#endif
/* Relative endpoints in pixels, including BOTH bodies' movement. */
int sv_contact(int32_t x0,int32_t y0,int32_t x1,int32_t y1,int32_t radius);
int sv_assets_init(engine_asset_t *a,void *pixels,uint32_t address,uint32_t capacity);
int sv_scene(const sv_game_t *g,const sv_metrics_t *metrics,engine_instance_t *v,uint32_t capacity);
#endif
