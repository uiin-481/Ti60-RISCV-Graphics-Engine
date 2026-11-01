/* 无限地图画面契约：960x540 运行时、真实资源包、地板全覆盖、裁剪、
 * 平移后画面连续、同一全局视野命令逐字节一致，以及板端矩形编码逐像素一致。 */
#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include "sp/map_layout.h"
#include "starport_commands.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"INFINITE_MAP_FAIL line=%d %s\n",__LINE__,#x); exit(1); } } while (0)
#define SENTINEL UINT16_C(0x5a5a)
static SP_ALIGNAS_16 unsigned char storage[512*1024];
static unsigned char pack[SP_ASSET_PACK_CAPACITY], pixels[SP_ASSET_TEXTURE_CAPACITY];
static unsigned char frame[SP_SCREEN_W*SP_SCREEN_H*2], other_frame[sizeof(frame)];
static sp_texture textures[SP_TEXTURE_COUNT], board[SP_TEXTURE_COUNT];
static sp_render_command commands[SP_COMMAND_CAPACITY], map_a[256], map_b[256], decoded[SP_COMMAND_CAPACITY];
static engine_rect_command_t wire[SP_COMMAND_CAPACITY];
static starport_sprite_bounds sprite_bounds;
static sp_runtime runtime;
static sp_render_list list;
static unsigned max_floor, rebases_seen;
static unsigned scenery_kinds, totem_kinds, shadows_seen, max_map;

static int is_map(const sp_render_command *c)
{
    return c->src_asset_id == ASSET_MAP_FLOOR || c->src_asset_id == ASSET_MAP_PREFABS ||
           c->src_asset_id == ASSET_MAP_TOTEMS || c->src_asset_id == ASSET_MAP_SHADOWS;
}

/* 地图在背景层：命令必须位于列表最前，且源/目标都在边界内。
 * 背景顺序为地板、图腾、摆件和阴影；角色后方可有局部摆件遮挡。 */
static size_t map_commands(sp_render_command *out)
{
    size_t i, n = 0;
    unsigned floor = 0, layer = 0;
    for (i = 0; i < list.count && is_map(&list.commands[i]); ++i) {
        const sp_render_command *c = &list.commands[i];
        const sp_texture *t = &textures[c->src_asset_id];
        if (c->src_asset_id == ASSET_MAP_FLOOR) {
            CHECK(layer == 0 && c->op == SP_RENDER_COPY);
            ++floor;
        } else if (c->src_asset_id == ASSET_MAP_TOTEMS) {
            CHECK(layer <= 1u && c->op == SP_RENDER_KEY);
            layer = 1u; totem_kinds |= 1u << ((unsigned)c->src_x / 160u);
        } else {
            layer = 2u;
            if (c->src_asset_id == ASSET_MAP_PREFABS) {
                CHECK(c->op == SP_RENDER_KEY);
                scenery_kinds |= 1u << ((unsigned)c->src_x / 160u);
            } else {
                CHECK(c->op == SP_RENDER_ALPHA && c->flags == SP_RENDER_FLAG_KEY_ENABLE);
                CHECK(c->alpha == 162u); ++shadows_seen;
            }
        }
        if (c->src_asset_id != ASSET_MAP_FLOOR) CHECK(c->color_key == SP_COLOR_KEY);
        CHECK(c->width > 0 && c->height > 0);
        CHECK(c->dst_x >= 0 && c->dst_y >= SP_HUD_H);
        CHECK(c->dst_x + (int32_t)c->width <= SP_SCREEN_W && c->dst_y + (int32_t)c->height <= SP_SCREEN_H);
        CHECK(c->src_x >= 0 && c->src_y >= 0);
        CHECK((uint32_t)c->src_x + c->width <= t->width && (uint32_t)c->src_y + c->height <= t->height);
        CHECK(n < 256u);
        out[n++] = *c;
    }
    for (; i < list.count; ++i) {
        const sp_render_command *c = &list.commands[i];
        if (!is_map(c)) continue;
        CHECK(c->src_asset_id == ASSET_MAP_PREFABS && c->op == SP_RENDER_ALPHA);
        CHECK(c->flags == SP_RENDER_FLAG_KEY_ENABLE && (c->alpha == 148u || c->alpha == 112u));
        CHECK(c->width <= 32u && c->height <= 32u);
        CHECK(c->dst_x >= 0 && c->dst_y >= SP_HUD_H);
        CHECK(c->dst_x + (int32_t)c->width <= SP_SCREEN_W && c->dst_y + (int32_t)c->height <= SP_SCREEN_H);
    }
    CHECK(floor >= 1u && floor <= 6u);
    if (floor > max_floor) max_floor = floor;
    if (n > max_map) max_map = (unsigned)n;
    return n;
}

/* 只执行地图命令：战斗区每个像素都被地板覆盖，HUD 区域不被触碰。 */
static void check_coverage(const sp_render_command *map, size_t n)
{
    sp_asset_registry registry = {textures, SP_ASSET_COUNT};
    sp_surface s = {frame, SP_SCREEN_W, SP_SCREEN_H, SP_SCREEN_W*2, sizeof(frame)};
    sp_render_list l = {(sp_render_command *)map, n, n, SP_RENDER_OK};
    size_t i, floors = 0;
    while (floors < n && map[floors].src_asset_id == ASSET_MAP_FLOOR) ++floors;
    l.count = floors;
    for (i = 0; i < sizeof(frame)/2; ++i) { frame[i*2] = SENTINEL & 0xff; frame[i*2+1] = SENTINEL >> 8; }
    CHECK(sp_sw_execute(&s, &registry, &l) == SP_RENDER_OK);
    for (i = 0; i < sizeof(frame)/2; ++i) {
        uint16_t v = (uint16_t)(frame[i*2] | frame[i*2+1] << 8);
        if (i < (size_t)SP_SCREEN_W * SP_HUD_H) CHECK(v == SENTINEL);
        else CHECK(v != SENTINEL);
    }
    /* 阴影混色可能恰好产生哨兵色，因此先验证地板覆盖，再验证全部装饰的HUD裁剪。 */
    l.count = n;
    CHECK(sp_sw_execute(&s, &registry, &l) == SP_RENDER_OK);
    for (i = 0; i < (size_t)SP_SCREEN_W * SP_HUD_H; ++i)
        CHECK((uint16_t)(frame[i*2] | frame[i*2+1] << 8) == SENTINEL);
}

/* 原生命令经板端固定格式编码后，再用参考渲染器逐像素对照。 */
static void check_transport(void)
{
    sp_asset_registry registry = {textures, SP_ASSET_COUNT};
    sp_surface a = {frame, SP_SCREEN_W, SP_SCREEN_H, SP_SCREEN_W*2, sizeof(frame)};
    sp_surface b = {other_frame, SP_SCREEN_W, SP_SCREEN_H, SP_SCREEN_W*2, sizeof(other_frame)};
    sp_render_list l;
    size_t i;
    CHECK(starport_encode_rects(&list, board, &sprite_bounds, wire, SP_COMMAND_CAPACITY) == 0);
    for (i = 0; i < list.count; ++i) {
        const engine_rect_command_t *r = &wire[i];
        decoded[i] = (sp_render_command){.op=(sp_render_op)r->op,.flags=r->flags,
            .src_x=r->source_x,.src_y=r->source_y,.dst_x=r->destination_x,.dst_y=r->destination_y,
            .width=r->width,.height=r->height,.fill_color=(uint16_t)r->color,
            .color_key=(uint16_t)r->key,.alpha=(uint8_t)r->alpha};
        if (r->op != SP_RENDER_FILL) {
            unsigned asset = 0;
            while (asset < SP_ASSET_COUNT && (uintptr_t)board[asset].pixels != r->source) ++asset;
            CHECK(asset < SP_ASSET_COUNT);
            decoded[i].src_asset_id = asset;
        }
    }
    l = (sp_render_list){decoded, SP_COMMAND_CAPACITY, list.count, SP_RENDER_OK};
    memset(frame, 0x33, sizeof(frame)); memset(other_frame, 0x33, sizeof(other_frame));
    CHECK(sp_sw_execute(&a, &registry, &list) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&b, &registry, &l) == SP_RENDER_OK);
    CHECK(memcmp(frame, other_frame, sizeof(frame)) == 0);
}

int main(int argc, char **argv)
{
    FILE *file;
    size_t bytes, n1, n2, i;
    int64_t prev_gx = 0, prev_gy = 0, prev_sx = 0, prev_sy = 0, origin_x = 0;
    unsigned tick, transports = 0;
    CHECK(argc == 2);
    file = fopen(argv[1], "rb"); CHECK(file);
    bytes = fread(pack, 1, sizeof(pack), file); fclose(file);
    CHECK(sp_assets_load(pack, bytes, pixels, sizeof(pixels), textures) == 0);
    CHECK(starport_prepare_sprite_bounds(textures, &sprite_bounds) == 0);
    for (i = 0; i < SP_ASSET_COUNT; ++i) {
        board[i] = textures[i];
        board[i].pixels = (unsigned char *)(uintptr_t)(0x06000000u + (textures[i].pixels - pixels));
    }
    CHECK(textures[ASSET_MAP_FLOOR].width == 512u && textures[ASSET_MAP_FLOOR].height == 512u);
    /* 哨兵值不能出现在地板里，否则覆盖检查无意义。 */
    for (i = 0; i < 512u*512u; ++i) {
        const unsigned char *p = textures[ASSET_MAP_FLOOR].pixels + (i / 512u) * textures[ASSET_MAP_FLOOR].pitch_bytes + (i % 512u) * 2u;
        CHECK((uint16_t)(p[0] | p[1] << 8) != SENTINEL);
    }
    CHECK(sp_runtime_init(&runtime, storage, sizeof(storage)) == 0);
    CHECK(runtime.config.infinite_map == 1u && runtime.view.infinite_map == 1u);
    CHECK(sp_render_list_init(&list, commands, SP_COMMAND_CAPACITY) == SP_RENDER_OK);
    for (tick = 0; tick < 5000u; ++tick) {
        static const sp_input_bits dirs[4] = {
            SP_INPUT_MOVE_RIGHT, SP_INPUT_MOVE_DOWN | SP_INPUT_MOVE_LEFT,
            SP_INPUT_MOVE_UP, SP_INPUT_MOVE_RIGHT | SP_INPUT_MOVE_UP };
        sp_input input = {dirs[(tick / 1250u) % 4u], tick == 0 ? SP_INPUT_CONFIRM : 0, 0};
        sp_fixed px, py;
        int64_t gx, gy, sx, sy;
        if (tick % 25u == 0u) input.pressed |= SP_INPUT_FOCUS;
        if (sp_game_get_phase(runtime.game) == SP_GAME_PHASE_UPGRADE) input.pressed |= SP_INPUT_CONFIRM;
        sp_runtime_input(&runtime, input);
        CHECK(sp_runtime_step(&runtime) == 0);
        if (tick == 0) {
            uint16_t spawned;
            CHECK(sp_game_debug_set_ghost(runtime.game, true) == SP_GAME_OK);
            (void)sp_game_debug_spawn_enemies(runtime.game, SP_ENTITY_CHASER, 64u, &spawned);
            continue;
        }
        CHECK(sp_runtime_render(&runtime, &list) == 0);
        if (sp_game_get_phase(runtime.game) != SP_GAME_PHASE_RUNNING) continue;
        n1 = map_commands(map_a);
        /* 平移前后：全局视野与玩家屏幕位置都连续，不出现 256px 跳变。 */
        CHECK(sp_game_get_player_position(runtime.game, &px, &py) == SP_GAME_OK);
        gx = runtime.view.map_origin_x + runtime.view.camera_x;
        gy = runtime.view.map_origin_y + runtime.view.camera_y;
        sx = px / SP_GAME_FIXED_ONE - runtime.view.camera_x;
        sy = py / SP_GAME_FIXED_ONE - runtime.view.camera_y;
        if (tick > 1u) {
            CHECK(gx - prev_gx <= 16 && prev_gx - gx <= 16);
            CHECK(gy - prev_gy <= 16 && prev_gy - gy <= 16);
            CHECK(sx - prev_sx <= 64 && prev_sx - sx <= 64);
            CHECK(sy - prev_sy <= 64 && prev_sy - sy <= 64);
        }
        if (runtime.view.map_origin_x != origin_x) { ++rebases_seen; origin_x = runtime.view.map_origin_x; }
        prev_gx = gx; prev_gy = gy; prev_sx = sx; prev_sy = sy;
        if (tick % 97u == 0u) check_coverage(map_a, n1);
        if (tick % 499u == 0u) { check_transport(); ++transports; }
    }
    CHECK(rebases_seen > 4u && transports > 2u);
    /* 同一青铜像前后两侧：后方补画遮挡，跨过脚底线后不遮挡人物。 */
    {
        sp_view_config view = runtime.view;
        sp_game_snapshot snapshot;
        sp_map_place prop;
        sp_fixed px, py;
        int cell = -64;
        while (!sp_map_scenery_at(cell++, 0, &prop) || prop.kind != 0u) CHECK(cell < 64);
        CHECK(sp_game_get_player_position(runtime.game, &px, &py) == SP_GAME_OK);
        CHECK(sp_game_get_snapshot(runtime.game, &snapshot) == SP_GAME_OK);
        view.map_origin_x = prop.x + 80 - px / SP_GAME_FIXED_ONE;
        for (unsigned front = 0; front < 2u; ++front) {
            bool found = false;
            view.map_origin_y = prop.y + (front ? 133 : 100) - py / SP_GAME_FIXED_ONE;
            CHECK(sp_game_view_build(runtime.game, &snapshot, &view, &list) == SP_VIEW_OK);
            for (i = 0; i + 1 < list.count; ++i) {
                if (commands[i].src_asset_id != ASSET_PLAYER) continue;
                const sp_render_command *next = &commands[i + 1];
                bool covered = next->src_asset_id == ASSET_MAP_PREFABS &&
                               next->op == SP_RENDER_ALPHA && next->alpha == 148u;
                CHECK(covered == !front); found = true; break;
            }
            CHECK(found);
            check_transport();
        }
    }
    /* 同一全局视野的两种局部表示：地图命令逐字节一致（往返同一地点画面相同）。 */
    {
        sp_view_config view = runtime.view;
        sp_game_snapshot snapshot;
        CHECK(sp_game_get_snapshot(runtime.game, &snapshot) == SP_GAME_OK);
        for (i = 0; i < 64u; ++i) {
            int64_t gx = (int64_t)i * 977 - 31000, gy = (int64_t)i * 613 - 17000;
            view.world_shake_x = view.world_shake_y = 0;
            view.map_origin_x = gx - 300; view.map_origin_y = gy - 200;
            view.camera_x = 300; view.camera_y = 200;
            CHECK(sp_game_view_build(runtime.game, &snapshot, &view, &list) == SP_VIEW_OK);
            n1 = map_commands(map_a);
            check_coverage(map_a, n1);
            view.map_origin_x = gx + 2560; view.map_origin_y = gy - 768;
            view.camera_x = -2560; view.camera_y = 768;
            CHECK(sp_game_view_build(runtime.game, &snapshot, &view, &list) == SP_VIEW_OK);
            n2 = map_commands(map_b);
            CHECK(n1 == n2 && memcmp(map_a, map_b, n1 * sizeof(*map_a)) == 0);
        }
    }
    CHECK(scenery_kinds == 63u && totem_kinds == 63u && shadows_seen > 0u);
    printf("INFINITE_MAP_PASS rebases=%u max_floor=%u transports=%u scenery_kinds=%u totem_kinds=%u max_map=%u\n",
           rebases_seen, max_floor, transports, scenery_kinds, totem_kinds, max_map);
    return 0;
}
