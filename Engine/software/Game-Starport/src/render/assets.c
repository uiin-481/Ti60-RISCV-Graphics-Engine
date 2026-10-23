#include "sp/assets.h"

static uint32_t word(const uint8_t *p)
{
    return (uint32_t)p[0] | (uint32_t)p[1]<<8 |
           (uint32_t)p[2]<<16 | (uint32_t)p[3]<<24;
}

static uint32_t hash_bytes(const uint8_t *p, size_t size)
{
    uint32_t hash = UINT32_C(2166136261);
    while (size--) hash = (hash ^ *p++) * UINT32_C(16777619);
    return hash;
}

int sp_assets_load(const void *pack, size_t pack_bytes, void *pixels,
                   size_t pixel_bytes, sp_texture textures[SP_ASSET_COUNT])
{
    const uint8_t *p = (const uint8_t *)pack;
    uint8_t *dst = (uint8_t *)pixels;
    uint32_t total, decoded, previous_raw = 0, previous_packed = 32+SP_ASSET_COUNT*32;
    unsigned i;
    if (!p || !dst || !textures || pack_bytes < 32+SP_ASSET_COUNT*32) return -1;
    total = word(p+12); decoded = word(p+16);
    if (word(p) != UINT32_C(0x4b415053) || word(p+4) != 1 ||
        word(p+8) != SP_ASSET_COUNT || word(p+24) || word(p+28) ||
        total < 32+SP_ASSET_COUNT*32 || total > pack_bytes || total > SP_ASSET_PACK_CAPACITY ||
        decoded > pixel_bytes || decoded > SP_ASSET_TEXTURE_CAPACITY ||
        hash_bytes(p+32, total-32) != word(p+20)) return -2;
    for (i=0; i<SP_ASSET_COUNT; ++i) {
        const uint8_t *r = p+32+i*32;
        uint32_t w=word(r), h=word(r+4), pitch=word(r+8), offset=word(r+12);
        uint32_t begin=word(r+16), bytes=word(r+20), raw;
        if (!w || w>65535 || !h || h>65535 || pitch<w*2 || pitch>131072 || (pitch&15) ||
            (offset&127) || word(r+28) || h > decoded/pitch) return -3;
        raw=pitch*h;
        if (offset<previous_raw || offset>decoded || raw>decoded-offset ||
            begin!=previous_packed || begin>total || bytes>total-begin || !bytes || (bytes&1)) return -3;
        previous_raw=offset+raw; previous_packed=begin+bytes;
    }
    if (previous_raw!=decoded || previous_packed!=total) return -3;
    for (i=0; i<SP_ASSET_COUNT; ++i) {
        const uint8_t *r=p+32+i*32, *source=p+word(r+16), *end=source+word(r+20);
        uint8_t *target=dst+word(r+12), *cursor=target;
        size_t raw=(size_t)word(r+8)*word(r+4), remaining=raw;
        while (source<end) {
            uint32_t token=(uint32_t)source[0]|(uint32_t)source[1]<<8;
            size_t count=((token&0x7fff)+1)*2;
            source+=2;
            if (count>remaining) return -4;
            remaining-=count;
            if (token&0x8000) {
                uint8_t lo, hi;
                if ((size_t)(end-source)<2) return -4;
                lo=*source++; hi=*source++;
                while (count) { *cursor++=lo; *cursor++=hi; count-=2; }
            } else {
                if ((size_t)(end-source)<count) return -4;
                while (count--) *cursor++=*source++;
            }
        }
        if (remaining || hash_bytes(target, raw)!=word(r+24)) return -5;
        textures[i]=(sp_texture){target, word(r), word(r+4), word(r+8), raw};
    }
    return 0;
}
