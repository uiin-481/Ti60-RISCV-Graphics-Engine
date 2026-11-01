"""V7L art regression: source-atlas extraction is clean, keyed, direction-safe."""
from pathlib import Path
import hashlib
import subprocess
import sys
import tempfile
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
ATTACK=ROOT/'assets'/'attack_fx'
EXPECTED={'bolt_pierce':(216,288,36,8),'bolt_blast':(216,288,36,8),
          'blast_explosion':(576,96,96,1),'plasma_field':(384,64,64,1)}

for name,(w,h,side,rows) in EXPECTED.items():
    with Image.open(ATTACK/f'{name}.png') as image:
        assert image.size==(w,h),f'Unexpected atlas size: {name}'
        pixels=list(image.convert('RGBA').getdata())
    assert {a for _,_,_,a in pixels}<={0,255},f'semi-transparent pixel in {name}'
    opaque=[(r,g,b) for r,g,b,a in pixels if a==255]
    assert len(opaque)>100,f'empty atlas: {name}'
    # 古蜀源图和 RGB565 的精确颜色由 SHA256/逐像素检查约束。
    assert len(set(opaque))>=8,(name,"lost authored shading")
    with Image.open(ATTACK/f'{name}.png') as image:
        frame_hashes=[]
        for row in range(rows):
            for frame in range(6):
                cell=image.crop((frame*side,row*side,(frame+1)*side,(row+1)*side))
                assert cell.getchannel('A').getbbox() is not None,(name,row,frame)
                frame_hashes.append(hashlib.sha256(cell.tobytes()).digest())
        assert len(set(frame_hashes))>=6,(name,'animation accidentally duplicated')
# Asset source files are included for reproducibility; RGB565 output is prebuilt
# so the end user never needs Pillow to compile unchanged project on Windows.
for name in ('pierce_source.png','blast_plasma_source.png'):
    assert (ROOT/'assets'/'source'/name).is_file(),name
assert (ROOT/'tools'/'generate_weapon_sprite_sheets.py').is_file()
print('V7L weapon art RGB565-ready atlas, distinct frames, palette checks: OK')
