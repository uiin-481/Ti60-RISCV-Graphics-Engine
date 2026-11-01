#!/usr/bin/env python3
"""将获准的四层晦蚀源图制作成 FPGA RGB565 色键/全局 Alpha 图集。
动作保留 16 个采样，雾保留 8 个采样；相同像素片去重，最多六条主体命令。
原始 RGBA 图保留，运行时使用有预算约束的透明度分片和 60 个姿态索引。
"""
from pathlib import Path
import argparse, hashlib, json, struct
from PIL import Image
ROOT = Path(__file__).resolve().parents[1]
ASSET = ROOT/'assets/boss/huishi_r4'
ORDER = (('mist',192,0,0), ('arcs',192,0,0), ('body',128,32,32), ('glow',64,64,64))
KEY = 0xF81F

def rgb565(rgb):
    r,g,b=rgb
    v=((r>>3)<<11)|((g>>2)<<5)|(b>>3)
    return 0xF81E if v==KEY else v

def emit_header(path, name, width,height,data):
    guard='SP_'+name.upper()+'_H'
    with path.open('w',encoding='ascii',newline='\n') as f:
        f.write(f'#ifndef {guard}\n#define {guard}\n#include <stdint.h>\n')
        f.write(f'#define {name.upper()}_W {width}u\n#define {name.upper()}_H {height}u\n')
        f.write(f'static const uint8_t {name}[{len(data)}] = {{\n')
        for i in range(0,len(data),24): f.write('    '+','.join(f'0x{v:02x}' for v in data[i:i+24])+',\n')
        f.write('};\n#endif\n')

def build(output_root=ROOT):
    output_root = Path(output_root)
    runtime = output_root/'assets/boss/huishi_r4/runtime'
    headers = output_root/'platform/pc'
    includes = output_root/'include/sp'
    for directory in (runtime, headers, includes):
        directory.mkdir(parents=True,exist_ok=True)
    frames=[[None]*4 for _ in range(60)];regions=[];report={'source_frames':60,'layers':{},'draw_order':[p[0] for p in ORDER]}
    for li,(layer,size,ox,oy) in enumerate(ORDER):
        source=ASSET/'approved'/f'huishi_{layer}_{size}_60f.png'
        im=Image.open(source).convert('RGBA')
        if im.size!=(size*8,size*8): raise ValueError(f'{source}: incorrect source grid')
        patches=[];lookup={};local=[];unique_frames=set()
        for frame in range(60):
            selected=(0,5,10,15,20,25,30,32,38,45,47,49,51,52,56,59)
            sample=((frame//8)*8) if layer=="mist" else min(selected,key=lambda k:abs(k-frame))
            cell=im.crop(((sample%8)*size,(sample//8)*size,(sample%8+1)*size,(sample//8+1)*size))
            unique_frames.add(hashlib.sha256(cell.tobytes()).hexdigest())
            pix=list(cell.getdata());alphas=sorted({p[3] for p in pix if p[3]})
            start=len(local)
            for a in alphas:
                mask=cell.getchannel('A').point([255 if x==a else 0 for x in range(256)])
                bbox=mask.getbbox()
                if bbox is None: continue
                x0,y0,x1,y1=bbox;w=x1-x0;h=y1-y0
                crop=cell.crop(bbox)
                vals=[rgb565(p[:3]) if p[3]==a else KEY for p in crop.getdata()]
                data=struct.pack('<'+'H'*len(vals),*vals)
                digest=(w,h,hashlib.sha256(data).digest())
                pi=lookup.get(digest)
                if pi is None:
                    pi=len(patches);lookup[digest]=pi;patches.append({'w':w,'h':h,'data':data})
                local.append({'patch':pi,'dx':ox+x0,'dy':oy+y0,'alpha':a})
            frames[frame][li]=(len(regions)+start,len(local)-start)
        # Decreasing-height shelf pack; all sample rectangles keep their offsets.
        width=1024 if layer in ('arcs','mist') else 512
        x=y=rowh=0
        for pi in sorted(range(len(patches)),key=lambda i:(-patches[i]['h'],-patches[i]['w'],i)):
            p=patches[pi]
            if x+p['w']>width: x=0;y+=rowh;rowh=0
            p['x'],p['y']=x,y;x+=p['w'];rowh=max(rowh,p['h'])
        height=max(1,y+rowh)
        raw=bytearray(struct.pack('<H',KEY)*(width*height))
        for p in patches:
            for row in range(p['h']):
                dst=((p['y']+row)*width+p['x'])*2
                raw[dst:dst+p['w']*2]=p['data'][row*p['w']*2:(row+1)*p['w']*2]
        for r in local:
            p=patches[r['patch']]
            regions.append([p['x'],p['y'],p['w'],p['h'],r['dx'],r['dy'],r['alpha']])
        # RGBA runtime atlas visualisation; mask transparency is not a fake background.
        values=struct.unpack('<'+'H'*(width*height),raw)
        img=Image.new('RGBA',(width,height))
        img.putdata([((v>>11)*255//31,((v>>5)&63)*255//63,(v&31)*255//31,255) if v!=KEY else (0,0,0,0) for v in values])
        img.save(runtime/f'{layer}_packed.png',optimize=True)
        (runtime/f'{layer}_packed.rgb565').write_bytes(raw)
        emit_header(headers/f'huishi_r4_{layer}.h',f'sp_huishi_r4_{layer}',width,height,raw)
        report['layers'][layer]={'size':[size,size],'offset':[ox,oy],'atlas_size':[width,height],
            'raw_bytes':len(raw),'patches':len(patches),'unique_source_frames':len(unique_frames),
            'source_sha256':hashlib.sha256(source.read_bytes()).hexdigest()}
    meta=includes/'huishi_r4_layout.h'
    with meta.open('w',encoding='ascii',newline='\n') as f:
        f.write('/* Generated from approved RGBA. Regions within one layer are disjoint. */\n#ifndef SP_HUISHI_R4_LAYOUT_H\n#define SP_HUISHI_R4_LAYOUT_H\n#include <stdint.h>\n')
        f.write('typedef struct sp_huishi_r4_region { uint16_t sx,sy,w,h; int16_t dx,dy; uint8_t alpha; } sp_huishi_r4_region;\n')
        f.write('typedef struct sp_huishi_r4_range { uint16_t start,count; } sp_huishi_r4_range;\n')
        f.write(f'static const sp_huishi_r4_region sp_huishi_r4_regions[{len(regions)}] = {{\n')
        for r in regions:f.write('    {'+','.join(str(v) for v in r)+'},\n')
        f.write('};\nstatic const sp_huishi_r4_range sp_huishi_r4_frames[60][4] = {\n')
        for fr in frames:f.write('    {'+','.join('{%d,%d}'%r for r in fr)+'},\n')
        f.write('};\n#endif\n')
    report['max_draw_commands']=max(sum(r[1] for r in fr) for fr in frames)
    report['total_texture_bytes']=sum(l['raw_bytes'] for l in report['layers'].values())
    report['regions']=regions;report['frames']=frames
    (runtime/'manifest.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n',encoding='utf-8',newline='\n')
    print(json.dumps({k:v for k,v in report.items() if k not in ('regions','frames')},ensure_ascii=False,indent=2))
    return report
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-root',type=Path,default=ROOT,
                        help='Output project root; approved input PNGs remain in this project.')
    build(parser.parse_args().output_root)
