#!/usr/bin/env python3
"""Convert the approved native map PNGs to little-endian RGB565 key art."""
from pathlib import Path
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii

ROOT = Path(__file__).resolve().parents[1]
floor = read_sprite(ROOT / 'assets/map/floor_tile_512.png', (512, 512))
prefabs = read_sprite(ROOT / 'assets/map/facility_prefabs_6x160.png', (960, 160))
totems = read_sprite(ROOT / 'assets/map/totems_6x160.png', (960, 160))
shadows = read_sprite(ROOT / 'assets/map/contact_shadows_224x128.png', (224, 128))
header = (
    '#ifndef SP_INFINITE_MAP_ART_H\n#define SP_INFINITE_MAP_ART_H\n'
    '#include <stdint.h>\n'
    '#define SP_INFINITE_FLOOR_SIZE 512u\n'
    '#define SP_INFINITE_PREFAB_SIZE 160u\n'
    '#define SP_INFINITE_PREFAB_COUNT 6u\n'
    '#define SP_INFINITE_TOTEM_SIZE 160u\n'
    '#define SP_INFINITE_TOTEM_COUNT 6u\n'
    + c_array('sp_infinite_floor', floor) + '\n'
    + c_array('sp_infinite_prefabs', prefabs) + '\n'
    + c_array('sp_infinite_totems', totems) + '\n'
    + c_array('sp_infinite_scenery_shadows', shadows) + '\n#endif\n'
)
atomic_write_ascii(ROOT / 'platform/pc/infinite_map_art.h', header)
print('generated platform/pc/infinite_map_art.h (512px floor, six 160px prefabs, six totems, shadows)')
