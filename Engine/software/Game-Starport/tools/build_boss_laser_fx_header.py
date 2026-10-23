#!/usr/bin/env python3
"""Convert boss laser FX sprite sheet to RGB565 C array."""
from pathlib import Path
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii
ROOT = Path(__file__).resolve().parents[1]
source = ROOT / 'assets/boss/boss_laser_fx.png'
data = read_sprite(source, (256, 288))
content = '#ifndef SP_BOSS_LASER_FX_H\n#define SP_BOSS_LASER_FX_H\n#include <stdint.h>\n#define SP_BOSS_LASER_FX_TILE 32u\n#define SP_BOSS_LASER_FX_FRAMES 8u\n#define SP_BOSS_LASER_FX_ROWS 9u\n' + c_array('sp_boss_laser_fx', data) + '\n#endif\n'
atomic_write_ascii(ROOT / 'platform/pc/boss_laser_fx.h', content)
print('Converted', source)
