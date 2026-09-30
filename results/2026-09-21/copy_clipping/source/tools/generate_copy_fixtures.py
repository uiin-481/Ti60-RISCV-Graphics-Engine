"""用独立软件渲染器生成复制/裁剪向量；每例比较全部64KiB内存。"""
import json
import random
from pathlib import Path
from reference_renderer import Surface, draw

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/copy_fixtures"
FIELDS = "OP SRC DST WIDTH HEIGHT SRC_STRIDE DST_STRIDE COLOR WINDOW_BASE WINDOW_LIMIT SRC_WINDOW_BASE SRC_WINDOW_LIMIT DST_SURFACE_WIDTH DST_SURFACE_HEIGHT SRC_SURFACE_WIDTH SRC_SURFACE_HEIGHT DST_X DST_Y SRC_X SRC_Y".split()


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    cases = []
    template = dict(zip(FIELDS, [2, 0x1002, 0x9006, 35, 7, 144, 160, 0x39e7,
                               0x9006, 0xa000, 0x1002, 0x2000, 64, 16, 64, 16, 0, 0, 0, 0]))

    def add(name, result=0, no_bus=False, injection=(0, 0, 0, 0), oracle_width=None, **changes):
        values = dict(template, **changes)
        cases.append((name, values, result, no_bus, injection, oracle_width))

    add("独立行跨度")
    for sx in range(8):
        add(f"源目标字节偏移{sx}", SRC=0x1000+sx*2, DST=0x9000+((sx+3)%8)*2,
            SRC_WINDOW_BASE=0x1000, WINDOW_BASE=0x9000, WIDTH=19)
    for x, y, sx, sy in [(-5,-2,3,1),(2,1,-7,-3),(60,14,61,15),(-100,0,0,0),
                          (0,0,80,0),(-2147483648,0,0,0),(2147483647,0,0,0)]:
        add(f"联合裁剪{x},{y},{sx},{sy}", DST_X=x,DST_Y=y,SRC_X=sx,SRC_Y=sy,
            no_bus=(x in (-100,-2147483648,2147483647) or sx==80))
    add("跨4KiB", SRC=0x1ffe, DST=0x9ff2, SRC_WINDOW_BASE=0x1000,SRC_WINDOW_LIMIT=0x4000,
        WINDOW_BASE=0x9000,WINDOW_LIMIT=0xc000,WIDTH=271,HEIGHT=2,
        SRC_SURFACE_WIDTH=300,SRC_SURFACE_HEIGHT=2,DST_SURFACE_WIDTH=300,DST_SURFACE_HEIGHT=2,
        SRC_STRIDE=610,DST_STRIDE=614)
    add("一像素最小授权窗口",SRC=0x1ffe,DST=0x9ffe,WIDTH=1,HEIGHT=1,
        SRC_WINDOW_BASE=0x1ffe,SRC_WINDOW_LIMIT=0x2000,WINDOW_BASE=0x9ffe,WINDOW_LIMIT=0xa000,
        SRC_SURFACE_WIDTH=1,SRC_SURFACE_HEIGHT=1,DST_SURFACE_WIDTH=1,DST_SURFACE_HEIGHT=1,
        SRC_STRIDE=2,DST_STRIDE=2)
    for dx,dy,sx,sy in [(1,0,0,0),(0,0,1,0),(0,1,0,0),(0,0,0,1),(3,2,0,0),(0,0,3,2),(0,0,0,0),(-3,-1,0,0)]:
        add(f"重叠{dx},{dy},{sx},{sy}", SRC=0x3002,DST=0x3002,SRC_STRIDE=160,DST_STRIDE=160,
            SRC_WINDOW_BASE=0x3002,SRC_WINDOW_LIMIT=0x5000,WINDOW_BASE=0x3002,WINDOW_LIMIT=0x5000,
            DST_X=dx,DST_Y=dy,SRC_X=sx,SRC_Y=sy)
    add("不同跨度的重叠包围区", result=4,no_bus=True,SRC=0x3002,DST=0x3002,
        SRC_WINDOW_BASE=0x3002,SRC_WINDOW_LIMIT=0x5000,WINDOW_BASE=0x3002,WINDOW_LIMIT=0x5000)
    for op in [1,2]:
        add(f"零宽{op}", OP=op,WIDTH=0,SRC=0xffffffff,DST=0xffffffff,no_bus=True)
        add(f"零高{op}", OP=op,HEIGHT=0,no_bus=True)
        add(f"填充或复制裁剪{op}", OP=op,DST_X=-5,DST_Y=-2,SRC_X=1,SRC_Y=1)
    for change in [dict(WIDTH=65536),dict(HEIGHT=65536),dict(DST_SURFACE_WIDTH=65536),
                   dict(SRC_SURFACE_HEIGHT=65536),dict(SRC=0x1003),dict(DST=0x9007),
                   dict(SRC_STRIDE=143),dict(DST_STRIDE=159),dict(SRC_STRIDE=126),
                   dict(DST_STRIDE=126),dict(SRC_WINDOW_LIMIT=0x1004),dict(WINDOW_LIMIT=0x9008),
                   dict(SRC_WINDOW_LIMIT=0x10000001),dict(WINDOW_LIMIT=0),
                   dict(SRC_STRIDE=0xfffffffe),dict(DST_STRIDE=0xfffffffe)]:
        add("拒绝"+str(change),result=2,no_bus=True,**change)
    add("未实现颜色键",OP=3,result=1,no_bus=True)
    rng=random.Random(20260921)
    for i in range(64):
        add(f"随机复制{i}", WIDTH=rng.randrange(1,100),HEIGHT=rng.randrange(1,25),
            DST_X=rng.randrange(-20,70),DST_Y=rng.randrange(-5,18),
            SRC_X=rng.randrange(-20,70),SRC_Y=rng.randrange(-5,18))
    for label,inj in [("R SLVERR",(0,2,0,0)),("R DECERR",(0,3,0,0)),("错误RID",(0,0,0,1)),
                      ("B SLVERR",(2,0,0,0)),("B DECERR",(3,0,0,0)),("错误BID",(0,0,1,0))]:
        add(label,result=3,injection=inj,oracle_width=8 if inj[0] or inj[2] else 0,
            SRC=0x1000,DST=0x9000,WIDTH=20,HEIGHT=1,SRC_WINDOW_BASE=0x1000,WINDOW_BASE=0x9000)
    add("读突发中联动复位后重新提交",SRC=0x1000,DST=0x9000,WIDTH=20,HEIGHT=1,
        SRC_WINDOW_BASE=0x1000,WINDOW_BASE=0x9000)
    initial=bytearray(((i*29) ^ (i>>3) ^ 0xa5) & 255 for i in range(65536))
    (OUT/'initial.mem').write_text('\n'.join(f'{x:02x}' for x in initial)+'\n',encoding='ascii')
    with (OUT/'cases.txt').open('w',encoding='ascii') as stream:
        for index,(name,v,result,no_bus,inj,oracle_width) in enumerate(cases):
            memory=bytearray(initial)
            if result==0 or oracle_width:
                dst=Surface(memory,v['DST_SURFACE_WIDTH'],v['DST_SURFACE_HEIGHT'],v['DST_STRIDE'],v['DST']) if v['WIDTH'] and v['HEIGHT'] else None
                src=Surface(memory,v['SRC_SURFACE_WIDTH'],v['SRC_SURFACE_HEIGHT'],v['SRC_STRIDE'],v['SRC']) if dst and v['OP']==2 else None
                if dst:
                    draw(dst,dict(op='copy' if v['OP']==2 else 'fill',x=v['DST_X'],y=v['DST_Y'],
                                  src_x=v['SRC_X'],src_y=v['SRC_Y'],width=oracle_width or v['WIDTH'],
                                  height=v['HEIGHT'],color=v['COLOR']),src)
            values=[v[key] for key in FIELDS]+[result,int(no_bus),*inj]
            stream.write(' '.join(f'{x & 0xffffffff:08x}' for x in values)+'\n')
            sparse=[]
            for address in range(65536):
                if memory[address]!=initial[address]: sparse.append(f'@{address:04x}\n{memory[address]:02x}\n')
            (OUT/f'expected_{index}.mem').write_text(''.join(sparse) or '@0000\n'+f'{initial[0]:02x}\n',encoding='ascii')
    spec=json.loads((ROOT/'spec/engine.json').read_text(encoding='utf-8'))
    (OUT/'registers.mem').write_text('\n'.join(f'{spec["registers"][key]:04x}' for key in FIELDS)+'\n',encoding='ascii')
    (OUT/'manifest.json').write_text(json.dumps({'seed':20260921,'cases':len(cases),'names':[c[0] for c in cases]},ensure_ascii=False,indent=2),encoding='utf-8')
    print(f'复制/裁剪向量：{len(cases)}组')


if __name__=='__main__':
    main()
