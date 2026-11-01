#ifndef BITBLT_DEMO_H
#define BITBLT_DEMO_H
#include "scene.h"
#define DEMO_WIDTH 960u
#define DEMO_HEIGHT 1080u
#define DEMO_PICTURE_WIDTH 768u
#define DEMO_PICTURE_HEIGHT 640u
#define DEMO_HUD_HEIGHT 192u
#define DEMO_MAX_COUNT 4096u
#define DEMO_STRESS_MAX_COUNT 32768u
#define DEMO_STRESS_ADDRESS 0x5000000u
#define DEMO_STRESS_LIMIT 0x5300000u
#define DEMO_STRESS_HUD_REFS 45u
#define DEMO_DEFAULT_COUNT 32u
#define DEMO_PHASES 128u
#define DEMO_ASSETS 120u
#define DEMO_HUD_ASSET 16u
#define DEMO_LABEL_ASSET 17u
#define DEMO_TREE_ASSET 18u
#define DEMO_BAND_ASSET 19u
#define DEMO_GALAXY_ASSET 22u
#define DEMO_CORE_ASSET 86u
#define DEMO_STAR_ASSET 87u
/* 粒子压力尺寸 8/16/24/32：16、24 复用星河纹理，8 与 32 各 16 个独立纹理。 */
#define DEMO_STRESS_ASSET 88u
#define DEMO_DECOR_COUNT 191u
#define DEMO_MAX_INSTANCES (DEMO_MAX_COUNT+DEMO_DECOR_COUNT+1u)
#define DEMO_MOTION_PHASES 1024u
#define DEMO_NIGHT_ADDRESS 0xd00000u
#define DEMO_LANDSCAPE_PHASES 8192u
#define DEMO_LANDSCAPE_BASE_DAY 0x1100000u
#define DEMO_LANDSCAPE_BASE_NIGHT 0x1200000u
#define DEMO_LANDSCAPE_DISC 0x1400000u
#define DEMO_EXTRA_ADDRESS 0xf00000u
#define DEMO_EXTRA_BYTES 0x100000u
#define DEMO_EXTRA_USED 889216u
#define DEMO_TILE_COUNT (((DEMO_WIDTH+ENGINE_LAYOUT_TILE_SIZE-1u)/ENGINE_LAYOUT_TILE_SIZE)*((DEMO_HEIGHT+ENGINE_LAYOUT_TILE_SIZE-1u)/ENGINE_LAYOUT_TILE_SIZE))
#define DEMO_REF_CAPACITY (4u*(DEMO_MAX_COUNT+DEMO_DECOR_COUNT)+((DEMO_WIDTH+63u)/64u)*((DEMO_HUD_HEIGHT+63u)/64u))
#define DEMO_KEY 0xf81fu
#define DEMO_BACKGROUND 0x10e5u
/* Atomic v2 packet: AA 72 followed by three little-endian 24-bit words and CRC8.
 * AA 73 followed by nine zero bytes and CRC8 resets to defaults.
 * Word0=count | flags<<16; word1=width | height<<10 | test<<20 |
 * picture<<22 | key_enable<<23; word2=color | alpha<<16. */
enum { DEMO_TEST_OVERVIEW, DEMO_TEST_LANDSCAPE, DEMO_TEST_WAVE, DEMO_TEST_GALAXY, DEMO_TEST_STRESS };
typedef struct {
    uint16_t count;
    uint8_t size, concentrated, mode, speed, paused;
    uint16_t width, height, color;
    uint8_t alpha, test, picture, key_enable;
} demo_config_t;
typedef struct { uint8_t bytes[12], used; uint32_t accepted, rejected; } demo_serial_t;
typedef struct {
    uint32_t fps10, render_us, render_max_us, submit_us, prepare_us, repeats, errors;
} demo_metrics_t;
demo_config_t demo_default(void);
int demo_config_decode(demo_config_t *out,uint32_t count,uint32_t flags,uint32_t details,uint32_t style);
uint32_t demo_config_flags(const demo_config_t *c);
uint32_t demo_config_details(const demo_config_t *c);
uint32_t demo_config_style(const demo_config_t *c);
int demo_serial_feed(demo_serial_t *s,uint8_t byte,demo_config_t *out);
void demo_assets(engine_asset_t *a,void *pixels,uint32_t address,uint32_t hud);
void demo_scene_assets(engine_asset_t *a,void *pixels,uint32_t address);
void demo_instances(const demo_config_t *c,unsigned phase,engine_instance_t *v);
unsigned demo_instance_count(const demo_config_t *c);
/* 星系主精灵与相位无关的预计算项，16 字节，按绘制顺序排列。 */
typedef struct {
    uint16_t radius,angle;
    int8_t scatter,offset_y;
    uint8_t half,asset,alpha,arm,reserved[6];
} demo_galaxy_sprite_t;
void demo_galaxy_prepare(const demo_config_t *c,demo_galaxy_sprite_t *sprites);
void demo_instances_prepared(const demo_config_t *c,unsigned phase,engine_instance_t *v,const demo_galaxy_sprite_t *sprites);
unsigned demo_stress_stride(const demo_config_t *c);
unsigned demo_stress_headers(const demo_config_t *c);
unsigned demo_stress_refs(const demo_config_t *c);
unsigned demo_stress_bytes(const demo_config_t *c);
void demo_stress_prepare(const demo_config_t *c,void *phases);
void demo_stress_update(const demo_config_t *c,unsigned phase,void *memory,unsigned slot);
unsigned demo_stress_bins(const demo_config_t *c,unsigned phase,void *memory,unsigned slot);
unsigned demo_motion_phase(const demo_config_t *c,unsigned phase,uint32_t sequence);
int demo_sine(unsigned phase);
uint16_t demo_mix(uint16_t foreground,uint16_t background,unsigned alpha);
uint16_t demo_dither_rgb(uint32_t color,unsigned x,unsigned y);
void demo_hud(uint16_t *pixels,const demo_config_t *c,const demo_metrics_t *m,unsigned cpu);
void demo_hud_metrics(uint16_t *pixels,const demo_config_t *c,const demo_metrics_t *m);
void demo_picture(uint16_t *pixels,unsigned variant);
void demo_picture_base(uint16_t *pixels,unsigned variant,unsigned dither);
int demo_landscape_sine(unsigned phase);
void demo_landscape_prepare(void *base_day,void *base_night,void *disc);
int demo_landscape_update(const demo_config_t *config,unsigned phase);
engine_surface_t demo_landscape_surface(void);
engine_surface_t demo_landscape_disc_surface(void);
enum { DEMO_SOURCE_NONE,DEMO_SOURCE_PICTURE0,DEMO_SOURCE_PICTURE1,DEMO_SOURCE_LABEL,DEMO_SOURCE_HUD };
#define DEMO_SOURCE_ICON 5u
#define DEMO_SOURCE_NIGHT 6u
#define DEMO_SOURCE_TREE 7u
#define DEMO_SOURCE_BAND 8u
#define DEMO_SOURCE_LANDSCAPE_DAY 11u
#define DEMO_SOURCE_DISC 12u
#define DEMO_SOURCE_COUNT 13u
#define DEMO_ICON_ASSET 4u /* Existing 16x16 keyed texture. */
typedef struct {
    unsigned op,source;
    int x,y;
    unsigned width,height,color,alpha,key;
    unsigned source_x,source_y;
} demo_rect_t;
static inline engine_surface_t demo_source_view(const demo_rect_t *r,const engine_surface_t *sources) {
    engine_surface_t s=sources[r->source];
    s.address+=r->source_y*s.stride+r->source_x*2u;
    s.width-=r->source_x;s.height-=r->source_y;
    return s;
}
/* Stream at most capacity commands, sharing one bounded stack buffer on both boards. */
unsigned demo_test_commands(const demo_config_t *c,unsigned phase,unsigned first,demo_rect_t *commands,unsigned capacity);
unsigned demo_scenic_commands(const demo_config_t *c,unsigned phase,unsigned first,demo_rect_t *commands,unsigned capacity);
void demo_sources(engine_surface_t *sources,const engine_asset_t *assets,uint32_t picture0,uint32_t picture1,uint32_t night,uint32_t hud);
#endif
