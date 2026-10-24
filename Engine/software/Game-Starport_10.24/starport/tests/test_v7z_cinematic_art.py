#!/usr/bin/env python3
"""Verify V7Z 96px cinematic frames really match their embedded RGB565 bytes."""
from pathlib import Path
from PIL import Image
import re
import sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from rgb565_sprites import read_sprite, COLOR_KEY
p=ROOT/'assets/boss/aegis_omega_cinematics_96.png'
im=Image.open(p).convert('RGBA')
assert im.size==(768,288), im.size
assert set(im.getchannel('A').getdata()) <= {0,255}
assert all(im.crop((i*96,r*96,(i+1)*96,(r+1)*96)).getbbox() is not None
           for r in range(3) for i in range(8))
assert im.crop((0,0,96,96)).tobytes() != im.crop((7*96,0,768,96)).tobytes(), 'front->rear must turn'
assert im.crop((0,96,96,192)).tobytes() != im.crop((7*96,96,768,192)).tobytes(), 'rear->front must turn'
assert im.crop((0,192,96,288)).tobytes() != im.crop((7*96,192,768,288)).tobytes(), 'entrance must animate'
actual=read_sprite(p,(768,288))
header=(ROOT/'platform/pc/boss_cinematics.h').read_text(encoding='ascii')
embedded=bytes(int(a,16) for a in re.findall(r'0x([a-fA-F0-9]{2})(?=[,\s])',header))
assert embedded==actual, 'the committed RGB565 header must match the source PNG'
assert len(embedded)==768*288*2
print('V7Z 24 native alpha-safe cinematic frames and exact RGB565 embed: PASS')
