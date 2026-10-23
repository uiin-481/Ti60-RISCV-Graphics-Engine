#!/usr/bin/env python3
"""Convert boss bullet sprite sheet to RGB565 C array."""
from pathlib import Path
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii
ROOT = Path(__file__).resolve().parents[1]
source = ROOT / 'assets/boss/boss_bullets.png'
data = read_sprite(source, (144, 24))
content = '#ifndef SP_BOSS_BULLETS_H\n#define SP_BOSS_BULLETS_H\n#include <stdint.h>\n#define SP_BOSS_BULLET_FRAME_SIZE 24u\n#define SP_BOSS_BULLET_VARIANTS 3u\n#define SP_BOSS_BULLET_FRAMES 2u\n' + c_array('sp_boss_bullets', data) + '\n#endif\n'
atomic_write_ascii(ROOT / 'platform/pc/boss_bullets.h', content)
print('Converted', source)
