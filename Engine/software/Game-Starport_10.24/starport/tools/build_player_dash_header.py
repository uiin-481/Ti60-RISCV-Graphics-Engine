#!/usr/bin/env python3
"""Convert V8E 6-frame x 4-direction 64px dash animation to RGB565."""
from pathlib import Path
from rgb565_sprites import read_sprite,c_array,atomic_write_ascii
ROOT=Path(__file__).resolve().parents[1]
data=read_sprite(ROOT/'assets/player/player_dash_fx_64.png',(384,256))
head='#ifndef SP_PLAYER_DASH_FX_H\n#define SP_PLAYER_DASH_FX_H\n#include <stdint.h>\n#define SP_PLAYER_DASH_FX_SIZE 64u\n#define SP_PLAYER_DASH_FX_FRAMES 6u\n'
atomic_write_ascii(ROOT/'platform/pc/player_dash_fx.h',head+c_array('sp_player_dash_fx',data)+'\n#endif\n')
print('Converted 384x256 player dash atlas')
