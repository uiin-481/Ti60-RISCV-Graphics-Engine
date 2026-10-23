#!/usr/bin/env python3
"""Pack six verified 32px/four-direction player action atlases to RGB565 C.

Layout: a single 192x768 (6 frames * 32 wide, 6 modes * 4 directions *32 tall)
RGB565 atlas with magenta 0xF81F transparency. Modes: idle/walk/run/shoot/hurt/death.
Row directions in every mode: down/up/left/right.
Unused columns in 3/4-frame modes remain transparent.
"""
from __future__ import annotations
import argparse
from pathlib import Path
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii

ROOT = Path(__file__).resolve().parents[1]
MODES = ('idle', 'walk', 'run', 'shoot', 'hurt', 'death')
FRAMES = (4, 6, 6, 6, 3, 4)
FRAME_PX = 32
WIDTH = FRAME_PX * 6
HEIGHT = FRAME_PX * 4 * len(MODES)
KEY_BYTES = b'\x1f\xf8'

def generate(src: Path, out: Path) -> None:
    atlas = bytearray(KEY_BYTES * (WIDTH * HEIGHT))
    for mode, frames in zip(MODES, FRAMES):
        path = src / f'player_{mode}_32.png'
        data = read_sprite(path, (FRAME_PX * frames, FRAME_PX * 4))
        src_width = FRAME_PX * frames
        mode_row = MODES.index(mode) * 4
        for direction in range(4):
            for py in range(FRAME_PX):
                src_offset = ((direction * FRAME_PX + py) * src_width) * 2
                dst_offset = (((mode_row + direction) * FRAME_PX + py) * WIDTH) * 2
                atlas[dst_offset : dst_offset + src_width * 2] = data[src_offset : src_offset + src_width * 2]
    parts = [
        '#ifndef SP_PLAYER_ANIM_H', '#define SP_PLAYER_ANIM_H', '#include <stdint.h>',
        '/* Generated from assets/player/*.png by tools/build_player_animations_header.py. */',
        '#define SP_PLAYER_ANIM_WIDTH 192u', '#define SP_PLAYER_ANIM_HEIGHT 768u',
        '#define SP_PLAYER_FRAME_SIZE 32u', '#define SP_PLAYER_DIRECTIONS 4u',
        '#define SP_PLAYER_ACTIONS 6u',
        '#define SP_PLAYER_MODE_IDLE 0u', '#define SP_PLAYER_MODE_WALK 1u',
        '#define SP_PLAYER_MODE_RUN 2u', '#define SP_PLAYER_MODE_SHOOT 3u',
        '#define SP_PLAYER_MODE_HURT 4u', '#define SP_PLAYER_MODE_DEATH 5u',
        c_array('sp_player_anim_rgb565', bytes(atlas), bytes_per_line=32), '#endif'
    ]
    atomic_write_ascii(out, '\n'.join(parts) + '\n')
    print(f'RGB565 player: {WIDTH}x{HEIGHT} / {len(MODES)} modes / 4 directions; {len(atlas)} bytes')

if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--assets-dir', type=Path, default=ROOT/'assets/player')
    parser.add_argument('--output', type=Path, default=ROOT/'platform/pc/player_anim.h')
    a=parser.parse_args()
    generate(a.assets_dir, a.output)
