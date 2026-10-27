"""用独立软件渲染器生成复制/裁剪向量；每例比较全部64KiB内存。"""
import json
import random
from pathlib import Path
from reference_renderer import Surface, draw

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/copy_fixtures"
FIELDS = "OP SRC DST WIDTH HEIGHT SRC_STRIDE DST_STRIDE COLOR WINDOW_BASE WINDOW_LIMIT SRC_WINDOW_BASE SRC_WINDOW_LIMIT DST_SURFACE_WIDTH DST_SURFACE_HEIGHT SRC_SURFACE_WIDTH SRC_SURFACE_HEIGHT DST_X DST_Y SRC_X SRC_Y KEY ALPHA FLAGS".split()


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    cases = []
    template = dict(zip(FIELDS, [2, 0x1002, 0x9006, 35, 7, 144, 160, 0x39e7,
                               0x9006, 0xa000, 0x1002, 0x2000, 64, 16, 64, 16, 0, 0, 0, 0, 0, 255, 0]))

    def add(name, result=0, no_bus=False, injection=(0, 0, 0, 0), oracle_width=None, target_error=False, traffic=(-1,-1,-1), **changes):
        values = dict(template, **changes)
        cases.append((name, values, result, no_bus, injection, oracle_width, target_error, traffic))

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
    add("未分配操作码",OP=99,result=1,no_bus=True)
    rng=random.Random(20260921)
    for i in range(64):
        add(f"随机复制{i}", WIDTH=rng.randrange(1,100),HEIGHT=rng.randrange(1,25),
            DST_X=rng.randrange(-20,70),DST_Y=rng.randrange(-5,18),
            SRC_X=rng.randrange(-20,70),SRC_Y=rng.randrange(-5,18))
    for label,inj in [("R SLVERR",(0,2,0,0)),("R DECERR",(0,3,0,0)),("错误RID",(0,0,0,1)),
                      ("B SLVERR",(2,0,0,0)),("B DECERR",(3,0,0,0)),("错误BID",(0,0,1,0))]:
        add(label,result=3,injection=inj,oracle_width=20 if inj[0] or inj[2] else 0,
            # The partial tail now shares the first source burst. Even on an
            # error all three issued beats must drain, with no target writes.
            traffic=(3,0,3) if inj[0] or inj[2] else (3,0,0),
            SRC=0x1000,DST=0x9000,WIDTH=20,HEIGHT=1,SRC_WINDOW_BASE=0x1000,WINDOW_BASE=0x9000)
    # traffic单位为AXI数据拍；授权窗口内的首尾整字只读一次，最窄窗口按像素读。
    # 端点和颜色键必须具有可核对的总线流量，而不仅是像素结果。
    small=dict(SRC=0x1000,DST=0x9000,WIDTH=8,HEIGHT=1,SRC_WINDOW_BASE=0x1000,WINDOW_BASE=0x9000,KEY=0xf81f)
    add("颜色键部分命中",OP=3,traffic=(1,0,1),**small)
    add("颜色键全部命中",OP=3,traffic=(1,0,0),**dict(small,SRC=0x2200,SRC_WINDOW_BASE=0x2200,SRC_WINDOW_LIMIT=0x2210,SRC_SURFACE_WIDTH=8,SRC_SURFACE_HEIGHT=1,SRC_STRIDE=16))
    add("Alpha全透明不访问地址",OP=4,ALPHA=0,no_bus=True,traffic=(0,0,0),**dict(small,SRC=0xffffffff,DST=0xffffffff))
    for a in [1,2,63,127,128,192,254,255]:
        add(f"Alpha{a}",OP=4,ALPHA=a,traffic=(1,0 if a==255 else 1,1),**small)
        add(f"颜色键先于Alpha{a}",OP=4,ALPHA=a,FLAGS=1,traffic=(1,0 if a==255 else 1,1),**small)
    add("颜色键全透明跳过背景",OP=4,ALPHA=128,FLAGS=1,traffic=(1,0,0),**dict(small,SRC=0x2200,SRC_WINDOW_BASE=0x2200,SRC_WINDOW_LIMIT=0x2210,SRC_SURFACE_WIDTH=8,SRC_SURFACE_HEIGHT=1,SRC_STRIDE=16))
    add("不适用的标志",OP=2,FLAGS=1,result=1,no_bus=True)
    for op in [3,4]:
        add(f"新操作联合裁剪{op}",OP=op,ALPHA=127,KEY=0xf81f,DST_X=-3,DST_Y=-1,SRC_X=2,SRC_Y=1)
        for dx,dy in [(1,0),(0,1),(-2,-1)]:
            add(f"新操作重叠{op},{dx},{dy}",OP=op,ALPHA=128,KEY=0xf81f,
                SRC=0x3002,DST=0x3002,SRC_STRIDE=160,DST_STRIDE=160,
                SRC_WINDOW_BASE=0x3002,SRC_WINDOW_LIMIT=0x5000,WINDOW_BASE=0x3002,WINDOW_LIMIT=0x5000,
                DST_X=dx,DST_Y=dy)
    for i in range(24):
        add(f"随机混合{i}",OP=4,ALPHA=rng.randrange(256),FLAGS=i%2,KEY=0xf81f,
            WIDTH=rng.randrange(1,90),HEIGHT=rng.randrange(1,20),DST_X=rng.randrange(-8,30),
            DST_Y=rng.randrange(-3,8),SRC_X=rng.randrange(-8,30),SRC_Y=rng.randrange(-3,8))
    for label,inj in [("背景R SLVERR",(0,2,0,0)),("背景R DECERR",(0,3,0,0)),("背景RID",(0,0,0,1))]:
        add(label,OP=4,ALPHA=128,result=3,injection=inj,target_error=True,traffic=(1,1,0),**small)
    add("混合写错误",OP=4,ALPHA=128,result=3,injection=(2,0,0,0),oracle_width=20,traffic=(3,3,3),**dict(small,WIDTH=20))
    # 最窄授权窗口分别落在八个像素银行，检查首尾有效位和单像素背景读。
    for lane in range(8):
        src=0x1800+lane*2;dst=0x9800+lane*2
        add(f"单像素窄窗口混合银行{lane}",OP=4,ALPHA=128,SRC=src,DST=dst,WIDTH=1,HEIGHT=1,
            SRC_STRIDE=2,DST_STRIDE=2,SRC_SURFACE_WIDTH=1,SRC_SURFACE_HEIGHT=1,
            DST_SURFACE_WIDTH=1,DST_SURFACE_HEIGHT=1,SRC_WINDOW_BASE=src,SRC_WINDOW_LIMIT=src+2,
            WINDOW_BASE=dst,WINDOW_LIMIT=dst+2,traffic=(1,1,1))
    # 大块透明混合与非对齐尾部，验证并行通路完整覆盖连续像素。
    for offset,alpha in [(0,127),(2,1),(6,254)]:
        add(f"大块混合{offset},{alpha}",OP=4,ALPHA=alpha,SRC=0x1000+offset,DST=0x9000+offset,
            WIDTH=256,HEIGHT=16,SRC_STRIDE=528,DST_STRIDE=528,
            SRC_SURFACE_WIDTH=256,SRC_SURFACE_HEIGHT=16,DST_SURFACE_WIDTH=256,DST_SURFACE_HEIGHT=16,
            SRC_WINDOW_BASE=0x1000,SRC_WINDOW_LIMIT=0x4000,WINDOW_BASE=0x9000,WINDOW_LIMIT=0xc000)
    # 连续背景先进入混合流水，再在末拍报告错误；本组不能写出任何像素。
    for label,inj in [("长背景SLVERR",(0,2,0,0)),("长背景DECERR",(0,3,0,0)),("长背景RID",(0,0,0,1))]:
        add(label,OP=4,ALPHA=128,result=3,injection=inj,target_error=True,traffic=(16,16,0),
            SRC=0x1000,DST=0x9000,WIDTH=128,HEIGHT=1,SRC_STRIDE=256,DST_STRIDE=256,
            SRC_SURFACE_WIDTH=128,SRC_SURFACE_HEIGHT=1,DST_SURFACE_WIDTH=128,DST_SURFACE_HEIGHT=1,
            SRC_WINDOW_BASE=0x1000,SRC_WINDOW_LIMIT=0x1100,WINDOW_BASE=0x9000,WINDOW_LIMIT=0x9100)
    wide=dict(SRC=0x6000,DST=0x9000,WIDTH=300,HEIGHT=1,SRC_STRIDE=608,DST_STRIDE=608,
        SRC_SURFACE_WIDTH=300,SRC_SURFACE_HEIGHT=1,DST_SURFACE_WIDTH=300,DST_SURFACE_HEIGHT=1,
        SRC_WINDOW_BASE=0x6000,SRC_WINDOW_LIMIT=0x6260,WINDOW_BASE=0x9000,WINDOW_LIMIT=0x9260)
    # 写响应不再逐组等待：首组响应出错时后续组可能已发出，写拍数介于首组与全部之间（-2表示该范围）。
    # 放在固定位置检查的“多组连续写合并”之前，不改变其倒数序号。
    add("多组写响应错误",result=3,injection=(2,0,0,0),traffic=(-1,-1,-2),**wide)
    add("多组连续写合并",traffic=(38,0,38),**wide)
    add("整拍透明孔洞分隔突发",OP=3,KEY=0xf81f,**wide)
    add("孔洞与全局混合写合并",OP=4,KEY=0xf81f,ALPHA=91,FLAGS=1,**wide)
    add("跨组反向重叠",SRC=0x6000,DST=0x6000,WIDTH=290,HEIGHT=1,
        SRC_STRIDE=608,DST_STRIDE=608,SRC_SURFACE_WIDTH=300,DST_SURFACE_WIDTH=300,
        SRC_SURFACE_HEIGHT=1,DST_SURFACE_HEIGHT=1,SRC_X=0,DST_X=3,
        SRC_WINDOW_BASE=0x6000,SRC_WINDOW_LIMIT=0x6260,WINDOW_BASE=0x6000,WINDOW_LIMIT=0x6260)
    add("读突发中联动复位后重新提交",SRC=0x1000,DST=0x9000,WIDTH=20,HEIGHT=1,
        SRC_WINDOW_BASE=0x1000,WINDOW_BASE=0x9000)
    initial=bytearray(((i*29) ^ (i>>3) ^ 0xa5) & 255 for i in range(65536))
    for i in range(8):
        initial[0x1000+2*i:0x1002+2*i]=(0xf81f if i%2==0 else 0x07e0+i).to_bytes(2,'little')
        initial[0x2200+2*i:0x2202+2*i]=(0xf81f).to_bytes(2,'little')
    for pixel in range(300):
        if pixel//8 in (0,3,4,15,16,20,31,35,37) or pixel%5==0:
            initial[0x6000+pixel*2:0x6002+pixel*2]=(0xf81f).to_bytes(2,'little')
    (OUT/'initial.mem').write_text('\n'.join(f'{x:02x}' for x in initial)+'\n',encoding='ascii')
    with (OUT/'cases.txt').open('w',encoding='ascii') as stream:
        for index,(name,v,result,no_bus,inj,oracle_width,target_error,traffic) in enumerate(cases):
            memory=bytearray(initial)
            if (result==0 or oracle_width) and not (v['OP']==4 and v['ALPHA']==0):
                dst=Surface(memory,v['DST_SURFACE_WIDTH'],v['DST_SURFACE_HEIGHT'],v['DST_STRIDE'],v['DST']) if v['WIDTH'] and v['HEIGHT'] else None
                src=Surface(memory,v['SRC_SURFACE_WIDTH'],v['SRC_SURFACE_HEIGHT'],v['SRC_STRIDE'],v['SRC']) if dst and v['OP'] in (2,3,4) else None
                if dst:
                    draw(dst,dict(op={1:'fill',2:'copy',3:'key',4:'alpha'}[v['OP']],x=v['DST_X'],y=v['DST_Y'],
                                  src_x=v['SRC_X'],src_y=v['SRC_Y'],width=oracle_width or v['WIDTH'],
                                  height=v['HEIGHT'],color=v['COLOR'],key=v['KEY'],alpha=v['ALPHA'],use_key=bool(v['FLAGS'])),src)
            values=[v[key] for key in FIELDS]+[result,int(no_bus),*inj,int(target_error),*traffic]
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
