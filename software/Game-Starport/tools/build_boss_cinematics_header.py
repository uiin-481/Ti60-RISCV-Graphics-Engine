#!/usr/bin/env python3
"""Convert native 8x3 AEGIS cinematic atlas into embedded RGB565 C bytes."""
from pathlib import Path
from rgb565_sprites import read_sprite,c_array,atomic_write_ascii
ROOT=Path(__file__).resolve().parents[1]
source=ROOT/'assets/boss/aegis_omega_cinematics_96.png'
data=read_sprite(source,(768,288))
content='#ifndef SP_BOSS_CINEMATICS_H\n#define SP_BOSS_CINEMATICS_H\n#include <stdint.h>\n#define SP_BOSS_CINEMATIC_FRAME 96u\n#define SP_BOSS_CINEMATIC_COLS 8u\n#define SP_BOSS_CINEMATIC_ROWS 3u\n'+c_array('sp_boss_cinematics',data)+'\n#endif\n'
atomic_write_ascii(ROOT/'platform/pc/boss_cinematics.h',content)
print('Converted',source)
