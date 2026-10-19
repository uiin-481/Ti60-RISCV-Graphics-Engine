"""Two short deterministic live-render board comparisons, preserving CPU registers.

Uses the CPU-local benchmark mailbox; no serial-port takeover or Flash write.
"""
import argparse,json,re,socket,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True)
p.add_argument('--population',type=int,default=4096)
p.add_argument('--restore-count',type=int);a=p.parse_args()
if not 0<=a.population<=4096: p.error('population must be 0..4096')
a.output.mkdir(parents=True,exist_ok=True)
address=0xf900af80
raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as client:
        client.settimeout(40);client.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            chunk=client.recv(65536)
            if not chunk: raise RuntimeError('Debugger disconnected')
            data.extend(chunk)
    return data.split(b'\x1a',1)[0].decode(errors='replace')
setup='source {'+raw+'};'+r'''
proc survivor_bench_io {request} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        halt
        wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        if {[llength $request]==6} {
            write_memory 0xf900af84 32 [lrange $request 1 5]
            write_memory 0xf900af80 32 [list [lindex $request 0]]
        }
        echo "BENCH = [read_memory 0xf900af80 32 25]"
        echo "STATUS = [read_memory 0xa00000 32 32]"
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        engine_raw_debug_write 0x10b80000 0x02000000
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo BENCH_IO_PASS
}
'''
rpc(setup)
def io(request=()):
    text=rpc('survivor_bench_io {'+' '.join(map(str,request))+'}')
    if 'BENCH_IO_PASS' not in text: raise RuntimeError(text)
    fields={key:[int(v,0) for v in re.search(key+r' = ([^\r\n]+)',text)[1].split()] for key in ['BENCH','STATUS']}
    if fields['STATUS'][15]: raise RuntimeError(fields)
    return fields
initial=io();restore=initial['STATUS'][28] if a.restore_count is None else a.restore_count
if not 0<=restore<=4096: raise ValueError('restore count must be 0..4096')
sequence=initial['BENCH'][0];rows=[]
try:
    for name,cluster,pattern in [('clustered_idle',1,0),('moving_combat',0,1)]:
        sequence+=1;io([sequence,1,a.population,cluster,120,pattern]);time.sleep(6)
        result=io()
        for _ in range(5):
            if result['BENCH'][8]==sequence: break
            time.sleep(2);result=io()
        b=result['BENCH'];s=result['STATUS']
        assert b[8]==sequence and 0<s[8]<=a.population and s[28]==a.population and s[11:13]==[0,0],result
        keys=['logic_us','enemy_us','projectile_us','refill_us','export_us','tiles_us','draw_us']
        row=dict(name=name,population=a.population,actual_population=s[8],target_population=s[28],**dict(zip(keys,b[9:16])),
                 **dict(zip(['move_us','crowd_setup_us','crowd_apply_us','combat_us'],b[21:25])),frames=b[16],fps=b[17]/10,
                 state_hash=f'{b[18]:08x}',shots_fired=b[19],contacts=b[20],status=s)
        rows.append(row);print(json.dumps(row),flush=True)
finally:
    sequence+=1;io([sequence,0,restore,0,0,0]);time.sleep(.1)
summary=dict(status='PASS',cases=rows,restored_population=restore,
    scope='two 120-step real-board fixed-seed cases; first 29 logic steps excluded from timing')
(a.output/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
print('SURVIVOR_BENCHMARK_PASS')
