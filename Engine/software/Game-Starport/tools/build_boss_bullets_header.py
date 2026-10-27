#!/usr/bin/env python3
"""Convert boss bullet sprite sheet to RGB565 C array.

布局（288x72）：第 0 行 6 色板 x 2 帧 24px 小玉；y=24 起 6 色板 x 1 帧 48px 大玉。
"""
from pathlib import Path
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii
ROOT = Path(__file__).resolve().parents[1]
source = ROOT / 'assets/boss/boss_bullets.png'
data = read_sprite(source, (288, 72))
content = ('#ifndef SP_BOSS_BULLETS_H\n#define SP_BOSS_BULLETS_H\n#include <stdint.h>\n'
           '#define SP_BOSS_BULLET_SHEET_W 288u\n#define SP_BOSS_BULLET_SHEET_H 72u\n'
           '#define SP_BOSS_BULLET_FRAME_SIZE 24u\n#define SP_BOSS_BULLET_LARGE_SIZE 48u\n'
           '#define SP_BOSS_BULLET_LARGE_Y 24u\n#define SP_BOSS_BULLET_VARIANTS 6u\n'
           '#define SP_BOSS_BULLET_FRAMES 2u\n'
           + c_array('sp_boss_bullets', data) + '\n#endif\n')
atomic_write_ascii(ROOT / 'platform/pc/boss_bullets.h', content)
print('Converted', source)
