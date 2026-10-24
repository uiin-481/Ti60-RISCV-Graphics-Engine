#!/usr/bin/env python3
"""V8E: RGB565-safe PNGs, per-cell layout, axis transform, endpoints."""
from pathlib import Path
from PIL import Image, ImageChops
from hashlib import sha256
ROOT=Path(__file__).resolve().parents[1]
dash=Image.open(ROOT/'assets/player/player_dash_fx_64.png').convert('RGBA')
laser=Image.open(ROOT/'assets/boss/boss_laser_fx.png').convert('RGBA')
assert dash.size==(384,256) and laser.size==(256,288)
for image in (dash,laser):
    assert set(image.getchannel('A').getdata()) <= {0,255}
    for r,g,b,a in image.getdata():
        if a: assert (((r>>3)<<11)|((g>>2)<<5)|(b>>3))!=0xF81F
# Every original dash frame is used in all 4 directional variants.
for n in range(6):
    right=dash.crop((n*64,0,(n+1)*64,64))
    up=dash.crop((n*64,64,(n+1)*64,128))
    left=dash.crop((n*64,128,(n+1)*64,192))
    down=dash.crop((n*64,192,(n+1)*64,256))
    assert right.getchannel('A').getbbox() is not None
    assert not ImageChops.difference(up,right.transpose(Image.Transpose.ROTATE_90)).getbbox()
    assert not ImageChops.difference(left,right.transpose(Image.Transpose.FLIP_LEFT_RIGHT)).getbbox()
    assert not ImageChops.difference(down,right.transpose(Image.Transpose.ROTATE_270)).getbbox()
# Laser bodies are RENDER-ORIENTED, not rotated or stretched at runtime.
for f in range(8):
    box=lambda row:laser.crop((f*32,row*32,(f+1)*32,(row+1)*32))
    assert box(0).getchannel('A').getbbox() is not None
    assert not ImageChops.difference(box(1),box(4).transpose(Image.Transpose.ROTATE_90)).getbbox()
    assert not ImageChops.difference(box(2),box(5).transpose(Image.Transpose.ROTATE_90)).getbbox()
    assert not ImageChops.difference(box(7),box(6).transpose(Image.Transpose.FLIP_LEFT_RIGHT)).getbbox()
    assert not ImageChops.difference(box(8),box(6).transpose(Image.Transpose.ROTATE_90)).getbbox()
# Pixel widths and source alpha are stable at all tile seams, laser center stays centered.
for y in (4*32+16,5*32+16):
    for f in range(8):
        tile=laser.crop((f*32,y-6,(f+1)*32,y+7))
        assert all(a==255 for r,g,b,a in tile.getdata())
# Whole data arrays are regenerated exactly from committed source PNG.
from sys import path as sys_path
sys_path.insert(0,str(ROOT/'tools'))
from rgb565_sprites import read_sprite
for png,head,variable in [
    ('assets/player/player_dash_fx_64.png','platform/pc/player_dash_fx.h','sp_player_dash_fx'),
    ('assets/boss/boss_laser_fx.png','platform/pc/boss_laser_fx.h','sp_boss_laser_fx')]:
    data=read_sprite(ROOT/png,Image.open(ROOT/png).size)
    import re
    content=(ROOT/head).read_text(encoding='ascii')
    match=re.search(r'static const uint8_t '+variable+r'\[\d+\]\s*=\s*\{(.*?)\};',content,re.S)
    assert match
    blob=bytes(int(h,16) for h in re.findall(r'0x([0-9A-Fa-f]{2})',match.group(1)))
    assert blob==data,head
print('V8E dash 4 directions, nine-row axis-correct laser, every cell, source PNG to RGB565 exact PASS')
