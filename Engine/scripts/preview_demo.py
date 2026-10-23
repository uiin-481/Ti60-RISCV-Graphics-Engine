"""Render production demo code offline; pixel previews are not board FPS proof."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--output',type=Path,default=ROOT/'build/demo_visual_20261020/assets')
parser.add_argument('--flow',action='store_true',help='导出实际 C 渲染的连续运动动画并逐帧核对像素平移')
args=parser.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
sources=[ROOT/'software/tests/demo_preview.c',ROOT/'software/drivers/software_render.c',
         *sorted((ROOT/'software/bitblt_demo').glob('*.c'))]
exe=out/'preview.exe'
subprocess.run([shutil.which('gcc'),'-std=c11','-O2','-Wall','-Wextra','-Werror',
                '-I',str(ROOT/'software/include'),*map(str,sources),'-o',str(exe)],check=True)
run=subprocess.run([str(exe),str(out),*(['--flow'] if args.flow else [])],capture_output=True,text=True,timeout=120 if args.flow else 30)
(out/'preview.log').write_text(run.stdout+run.stderr,encoding='utf-8')
if run.returncode or 'DEMO_PREVIEW_PASS' not in run.stdout:
    raise RuntimeError(run.stdout+run.stderr)
assert Image.frombytes('RGB',(1,1),b'\x00\xf8','raw','BGR;16').getpixel((0,0))==(255,0,0)
for path in out.glob('*.rgb565'):
    if path.stem=='flow':continue
    size=(768,640) if path.stem.startswith('picture_') else (960,1080)
    data=path.read_bytes();assert len(data)==size[0]*size[1]*2
    Image.frombytes('RGB',size,data,'raw','BGR;16').save(path.with_suffix('.png'))

if args.flow:
    ffmpeg=shutil.which('ffmpeg');assert ffmpeg,'需要 FFmpeg 导出动画'
    subprocess.run([ffmpeg,'-hide_banner','-loglevel','error','-y','-f','rawvideo','-pixel_format','rgb565le',
                    '-video_size','960x1080','-framerate','15','-i',str(out/'flow.rgb565'),
                    '-vf','scale=480:540:flags=lanczos','-c:v','libx264','-preset','fast','-crf','20',
                    '-pix_fmt','yuv420p','-movflags','+faststart',str(out/'flow.mp4')],check=True)
digest=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
inputs=[*sources,ROOT/'software/include/bitblt_demo.h',ROOT/'software/bitblt_demo/sine_table.h',Path(__file__).resolve()]
summary=dict(status='PASS',hardware_tested=False,scope='production CPU renderer; offline layout only, no performance measurement',
             source_sha256={str(p):digest(p) for p in inputs},
             output_sha256={str(p):digest(p) for p in out.iterdir() if p.suffix in ('.png','.rgb565','.mp4')},
             picture_bytes=3*768*640*2,added_picture_bytes=768*640*2,extra_texture_bytes=854400,added_framebuffers=0)
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
print(run.stdout.strip())
print(out)
