#!/usr/bin/env python3
"""Keep authored intro FX editable, visibly animated, and RGB565-key-safe."""
from pathlib import Path
import sys
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from rgb565_sprites import read_sprite

bg = Image.open(ROOT / 'assets/title/starport_title_bg.png')
fx = Image.open(ROOT / 'assets/title/title_ambient_fx.png')
assert bg.size == (640, 480), bg.size
assert fx.size == (192, 96), fx.size
assert Image.open(ROOT / 'assets/title/title_concept_source.png').size == (1672, 941)
assert fx.mode == 'RGBA'
for row in range(4):
    frames = []
    lit_frames = 0
    for i in range(8):
        frame = fx.crop((i*24, row*24, (i+1)*24, (row+1)*24))
        frames.append(frame.tobytes())
        lit_frames += any(a == 255 for a in frame.getchannel('A').getdata())
    assert lit_frames >= 5, (row, 'too many empty FX frames')
    assert len(set(frames)) >= 3, (row, 'animation must visibly change')
assert set(fx.getchannel('A').getdata()) == {0, 255}
assert len(read_sprite(ROOT / 'assets/title/title_ambient_fx.png',(192,96))) == 192*96*2
print('title art: source + four genuine 8-frame animation rows + RGB565 key OK')
