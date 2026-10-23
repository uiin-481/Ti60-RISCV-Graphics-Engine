#ifndef SP_TEST_FONT_FIXTURE_H
#define SP_TEST_FONT_FIXTURE_H
#include "sp/assets.h"
#include <stdio.h>

/* UI-only tests use the same font texture as the packaged game. */
static int sp_test_load_font(sp_texture *font)
{
    static unsigned char pack[SP_ASSET_PACK_CAPACITY], pixels[SP_ASSET_TEXTURE_CAPACITY];
    sp_texture assets[SP_ASSET_COUNT];
    FILE *file = fopen(SP_TEST_ASSET_PACK, "rb");
    size_t bytes;
    if (!file) return 0;
    bytes = fread(pack, 1, sizeof(pack), file);
    fclose(file);
    if (sp_assets_load(pack, bytes, pixels, sizeof(pixels), assets)) return 0;
    *font = assets[ASSET_FONT];
    return 1;
}
#endif
