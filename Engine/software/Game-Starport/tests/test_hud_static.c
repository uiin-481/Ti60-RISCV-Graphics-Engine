/* 静态 HUD 层：预渲染静态部分 + 每帧动态部分，必须与逐条绘制整帧逐像素一致。
 * 用真实资源包、真实对局和人为构造的边界快照（空/满进度条、各武器模式、Boss）。 */
#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"HUD_STATIC FAIL %d: %s\n",__LINE__,#x); exit(1); } } while (0)
static SP_ALIGNAS_16 uint8_t storage[512*1024];
static uint8_t pack[SP_ASSET_PACK_CAPACITY], pixels[SP_ASSET_TEXTURE_CAPACITY];
static uint8_t layer[SP_SCREEN_W*SP_VIEW_HUD_STATIC_HEIGHT*2];
static uint8_t plain_fb[SP_SCREEN_W*SP_SCREEN_H*2], cached_fb[SP_SCREEN_W*SP_SCREEN_H*2];
static sp_texture textures[SP_TEXTURE_COUNT];
static sp_render_command buffer[SP_COMMAND_CAPACITY];
static sp_render_list list;
static sp_runtime runtime;
static unsigned compared, saved_min = UINT32_MAX, saved_max;

static size_t render(const sp_view_config *config, const sp_game_snapshot *snapshot, uint8_t *fb)
{
    sp_surface surface = {fb, SP_SCREEN_W, SP_SCREEN_H, SP_SCREEN_W*2, SP_SCREEN_W*SP_SCREEN_H*2};
    sp_asset_registry assets = {textures, SP_TEXTURE_COUNT};
    /* 两次渲染前填相同的非零图案，确认静态层不依赖帧缓存原有内容。 */
    for (size_t i = 0; i < SP_SCREEN_W*SP_SCREEN_H*2; ++i) fb[i] = (uint8_t)(i * 37u + 11u);
    CHECK(sp_game_view_build(runtime.game, snapshot, config, &list) == SP_VIEW_OK);
    CHECK(sp_sw_execute(&surface, &assets, &list) == SP_RENDER_OK);
    return list.count;
}

static void performance_fields(void)
{
    sp_view_config config=runtime.view;
    sp_game_snapshot snapshot=runtime.snapshot;
    config.debug.enabled=false;
    config.title_exit_fade=0;
    snapshot.phase=SP_GAME_PHASE_RUNNING;
    config.debug.presented_frames=0;
    render(&config,&snapshot,plain_fb);
    for(unsigned sample=0;sample<3u;++sample) {
        unsigned changes=0;
        config.debug.presented_frames=120u+sample;
        config.debug.fps_x10=sample==2u?UINT32_MAX:sample==1u?450u:600u;
        config.debug.draw_us=sample==2u?UINT32_MAX:sample==1u?8100u:6400u;
        render(&config,&snapshot,cached_fb);
        for(unsigned y=0;y<SP_SCREEN_H;++y)for(unsigned x=0;x<SP_SCREEN_W;++x) {
            size_t offset=((size_t)y*SP_SCREEN_W+x)*2u;
            if(plain_fb[offset]!=cached_fb[offset] || plain_fb[offset+1]!=cached_fb[offset+1]) {
                CHECK(x>=676u && x<748u && ((y>=12u && y<26u)||(y>=37u && y<51u)));
                ++changes;
            }
        }
        CHECK(changes>0u);
        memcpy(plain_fb,cached_fb,sizeof(plain_fb));
    }
    puts("FPS/DRAW: no sample, changing measurements and wide values remain in their fields");
}

static void compare(const sp_game_snapshot *snapshot)
{
    sp_view_config cached = runtime.view;
    size_t plain_count, cached_count;
    CHECK(runtime.view.assets.hud_static_asset == 0u);
    cached.assets.hud_static_asset = SP_ASSET_HUD_STATIC;
    plain_count = render(&runtime.view, snapshot, plain_fb);
    cached_count = render(&cached, snapshot, cached_fb);
    if (memcmp(plain_fb, cached_fb, sizeof(plain_fb)) != 0) {
        for (size_t i = 0; i < sizeof(plain_fb); i += 2)
            if (plain_fb[i] != cached_fb[i] || plain_fb[i+1] != cached_fb[i+1]) {
                fprintf(stderr, "first diff x=%u y=%u phase=%u\n", (unsigned)(i/2%SP_SCREEN_W),
                        (unsigned)(i/2/SP_SCREEN_W), (unsigned)snapshot->phase);
                break;
            }
        CHECK(0);
    }
    /* 两条路径均只复制一次预烘焙铜框，必须保持相同命令数与像素。 */
    CHECK(cached_count == plain_count);
    if (plain_count - cached_count < saved_min) saved_min = (unsigned)(plain_count - cached_count);
    if (plain_count - cached_count > saved_max) saved_max = (unsigned)(plain_count - cached_count);
    ++compared;
}

/* 人为构造 HUD 边界值，覆盖空/满/中间进度条与所有动态文字分支。 */
static void compare_variants(void)
{
    static const uint16_t hp[][2] = {{0,100},{1,100},{50,100},{99,100},{100,100},{7,0},{250,120}};
    static const uint32_t xp[][2] = {{0,10},{3,10},{10,10},{0,0},{999,1000}};
    static const uint32_t cd[][2] = {{0,600},{1,600},{300,600},{600,600},{0,0}};
    for (unsigned i = 0; i < sizeof(hp)/sizeof(hp[0]); ++i)
        for (unsigned j = 0; j < sizeof(xp)/sizeof(xp[0]); ++j)
            for (unsigned k = 0; k < sizeof(cd)/sizeof(cd[0]); ++k) {
                sp_game_snapshot s = runtime.snapshot;
                s.player_hp = hp[i][0]; s.player_max_hp = hp[i][1];
                s.experience = xp[j][0]; s.experience_to_next = xp[j][1];
                s.burst_cooldown = (uint16_t)cd[k][0]; s.burst_cooldown_total = (uint16_t)cd[k][1];
                s.score = 12345678u * (i + 1u); runtime.view.debug.sprites = 98765u * (j + 1u);
                s.bolt_mode = (uint8_t)((i + j) % 3u); s.drone_mode = (uint8_t)(k % 2u);
                s.remaining_ticks = 60u * (599u - 37u * k); s.player_level = (uint16_t)(1u + 7u * i);
                compare(&s);
            }
}

int main(int argc, char **argv)
{
    FILE *file; size_t size;
    sp_surface surface = {layer, SP_SCREEN_W, SP_VIEW_HUD_STATIC_HEIGHT, SP_SCREEN_W*2, sizeof(layer)};
    sp_asset_registry assets = {textures, SP_ASSET_COUNT};
    CHECK(argc >= 2);
    file = fopen(argv[1], "rb"); CHECK(file);
    size = fread(pack, 1, sizeof(pack), file); fclose(file);
    CHECK(sp_assets_load(pack, size, pixels, sizeof(pixels), textures) == 0);
    CHECK(sp_render_list_init(&list, buffer, SP_COMMAND_CAPACITY) == SP_RENDER_OK);
    CHECK(sp_runtime_init(&runtime, storage, sizeof(storage)) == 0);
    /* 与板端 bake_hud_layer 相同：静态层只用资源包内的纹理渲染。 */
    memset(layer, 0x5a, sizeof(layer));
    CHECK(sp_game_view_build_hud_static(&runtime.view, &list) == SP_VIEW_OK);
    printf("HUD static layer commands=%u\n", (unsigned)list.count);
    CHECK(sp_sw_execute(&surface, &assets, &list) == SP_RENDER_OK);
    textures[SP_ASSET_HUD_STATIC] = (sp_texture){layer, SP_SCREEN_W, SP_VIEW_HUD_STATIC_HEIGHT,
                                                 SP_SCREEN_W*2, sizeof(layer)};
    runtime.view.debug.enabled = true;
    runtime.view.debug.fps_x10 = 598;
    runtime.view.debug.presented_frames = 120;
    runtime.view.debug.draw_us = 6420;
    sp_runtime_input(&runtime, (sp_input){0, SP_INPUT_CONFIRM, 0});
    CHECK(sp_runtime_step(&runtime) == 0);
    CHECK(sp_game_debug_demo_target(runtime.game, 256) == SP_GAME_OK);
    CHECK(sp_game_debug_demo(runtime.game, true) == SP_GAME_OK);
    for (unsigned tick = 0; tick < 2400u; ++tick) {
        static const sp_input_bits dirs[4] = {SP_INPUT_MOVE_RIGHT, SP_INPUT_MOVE_DOWN,
                                              SP_INPUT_MOVE_LEFT | SP_INPUT_MOVE_UP, SP_INPUT_MOVE_UP};
        sp_runtime_input(&runtime, (sp_input){dirs[(tick / 150u) & 3u],
                                              tick % 311u == 155u ? SP_INPUT_BURST : 0u, 0});
        CHECK(sp_runtime_step(&runtime) == 0);
        if (sp_game_get_phase(runtime.game) == SP_GAME_PHASE_UPGRADE) {
            compare(&runtime.snapshot);
            sp_runtime_input(&runtime, (sp_input){0, SP_INPUT_CONFIRM, 0});
        } else if (tick % 40u == 0u) {
            compare(&runtime.snapshot);
        }
    }
    performance_fields();
    compare_variants();
    {
        sp_game_snapshot s = runtime.snapshot;
        s.phase = SP_GAME_PHASE_PAUSED; compare(&s);
    }
    printf("HUD static layer frames=%u commands_saved=%u..%u\n", compared, saved_min, saved_max);
    return 0;
}
