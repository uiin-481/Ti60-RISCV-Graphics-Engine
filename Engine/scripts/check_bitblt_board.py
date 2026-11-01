"""Bounded real-board measurements, with no debugger polling during samples.
Requires the demo loaded by load_game_board.py. Does not touch Flash or UART.
"""
import argparse,hashlib,json,re,socket,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
header=(ROOT/'software/include/bitblt_demo.h').read_text()
WIDTH=int(re.search(r'#define DEMO_WIDTH (\d+)u',header)[1])
HEIGHT=int(re.search(r'#define DEMO_HEIGHT (\d+)u',header)[1])
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True)
p.add_argument('--case',choices=['default','small_max','large_max','dense_max','basic','zero','restore','snapshot'],required=True)
p.add_argument('--capture',action='store_true');a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True)
cases={'default':(1024,19,60,8),'small_max':(4096,17,60,12),'large_max':(4096,21,30,15),
       'dense_max':(4096,31,12,30),'basic':(32,18,60,5),'zero':(0,19,30,5),'restore':(32,18,0,3)}
def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as s:
        s.settimeout(600);s.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            b=s.recv(65536)
            if not b:raise RuntimeError('Debugger disconnected')
            data.extend(b)
    return data.split(b'\x1a',1)[0].decode(errors='replace')
raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
capture=(a.output/(a.case+'.rgb565')).resolve().as_posix()
rpc('source {'+raw+'};set bitblt_capture {'+capture+'};'+r'''
proc bitblt_io {request capture} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        halt
        wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        if {[llength $request]==6} {
            write_memory 0xf900af84 32 [lrange $request 1 3]
            write_memory 0xf900afd0 32 [lrange $request 4 5]
            write_memory 0xf900af80 32 [list [lindex $request 0]]
        }
        echo "BENCH = [read_memory 0xf900af80 32 22]"
        set status [read_memory 0xa00000 32 20]
        echo "STATUS = $status"
        if {$capture} {
            global bitblt_capture
            dump_image $bitblt_capture [lindex $status 13] @FRAME_BYTES@
        }
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        engine_raw_debug_write 0x10b80000 0x02000000
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo BITBLT_IO_PASS
}
'''.replace('@FRAME_BYTES@',str(WIDTH*HEIGHT*2)))
def io(label,request=(),capture=False):
    out=rpc('bitblt_io {'+' '.join(map(str,request))+'} '+str(int(capture)))
    (a.output/(a.case+'_'+label+'.log')).write_text(out,encoding='utf-8')
    if 'BITBLT_IO_PASS' not in out:raise RuntimeError(out)
    result={k:[int(v,0) for v in re.search(k+r' = ([^\r\n]+)',out)[1].split()] for k in ('BENCH','STATUS')}
    s=result['STATUS'];assert s[0]==0x424c5431 and s[15]==0 and s[11]==0,result
    return result
initial=io('initial')
if a.case=='snapshot':result=io('final',capture=a.capture)
else:
    count,flags,goal,wait=cases[a.case];seq=initial['BENCH'][0]+1
    details,style=(128|(80<<10)|(1<<23),0x07ff|(112<<16)) if a.case in ('basic','restore') else (0x840100,0x8007ff)
    io('request',(seq,count,flags,goal,details,style));time.sleep(wait)
    result=io('final',capture=a.capture)
    b=result['BENCH'];s=result['STATUS']
    assert b[4]==seq and s[3:5]==[count,flags],result
    if goal:assert b[5]==seq and b[14]==goal and b[11]==0,result
    result.update(count=count,size=[8,16,24,32][(flags>>1)&3],concentrated=bool(flags&8),samples=goal,
                  config=dict(count=count,flags=flags,details=details,style=style),
                  fps=b[6]/10,draw_us=b[7],draw_max_us=b[8],cpu_submit_us=b[9],prep_us=b[12],repeats=b[10])
inputs=[*sorted((ROOT/'software/bitblt_demo').glob('*.[ch]')),
        ROOT/'software/apps/soc_controller/demo_mode.c',ROOT/'software/include/bitblt_demo.h',Path(__file__).resolve()]
result.update(hardware_tested=True,status='PASS',case=a.case,
              source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs})
(a.output/(a.case+'.json')).write_text(json.dumps(result,indent=2)+'\n')
if a.capture:
    from PIL import Image
    data=Path(capture).read_bytes();image=Image.new('RGB',(WIDTH,HEIGHT))
    image.putdata([(((v>>11)&31)*255//31,((v>>5)&63)*255//63,(v&31)*255//31)
                   for v in (int.from_bytes(data[i:i+2],'little') for i in range(0,len(data),2))])
    image.save(a.output/(a.case+'.png'))
print(json.dumps(result,indent=2))
