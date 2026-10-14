"""固定压力回放：实际C构表与独立Python逐像素参考，保持图层顺序。"""
import argparse
import ctypes as ct
import hashlib
import json
from pathlib import Path
import struct
import subprocess
from reference_renderer import Surface, draw
from scene_format import asset_bytes, instance_bytes, bins, HEADER, SPEC

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/render_stress/fixtures'
W, H, STRIDE, TARGET = 320, 180, 640, 0x40000
ASSETS, INSTANCES, HEADERS, REFS, TEXTURES = 0x1000, 0x2000, 0x6000, 0x8000, 0x18000
SIZE = TARGET + H * STRIDE + 128
COUNTS, FRAMES, REPEATS = (64, 256, 512, 1024), 12, 3
TILE = SPEC['layout']['TILE_SIZE']

def main():
    global OUT,W,H,STRIDE,SIZE,COUNTS,FRAMES,REPEATS,HEADERS,REFS,TEXTURES
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--profile',choices=('baseline','expanded','native'),default='baseline')
    parser.add_argument('--width',type=int)
    parser.add_argument('--height',type=int)
    parser.add_argument('--counts',type=int,nargs='+')
    parser.add_argument('--frames',type=int)
    parser.add_argument('--repeats',type=int)
    parser.add_argument('--output',type=Path)
    args=parser.parse_args()
    if args.profile!='baseline':
        OUT=ROOT/f'build/render_stress_{args.profile}/fixtures'
        HEADERS,REFS=0xa000,0xc000
        COUNTS=(2048,)
    if args.profile=='native':
        W,H=1280,720; STRIDE=W*2; TEXTURES=0x20000
        COUNTS=(1024,2048); FRAMES,REPEATS=3,1
    custom=any(v is not None for v in (args.width,args.height,args.counts,args.frames,args.repeats))
    if (args.width is None)!=(args.height is None):
        parser.error('--width and --height must be supplied together')
    if args.width is not None:
        W,H=args.width,args.height
    if args.counts is not None:
        COUNTS=tuple(args.counts)
    if args.frames is not None:
        FRAMES=args.frames
    if args.repeats is not None:
        REPEATS=args.repeats
    if custom:
        HEADERS,REFS,TEXTURES=0xa000,0xc000,0x20000
    if args.output is not None:
        OUT=args.output.resolve()
    if not (8<=W<=1280 and W%8==0 and 1<=H<=720):
        parser.error('Supported framebuffer: width 8..1280 (multiple of 8), height 1..720')
    if not COUNTS or len(set(COUNTS))!=len(COUNTS) or any(not 1<=v<=2048 for v in COUNTS):
        parser.error('Counts must be distinct integers in 1..2048')
    if FRAMES<2 or REPEATS<1:
        parser.error('At least two frames and one repeat are required')
    STRIDE=W*2
    SIZE=TARGET+H*STRIDE+128
    OUT.mkdir(parents=True, exist_ok=True)
    dll = OUT/'scene_bins.dll'
    subprocess.run(['gcc','-std=c11','-O2','-Wall','-Wextra','-Werror','-shared',
        '-I',str(ROOT/'software/include'),str(ROOT/'software/drivers/scene_bins.c'),'-o',str(dll)],check=True)
    fn = ct.CDLL(str(dll)).engine_build_tiles
    fn.argtypes = [ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_uint32,ct.c_uint32,
        ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_void_p,ct.c_void_p,ct.c_void_p]
    fn.restype = ct.c_int
    assets=[]; address=TEXTURES
    for k, (w,h) in enumerate(((8,8),(16,12),(24,16),(32,24))):
        stride=(w*2+15)&~15
        assets.append(dict(address=address,stride=stride,width=w,height=h,mode=k,
            key=0xf81f,alpha=149 if k&2 else 255,version=1))
        address += (stride*h+127)&~127
    descriptors=b''.join(map(asset_bytes,assets))
    nt=((W+TILE-1)//TILE)*((H+TILE-1)//TILE); capacity=(TEXTURES-REFS)//4
    assert INSTANCES+max(COUNTS)*16<=HEADERS
    assert HEADERS+nt*8<=REFS
    fixtures=[]
    for profile in ('spread','overlap'):
        for count in COUNTS:
            for frame in range(FRAMES):
                instances=[]
                for i in range(count):
                    if profile=='spread':
                        x=(i*37+frame*3)%(W+16)-8; y=(i*23+frame*2)%(H+12)-6
                    else:
                        x=W//2-28+(i*7+frame*3)%40; y=H//2-20+(i*11+frame*2)%32
                    v=dict(x=x,y=y,asset=i%4)
                    if i%4>=2: v['alpha']=64+(i*17+frame*7)%192
                    instances.append(v)
                encoded=b''.join(instance_bytes(v,i) for i,v in enumerate(instances))
                aa=ct.create_string_buffer(descriptors); ii=ct.create_string_buffer(encoded)
                hh=(ct.c_uint32*(nt*2))(); rr=(ct.c_uint32*(capacity+2))()
                rr[capacity]=rr[capacity+1]=0xdeadbeef
                scratch=(ct.c_uint32*(nt+2*count))(); n=ct.c_uint32()
                assert fn(aa,4,ii,count,W,H,hh,nt,rr,capacity,scratch,len(scratch),ct.byref(n),None,None,None)==0
                ph,pr=bins(assets,instances,W,H)
                assert bytes(hh)==b''.join(HEADER.pack(*h) for h in ph)
                assert list(rr)[:n.value]==pr and rr[capacity]==rr[capacity+1]==0xdeadbeef
                memory=bytearray([0xa5])*SIZE
                memory[ASSETS:ASSETS+len(descriptors)]=descriptors
                memory[INSTANCES:INSTANCES+len(encoded)]=encoded
                memory[HEADERS:HEADERS+len(bytes(hh))]=bytes(hh)
                packed=b''.join(struct.pack('<I',v) for v in pr)
                memory[REFS:REFS+len(packed)]=packed
                for k,a in enumerate(assets):
                    for y in range(a['height']):
                        for x in range(a['width']):
                            pixel=0xf81f if (x+y+k)%5==0 else (((x*3+k)&31)<<11|((y*7+x)&63)<<5|((x+y*3)&31))
                            struct.pack_into('<H',memory,a['address']+y*a['stride']+x*2,pixel)
                expected=bytearray(memory); dst=Surface(expected,W,H,STRIDE,TARGET)
                draw(dst,dict(op='fill',width=W,height=H,color=0x0841))
                for v in instances:
                    a=assets[v['asset']]; mode=a['mode']
                    draw(dst,dict(op=('copy','key','alpha','alpha')[mode],x=v['x'],y=v['y'],
                        width=a['width'],height=a['height'],key=a['key'],use_key=bool(mode&1),
                        alpha=v.get('alpha',a['alpha'])),Surface(expected,a['width'],a['height'],a['stride'],a['address']))
                index=len(fixtures)
                for kind,data in (('initial',memory),('expected',expected)):
                    (OUT/f'{kind}_{index}.mem').write_text('\n'.join(f'{v:02x}' for v in data)+'\n')
                fixtures.append(dict(index=index,profile=profile,count=count,frame=frame,references=n.value,
                    expected_frame_sha256=hashlib.sha256(expected[TARGET:TARGET+H*STRIDE]).hexdigest()))
                print(f'Fixture {index+1}/{2*len(COUNTS)*FRAMES}: {W}x{H} count={count} layout={profile} frame={frame}',flush=True)
    cases=[]; configs=[]
    for profile in ('spread','overlap'):
        for count in COUNTS:
            for stalled in (0,1):
                config=len(configs)
                configs.append(dict(id=config,profile=profile,count=count,stalled=bool(stalled),path='tiled'))
                for repeat in range(REPEATS):
                    for fixture in fixtures:
                        if fixture['profile']==profile and fixture['count']==count:
                            cases.append(dict(config=config,repeat=repeat,stalled=stalled,**fixture))
    (OUT/'cases.txt').write_text('\n'.join(f"{c['index']} {c['count']} {c['references']} {c['stalled']} {int(c['frame']==0)}" for c in cases)+'\n')
    (OUT/'stress_config.vh').write_text('\n'.join(f'localparam {k}={v};' for k,v in dict(
        WIDTH=W,HEIGHT=H,STRIDE=STRIDE,TARGET=TARGET,TARGET_LIMIT=TARGET+H*STRIDE,
        ASSETS_BASE=ASSETS,INSTANCES_BASE=INSTANCES,TILE_HEADERS_BASE=HEADERS,
        TILE_REFS_BASE=REFS,SOURCE_BASE=ASSETS,SOURCE_LIMIT=TARGET,
        MEMORY_BYTES=SIZE,CASES=len(cases)).items())+'\n')
    # Fixtures describe pixels and transactions; the simulator records its clock.
    manifest=dict(width=W,height=H,frames_per_repeat=FRAMES,repeats=REPEATS,
        profile='custom' if custom else args.profile,
        warmup=f'Each repeat starts with invalidated cache; frame 0 cold, frames 1..{FRAMES-1} measured',
        sprite_sizes=[[8,8],[16,12],[24,16],[32,24]],
        memory='AXI behavioral memory LFSR stalls; stressed profile additionally pauses AW/W/AR/R for 32 of each 128 cycles',
        scope='Engine render only, no CPU timing or display; not board FPS or stable 60FPS capacity',
        configurations=configs,cases=cases)
    (OUT/'manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2),encoding='utf-8')
    print(f'Generated {len(fixtures)} independent frames, {len(cases)} RTL renders',flush=True)

if __name__=='__main__': main()
