#!/usr/bin/env python3
"""Convert 8x12 native AEGIS-OMEGA front/rear action atlas to RGB565."""
from pathlib import Path
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii
ROOT=Path(__file__).resolve().parents[1]
source=ROOT/'assets/boss/aegis_omega_actions_96.png'
data=read_sprite(source,(768,1152))
content='#ifndef SP_BOSS_AEGIS_H\n#define SP_BOSS_AEGIS_H\n#include <stdint.h>\n#define SP_BOSS_FRAME_SIZE 96u\n#define SP_BOSS_FRAME_MAX 8u\n#define SP_BOSS_ACTION_COUNT 12u\n'+c_array('sp_boss_aegis_actions',data)+'\n#endif\n'
atomic_write_ascii(ROOT/'platform/pc/boss_aegis.h',content)
print('Converted',source)
