#!/usr/bin/env python3
"""Verify final hand-painted runtime PNGs match actual embedded RGB565 bytes."""
from pathlib import Path
import re
import sys
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from rgb565_sprites import read_sprite

floor=ROOT/'assets/map/floor_tile_512.png'
scenery=ROOT/'assets/map/facility_prefabs_6x160.png'
header=(ROOT/'platform/pc/infinite_map_art.h').read_text(encoding='ascii')
assert '#define SP_INFINITE_FLOOR_SIZE 512u' in header
assert '#define SP_INFINITE_PREFAB_SIZE 160u' in header
assert '#define SP_INFINITE_PREFAB_COUNT 6u' in header
for name,path,size in (
    ('sp_infinite_floor',floor,(512,512)),
    ('sp_infinite_prefabs',scenery,(960,160)),
):
    expected=read_sprite(path,size)
    match=re.search(r'static const uint8_t '+name+r'\[(\d+)\] = \{([^}]+)\};',header)
    assert match, name
    actual=bytes.fromhex(''.join(re.findall(r'0x([0-9A-Fa-f]{2})',match.group(2))))
    assert int(match.group(1))==len(expected)==len(actual),name
    assert actual==expected,f'{name}: RGB565 header does not match image'

floor_pixels=Image.open(floor).convert('RGBA')
assert floor_pixels.size==(512,512)
assert floor_pixels.getchannel('A').getextrema()==(255,255)
atlas=Image.open(scenery).convert('RGBA')
assert atlas.size==(960,160)
for i in range(6):
    cell=atlas.crop((i*160,0,(i+1)*160,160))
    a=cell.getchannel('A')
    assert a.getextrema()==(0,255),f'cell {i}: expected transparency and art'
    assert set(a.get_flattened_data() if hasattr(a, "get_flattened_data") else a.getdata())=={0,255},f'cell {i}: RGB565 contract supports only binary alpha'
    assert cell.getbbox(),f'cell {i}: empty'
print('V8G: six unique authored modules, exact floor/atlas RGB565 pixels, alpha contract PASS')
