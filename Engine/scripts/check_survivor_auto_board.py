"""Short automatic-attack check through the existing benchmark mailbox.

Does not take over UART. Measurements run without debugger polling; all
registers are preserved during the endpoint reads. Restores the target count.
"""
import argparse
import json
from pathlib import Path
import re
import socket
import time

ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--output',type=Path,required=True)
p.add_argument('--snapshot-only',action='store_true')
p.add_argument('--restore-count',type=int)
a=p.parse_args()
a.output.mkdir(parents=True,exist_ok=True)

def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as client:
        client.settimeout(40);client.sendall(('capture {'+command+'}\x1a').encode())
        data=bytearray()
        while b'\x1a' not in data:
            chunk=client.recv(65536)
            if not chunk: raise RuntimeError('Debugger disconnected')
            data.extend(chunk)
    return data.split(b'\x1a',1)[0].decode(errors='replace')

raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
hud=(a.output/'hud.rgb565').resolve().as_posix()
rpc('source {'+raw+'};set auto_hud_path {'+hud+'};'+r'''
proc survivor_auto_io {request} {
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
        if {$request eq "hud"} {
            global auto_hud_path
            dump_image $auto_hud_path [lindex [read_memory 0xa00000 32 24] 23] 245760
        }
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        engine_raw_debug_write 0x10b80000 0x02000000
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo AUTO_IO_PASS
}
''')

def io(label,request=()):
    text=rpc('survivor_auto_io {'+' '.join(map(str,request))+'}')
    (a.output/(label+'.log')).write_text(text,encoding='utf-8')
    if 'AUTO_IO_PASS' not in text: raise RuntimeError(text)
    fields={key:[int(v,0) for v in re.search(key+r' = ([^\r\n]+)',text)[1].split()]
            for key in ('BENCH','STATUS')}
    s=fields['STATUS']
    assert s[0]==0x53565231 and s[15]==0 and s[11:13]==[0,0],fields
    return fields

initial=io('initial')
if a.snapshot_only:
    (a.output/'initial.json').write_text(json.dumps(initial,indent=2)+'\n',encoding='utf-8')
    print('SURVIVOR_SNAPSHOT_PASS target='+str(initial['STATUS'][28]))
else:
    restore=initial['STATUS'][28] if a.restore_count is None else a.restore_count
    if not 0<=restore<=4096: raise ValueError('restore count must be 0..4096')
    sequence=initial['BENCH'][0]+1
    try:
        # Six simulated seconds, no movement or attack input. The first
        # weapons are due at t=0, then 9/24/150 nominal ticks respectively.
        io('request',[sequence,1,128,0,360,0])
        time.sleep(15)
        completed=io('completed');b=completed['BENCH'];s=completed['STATUS']
        assert b[8]==sequence and s[1]==360,completed
        assert s[5:8]==[41,16,3] and s[19]==0,completed
        assert 0<s[8]<=128 and s[28]==128 and b[17]>0,completed
    finally:
        io('restore',[sequence+1,0,restore,0,0,0])
        time.sleep(2)
        running=io('running',['hud'])
    s=running['STATUS']
    assert s[28]==restore and not s[16] and s[19]==0 and s[6]>0 and s[7]>0,running
    summary=dict(status='PASS',hardware_tested=True,scope='real-board 360 fixed-time steps without input; endpoint debug reads only',
                 automatic_shots=completed['STATUS'][5],automatic_melee=completed['STATUS'][6],
                 automatic_waves=completed['STATUS'][7],measured_fps=completed['BENCH'][17]/10,
                 completed=completed,running=running,restored_population=restore,
                 physical_gamepad_tested=False,hdmi_appearance_checked=False)
    (a.output/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
    print('SURVIVOR_AUTO_BOARD_PASS shots=41 melee=16 waves=3 held=0 target='+str(restore))
