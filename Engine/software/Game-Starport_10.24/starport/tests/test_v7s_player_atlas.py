#!/usr/bin/env python3
"""Validate all 32px silver-haired player actions and exact RGB565 regeneration."""
from __future__ import annotations
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile
import re
from PIL import Image
ROOT = Path(__file__).resolve().parents[1]
SPECS = {'idle': 4, 'walk': 6, 'run': 6, 'shoot': 6, 'hurt': 3, 'death': 4}


def check():
    for kind, frames in SPECS.items():
        image = Image.open(ROOT/'assets/player'/f'player_{kind}_32.png').convert('RGBA')
        assert image.size == (32*frames, 128), (kind, image.size)
        assert set(image.getchannel('A').getdata()).issubset({0,255}), kind
        for y in range(4):
            for x in range(frames):
                cell=image.crop((x*32,y*32,(x+1)*32,(y+1)*32))
                box=cell.getchannel('A').getbbox()
                assert box is not None, (kind,x,y)
                # No visible pixels should protrude beyond 32x32 cropping.
                assert box[0] >= 0 and box[1] >= 0 and box[2] <= 32 and box[3] <= 32
                assert box[2]-box[0] <= 32 and box[3]-box[1] <= 32
    with tempfile.TemporaryDirectory(prefix='starport_v7s_player_') as tmp:
        expected=ROOT/'platform/pc/player_anim.h'
        output=Path(tmp)/'player_anim.h'
        subprocess.run([sys.executable, str(ROOT/'tools/build_player_animations_header.py'), '--output', str(output)], check=True)
        assert expected.read_bytes() == output.read_bytes(), 'player array stale; run converter'
    data=(ROOT/'platform/pc/player_anim.h').read_text(encoding='ascii')
    assert '#define SP_PLAYER_ANIM_WIDTH 192u' in data
    assert '#define SP_PLAYER_ANIM_HEIGHT 768u' in data
    assert 'sp_player_anim_rgb565[294912]' in data
    values=bytes(int(x,16) for x in re.findall(r'0x([0-9a-fA-F]{2})', data))
    assert len(values)==294912
    # Last two padded frames in idle/hurt/death are transparent.
    for mode,frames in SPECS.items():
        mode_ix=list(SPECS).index(mode)
        for direction in range(4):
            for frame in range(frames,6):
                x=frame*32
                y=(mode_ix*4+direction)*32
                off=(y*192+x)*2
                assert values[off:off+64]==b'\x1f\xf8'*32
    print('V7S silver-haired player: 6 action modes, 4 directions, 32px, exact RGB565 array: OK')

if __name__ == '__main__':check()
