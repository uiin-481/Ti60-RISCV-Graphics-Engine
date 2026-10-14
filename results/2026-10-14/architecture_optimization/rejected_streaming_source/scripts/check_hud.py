"""Check actual HUD texture/instance output, statistics and memory bounds."""
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys
from PIL import Image

root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'tools'))
from reference_renderer import Surface,draw
out=root/'build/hud'
out.mkdir(parents=True,exist_ok=True)
sources=[root/'software/drivers/scene_bins.c',root/'software/game/game_hud.c',root/'software/game/game_scene.c',root/'software/tests/hud_checks.c']
exe=out/'hud_checks.exe'
subprocess.run([shutil.which('gcc'),'-std=c11','-O2','-Wall','-Wextra','-Werror',
                '-I',str(root/'software/include'),*map(str,sources),'-o',str(exe)],check=True)
run=subprocess.run([str(exe)],cwd=out,check=True,capture_output=True,text=True)
print(run.stdout)
(out/'checks.log').write_text(run.stdout)
data=(out/'hud_scene.bin').read_bytes()
na,ni,size=struct.unpack_from('<3I',data)
assets=[struct.unpack_from('<IIHHHBBIIII',data,12+i*32) for i in range(na)]
offset=12+na*32
instances=[struct.unpack_from('<hhHBBII',data,offset+i*16) for i in range(ni)]
textures=bytearray(data[offset+ni*16:]); assert len(textures)==size
frame=bytearray(1280*720*2); dst=Surface(frame,1280,720,2560)
draw(dst,dict(op='fill',width=1280,height=720,color=0x0841))
for x,y,asset,alpha,flags,order,handle in instances:
    address,stride,w,h,key,mode,default_alpha,*_=assets[asset]
    draw(dst,dict(op='key',x=x,y=y,width=w,height=h,key=key),Surface(textures,w,h,stride,address-0x800000))
rgb=bytearray()
for (pixel,) in struct.iter_unpack('<H',frame):
    rgb.extend(((pixel>>11)*255//31,((pixel>>5)&63)*255//63,(pixel&31)*255//31))
Image.frombytes('RGB',(1280,720),bytes(rgb)).crop((960,0,1280,720)).save(out/'hud_preview.png')
inputs=sources+[Path(__file__).resolve(),root/'software/include/game_hud.h',
    root/'software/include/platform.h',root/'software/include/platform_regs.h',root/'software/include/frame_budget.h']
(out/'summary.json').write_text(json.dumps(dict(status='PASS',scope='Host statistics, layout, maximum counter width, texture and instance bounds; physical rendering checked separately',
    source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}),indent=2)+'\n')
