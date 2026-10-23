#include "sp/render.h"

#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

static uint16_t rd(const uint8_t *p) { return (uint16_t)(p[0] | ((uint16_t)p[1] << 8)); }
static void wr(uint8_t *p, uint16_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); }
static uint16_t blend(uint16_t s, uint16_t d, uint8_t a)
{
    uint32_t r = (((s >> 11) & 31u) * a + ((d >> 11) & 31u) * (255u - a) + 127u) / 255u;
    uint32_t g = (((s >> 5) & 63u) * a + ((d >> 5) & 63u) * (255u - a) + 127u) / 255u;
    uint32_t b = ((s & 31u) * a + (d & 31u) * (255u - a) + 127u) / 255u;
    return (uint16_t)((r << 11) | (g << 5) | b);
}

static sp_render_command cmd(sp_render_op op, int sx, int sy, int dx, int dy,
                             unsigned w, unsigned h)
{
    sp_render_command c;
    memset(&c, 0, sizeof(c));
    c.op = op; c.src_x = sx; c.src_y = sy; c.dst_x = dx; c.dst_y = dy;
    c.width = w; c.height = h;
    return c;
}

static int test_fill_copy_and_clip(void)
{
    uint8_t pixels[4 * 4 * 2 + 12];
    uint8_t texels[4 * 4 * 2 + 12];
    sp_surface dst = { pixels + 2, 4, 4, 10, sizeof(pixels) - 4 };
    sp_texture tex = { texels + 2, 4, 4, 10, sizeof(texels) - 4 };
    sp_asset_registry assets = { &tex, 1 };
    sp_render_command storage[3];
    sp_render_list list;
    sp_render_command c;
    unsigned y, x;
    memset(pixels, 0xa5, sizeof(pixels));
    memset(texels, 0, sizeof(texels));
    for (y = 0; y < 4; ++y) for (x = 0; x < 4; ++x)
        wr(texels + 2 + y * tex.pitch_bytes + x * 2,
           (uint16_t)(0x1000u + y * 16u + x));
    CHECK(sp_render_list_init(&list, storage, 3) == SP_RENDER_OK);
    c = cmd(SP_RENDER_FILL, 0, 0, -1, -1, 4, 4); c.fill_color = 0x1234;
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_OK);
    for (y = 0; y < 3; ++y) for (x = 0; x < 3; ++x)
        CHECK(rd(dst.pixels + y * dst.pitch_bytes + x * 2) == 0x1234);
    CHECK(pixels[0] == 0xa5 && pixels[1] == 0xa5); /* prefix guard */
    CHECK(pixels[sizeof(pixels) - 1] == 0xa5); /* suffix guard */
    sp_render_list_reset(&list);
    c = cmd(SP_RENDER_COPY, -1, -1, -1, -1, 4, 4);
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_OK);
    for (y = 0; y < 3; ++y) for (x = 0; x < 3; ++x)
        CHECK(rd(dst.pixels + y * dst.pitch_bytes + x * 2) == (uint16_t)(0x1000u + y * 16u + x));
    for (y = 0; y < 4; ++y) CHECK(rd(dst.pixels + y * dst.pitch_bytes + 8) == 0xa5a5);
    return 0;
}

static int test_key_alpha_and_endpoints(void)
{
    uint8_t dmem[8], smem[8];
    sp_surface dst = { dmem, 4, 1, 8, sizeof(dmem) };
    sp_texture tex = { smem, 4, 1, 8, sizeof(smem) };
    sp_asset_registry assets = { &tex, 1 };
    sp_render_command storage[1];
    sp_render_list list;
    sp_render_command c = cmd(SP_RENDER_KEY, 0, 0, 0, 0, 4, 1);
    wr(smem + 0, 0xf800); wr(smem + 2, 0x07e0); wr(smem + 4, 0x001f); wr(smem + 6, 0xabcd);
    wr(dmem + 0, 0x0000); wr(dmem + 2, 0x1111); wr(dmem + 4, 0x2222); wr(dmem + 6, 0x3333);
    c.color_key = 0x07e0;
    CHECK(sp_render_list_init(&list, storage, 1) == SP_RENDER_OK);
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_OK);
    CHECK(rd(dmem + 0) == 0xf800 && rd(dmem + 2) == 0x1111);
    CHECK(rd(dmem + 4) == 0x001f && rd(dmem + 6) == 0xabcd);
    sp_render_list_reset(&list);
    c = cmd(SP_RENDER_ALPHA, 0, 0, 0, 0, 4, 1); c.alpha = 128; c.flags = SP_RENDER_KEY_ENABLE; c.color_key = 0x001f;
    wr(dmem + 0, 0x0000); wr(dmem + 2, 0x0000); wr(dmem + 4, 0x0000); wr(dmem + 6, 0x0000);
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_OK);
    CHECK(rd(dmem + 0) == blend(0xf800, 0, 128));
    CHECK(rd(dmem + 2) == blend(0x07e0, 0, 128));
    CHECK(rd(dmem + 4) == 0); /* key is tested before alpha */
    CHECK(rd(dmem + 6) == blend(0xabcd, 0, 128));
    sp_render_list_reset(&list);
    c = cmd(SP_RENDER_ALPHA, 0, 0, 0, 0, 4, 1); c.alpha = 0;
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_OK);
    CHECK(rd(dmem + 0) == blend(0xf800, blend(0xf800, 0, 128), 0));
    c.alpha = 255; sp_render_list_reset(&list); CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_OK);
    CHECK(rd(dmem + 0) == 0xf800 && rd(dmem + 2) == 0x07e0);
    return 0;
}

static int test_rejection_and_atomicity(void)
{
    uint8_t dmem[8] = {0}, smem[8] = {0};
    sp_surface dst = { dmem, 4, 1, 8, sizeof(dmem) };
    sp_texture tex = { smem, 4, 1, 8, sizeof(smem) };
    sp_asset_registry assets = { &tex, 1 };
    sp_render_command storage[2], c = cmd(SP_RENDER_FILL, 0, 0, 0, 0, 4, 1);
    sp_render_list list;
    c.fill_color = 0xffff;
    CHECK(sp_render_list_init(&list, storage, 1) == SP_RENDER_OK);
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_CAPACITY);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_CAPACITY);
    CHECK(rd(dmem) == 0); /* sticky overflow prevents writes */
    CHECK(sp_render_list_init(&list, storage, 2) == SP_RENDER_OK);
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    c.op = (sp_render_op)99;
    CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_INVALID_COMMAND);
    CHECK(rd(dmem) == 0); /* preflight is atomic */
    c = cmd(SP_RENDER_COPY, 0, 0, 0, 0, 4, 1); c.src_asset_id = 4;
    sp_render_list_reset(&list); CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_INVALID_ASSET);
    tex.pixels = dmem; /* source/destination alias must be rejected */
    c.src_asset_id = 0; sp_render_list_reset(&list); CHECK(sp_render_list_append(&list, &c) == SP_RENDER_OK);
    CHECK(sp_sw_execute(&dst, &assets, &list) == SP_RENDER_SOURCE_DEST_ALIAS);
    return 0;
}

int main(void)
{
    CHECK(test_fill_copy_and_clip() == 0);
    CHECK(test_key_alpha_and_endpoints() == 0);
    CHECK(test_rejection_and_atomicity() == 0);
    puts("render tests: OK");
    return 0;
}
