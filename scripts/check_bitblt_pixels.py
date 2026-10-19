"""Read a few completed-frame pixels and compare with the BitBlt contract.
Run after the selected bounded case, which has drained the frame pipeline.
This is correctness checking only, not a software rendering benchmark.
"""
import argparse,json,re,socket
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True)
p.add_argument('--case',choices=['basic','large_max','dense_max'],default='basic');a=p.parse_args()
a.output.mkdir(parents=True,exist_ok=True)
case=json.loads((a.output/(a.case+'.json')).read_text());phase=case['BENCH'][15];base=case['BENCH'][13]
points=[(i*120+54,232) for i in range(8)]+[(140,360),(500,600),(840,840),
    (32,888),(96,952),(208,888),(272,952),(460,920),(600,920),(840,1000),
    (0,1079),(959,1079),(959,400),(940,800),(96,280),(863,855)]

def image(x,y,variant):
    r=x*31//767;g=y*63//639;b=24 if (x//32+y//32)&1 else 8
    if variant:r,b=b,r;g=63-g
    return 65535 if x%96<2 or y%160<2 else (r<<11)|(g<<5)|b
def sprite(x,y):
    d=(2*x+1-128)**2+(2*y+1-128)**2
    return 0xf81f if d>16384 else 0xffff if d<16384//5 else 0x07ff
def blend(s,d):
    out=0
    for shift,mask in ((11,31),(5,63),(0,31)):
        out|=((((s>>shift)&mask)*128+((d>>shift)&mask)*127+127)//255)<<shift
    return out
def expected_basic(x,y):
    value=0x0843
    def inside(dx,dy,w,h):return dx<=x<dx+w and dy<=y<dy+h
    if inside(0,208,960,48):value=[0xf800,0xfd20,0xffe0,0x07e0,0x07ff,0x001f,0x781f,0xffff][x//120]
    if inside(96,280,768,576):value=image(x-96,y-280,0)
    if inside(96,280,phase*6,576):value=image(x-96,y-280,1)
    if inside(phase*12-256,956,256,320):value=image(x-(phase*12-256),y-956,0)
    if inside(900,phase*12-320,256,320):value=image(x-900,y-(phase*12-320),1)
    for dx,alpha in ((32,False),(208,True)):
        if inside(dx,888,128,128):
            s=sprite(x-dx,y-888)
            if s!=0xf81f:value=blend(s,value) if alpha else s
    if inside(448,888,448,128):value=0x001f
    if inside(480,888,384,128):value=blend(image(x-480,y-888,0),value)
    return value

if a.case=='basic':
    expected=expected_basic;prefix='pixels'
else:
    # Independent scalar oracle, including exact RGB565 rounding and ordered
    # overlapping layers. No full-frame download or software speed comparison.
    n=case['size'];seed=0x715ab31d;instances=[]
    def next_random():
        global seed
        seed^=(seed<<13)&0xffffffff;seed^=seed>>17;seed^=(seed<<5)&0xffffffff
        return seed
    def triangle(v):
        v&=127
        return v-32 if v<64 else 96-v
    for i in range(case['count']):
        r,s=next_random(),next_random()
        x,y=(384+r%192,540+s%192) if case['concentrated'] else (64+r%(960-n-128),240+s%(1080-192-n-96))
        x+=2*triangle(phase+(r>>16));y+=triangle(phase*2+(s>>16))
        instances.append((x,y,[0x07ff,0xffe0,0xfa89,0x7f6c][i&3]))
    points=[(x,y) for x in (400,440,480,520,560) for y in (573,637,638,701,765)]
    points+=[(x+n//2+dx,y+n//2) for x,y,_ in instances[:8] for dx in (0,n//2-1)]
    points+=[(0,1079),(959,1079)]
    def expected(x,y):
        value=0x0843
        for sx,sy,color in instances:
            dx,dy=x-sx,y-sy
            if 0<=dx<n and 0<=dy<n:
                d=(2*dx+1-n)**2+(2*dy+1-n)**2
                if d<=n*n:value=blend(0xffff if d<n*n//5 else color,value)
        return value
    prefix=a.case+'_pixels'
addresses=[base+2*(960*y+x)&~3 for x,y in points]
raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
command='source {'+raw+'};'+r'''
poll off
set saved {}
set rc [catch {
    engine_raw_debug_write 0x10b80000 0x00020000
    engine_raw_wait_halted
    halt
    wait_halt 2000
    for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
    foreach address {@ADDRESSES@} {echo "PIXEL [read_memory $address 32 1]"}
} detail]
foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
engine_raw_debug_write 0x10b80000 0x02000000
poll off
if {$rc} {error $detail}
echo PIXELS_READ_PASS
'''.replace('@ADDRESSES@',' '.join(map(hex,addresses)))
with socket.create_connection(('127.0.0.1',16666),timeout=5) as s:
    s.settimeout(45);s.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
    while b'\x1a' not in data:data.extend(s.recv(65536))
out=data.split(b'\x1a',1)[0].decode(errors='replace');(a.output/(prefix+'.log')).write_text(out)
assert 'PIXELS_READ_PASS' in out,out
words=[int(v,0) for v in re.findall(r'PIXEL (0x[0-9a-fA-F]+)',out)]
assert len(words)==len(points),out
rows=[]
for (x,y),word in zip(points,words):
    got=(word>>(16*(x&1)))&65535;want=expected(x,y)
    rows.append(dict(x=x,y=y,actual=got,expected=want));assert got==want,rows[-1]
(a.output/(prefix+'.json')).write_text(json.dumps(dict(status='PASS',hardware_tested=True,case=a.case,phase=phase,pixels=rows),indent=2))
print(f'BITBLT_PIXELS_PASS {a.case}: {len(rows)} independent pixel checks')
