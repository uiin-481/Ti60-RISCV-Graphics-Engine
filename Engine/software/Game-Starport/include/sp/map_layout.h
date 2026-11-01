#ifndef SP_MAP_LAYOUT_H
#define SP_MAP_LAYOUT_H
#include <stdbool.h>
#include <stdint.h>

/* 11.01 地图的纯绘制布局；不创建实体，不参与碰撞或玩法随机数。 */
#define SP_MAP_DECOR_SIZE 160u
#define SP_MAP_DECOR_COUNT 6u
#define SP_MAP_SEED UINT32_C(0x6ab93821)

typedef struct sp_map_place { int64_t x, y; uint32_t kind; } sp_map_place;

static inline uint32_t sp_map_hash(int64_t cx, int64_t cy, uint32_t seed)
{
    uint64_t a = (uint64_t)cx * UINT64_C(0x9e3779b185ebca87) ^
                 (uint64_t)cy * UINT64_C(0xc2b2ae3d27d4eb4f) ^ seed;
    a ^= a >> 33; a *= UINT64_C(0xff51afd7ed558ccd); a ^= a >> 33;
    a *= UINT64_C(0xc4ceb9fe1a85ec53); a ^= a >> 33;
    return (uint32_t)a;
}

static inline bool sp_map_scenery_at(int64_t cx, int64_t cy, sp_map_place *out)
{
    const uint32_t h = sp_map_hash(cx, cy, SP_MAP_SEED);
    if ((h & 3u) != 0u) return false;
    out->kind = (h >> 2) % SP_MAP_DECOR_COUNT;
    out->x = cx * 512 + 128 + (int64_t)((h >> 8) & 127u);
    out->y = cy * 512 + 128 + (int64_t)((h >> 16) & 127u);
    return true;
}

static inline bool sp_map_totem_at(int64_t cx, int64_t cy, sp_map_place *out)
{
    const uint32_t h = sp_map_hash(cx, cy, SP_MAP_SEED ^ UINT32_C(0x544f5445));
    sp_map_place prop;
    unsigned attempt;
    bool has_prop;
    if (h & 1u) return false;
    has_prop = sp_map_scenery_at(cx, cy, &prop);
    for (attempt = 0; attempt < 4u; ++attempt) {
        const unsigned corner = ((h >> 8) + attempt) & 3u;
        const int64_t jx = (h >> 12) & 31u, jy = (h >> 17) & 31u;
        const int64_t x = cx * 512 + ((corner & 1u) ? 336 - jx : 16 + jx);
        const int64_t y = cy * 512 + ((corner & 2u) ? 336 - jy : 16 + jy);
        if (has_prop) {
            const int64_t right = prop.x + (prop.kind == 5u ? 160 : 254);
            const int64_t bottom = prop.y + (prop.kind == 5u ? 160 : 232);
            if (x < right + 12 && x + 160 > prop.x - 12 &&
                y < bottom + 12 && y + 160 > prop.y - 12) continue;
        }
        out->x = x; out->y = y; out->kind = (h >> 2) % SP_MAP_DECOR_COUNT;
        return true;
    }
    return false;
}
#endif
