#ifndef BITBLT_DEMO_H
#define BITBLT_DEMO_H
#include "scene.h"
#define DEMO_WIDTH 960u
#define DEMO_HEIGHT 1080u
#define DEMO_PICTURE_WIDTH 768u
#define DEMO_PICTURE_HEIGHT 640u
#define DEMO_HUD_HEIGHT 192u
#define DEMO_MAX_COUNT 4096u
#define DEMO_DEFAULT_COUNT 1024u
#define DEMO_PHASES 128u
#define DEMO_ASSETS 18u
#define DEMO_HUD_ASSET 16u
#define DEMO_BASIC_ASSET 17u
#define DEMO_TILE_COUNT (((DEMO_WIDTH+ENGINE_LAYOUT_TILE_SIZE-1u)/ENGINE_LAYOUT_TILE_SIZE)*((DEMO_HEIGHT+ENGINE_LAYOUT_TILE_SIZE-1u)/ENGINE_LAYOUT_TILE_SIZE))
#define DEMO_REF_CAPACITY (4u*DEMO_MAX_COUNT+((DEMO_WIDTH+63u)/64u)*((DEMO_HUD_HEIGHT+63u)/64u))
#define DEMO_KEY 0xf81fu
#define DEMO_BACKGROUND 0x0843u
/* Independent, atomic demo packet: AA 70 count_lo count_hi flags crc8.
 * flags: bit0 particles; bits1..2 size (8,16,32,64); bit3 concentrated;
 * bits4..5 speed (half,normal,double); bit6 paused; bit7 must be zero.
 * AA 71 00 00 00 crc8 resets to defaults. */
typedef struct { uint16_t count; uint8_t size, concentrated, mode, speed, paused; } demo_config_t;
typedef struct { uint8_t bytes[6], used; uint32_t accepted, rejected; } demo_serial_t;
typedef struct {
    uint32_t fps10, render_us, render_max_us, submit_us, prepare_us, repeats, errors;
} demo_metrics_t;
demo_config_t demo_default(void);
int demo_config_decode(demo_config_t *out,uint32_t count,uint32_t flags);
uint32_t demo_config_flags(const demo_config_t *c);
int demo_serial_feed(demo_serial_t *s,uint8_t byte,demo_config_t *out);
void demo_assets(engine_asset_t *a,void *pixels,uint32_t address,uint32_t hud);
void demo_instances(const demo_config_t *c,unsigned phase,engine_instance_t *v);
void demo_hud(uint16_t *pixels,const demo_config_t *c,const demo_metrics_t *m,unsigned cpu);
void demo_picture(uint16_t *pixels,unsigned variant);
enum { DEMO_SOURCE_NONE,DEMO_SOURCE_PICTURE0,DEMO_SOURCE_PICTURE1,DEMO_SOURCE_SPRITE,DEMO_SOURCE_HUD };
typedef struct {
    unsigned op,source;
    int x,y;
    unsigned width,height,color,alpha,key;
} demo_rect_t;
#define DEMO_BASIC_COMMANDS 18u
unsigned demo_basic_commands(unsigned phase,demo_rect_t *commands);
#endif
