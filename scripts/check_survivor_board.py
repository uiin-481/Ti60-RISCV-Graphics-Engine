"""One short board smoke check via the existing UART and state-preserving JTAG.

Checks attacks, invulnerability, HUD counters and population control, then leaves a fresh running game.
No stress sweep, long run, Flash write or physical-gamepad claim.
"""
import argparse
import json
from pathlib import Path
import re
import socket
import time
import serial

ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--serial',required=True)
parser.add_argument('--output',type=Path,required=True)
args=parser.parse_args()
args.output.mkdir(parents=True,exist_ok=True)
raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()

def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as client:
        client.settimeout(40)
        client.sendall(('capture {'+command+'}\x1a').encode())
        data=bytearray()
        while b'\x1a' not in data:
            chunk=client.recv(65536)
            if not chunk: raise RuntimeError('Debug server disconnected')
            data.extend(chunk)
    return data.split(b'\x1a',1)[0].decode(errors='replace')

setup='source {'+raw+'};'+r'''
proc survivor_snapshot {} {
    poll off
    set saved {}
    set halted 0
    set flags [engine_raw_debug_transfer 0x100000000042e0000000]
    set was_halted [expr {([expr "0x$flags"] & 2) != 0}]
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set halted 1
        halt
        wait_halt 2000
        for {set n 1} {$n < 32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        echo "SURVIVOR_STATUS = [read_memory 0xa00000 32 32]"
        echo "DISPLAY = [read_memory 0xf8101058 32 3]"
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        if {$halted && !$was_halted} {engine_raw_debug_write 0x10b80000 0x02000000}
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    if {$was_halted} {error "CPU was already halted"}
    echo SURVIVOR_SNAPSHOT_PASS
}
'''
rpc(setup)
records=[]
def snapshot(label,capture=False):
    if capture:
        path=(args.output/'hud.rgb565').resolve().as_posix()
        # The status stores a completed framebuffer; halt before reading it.
        prefix=setup.replace('echo "DISPLAY = [read_memory 0xf8101058 32 3]"',
            'echo "DISPLAY = [read_memory 0xf8101058 32 3]"; '+
            'dump_image {'+path+'} [lindex [read_memory 0xa00000 32 24] 23] 245760')
        rpc(prefix)
    text=rpc('survivor_snapshot')
    if capture: rpc(setup)
    (args.output/(label+'.log')).write_text(text,encoding='utf-8')
    if 'SURVIVOR_SNAPSHOT_PASS' not in text: raise RuntimeError(text)
    values=[int(x,0) for x in re.search(r'SURVIVOR_STATUS = ([^\r\n]+)',text)[1].split()]
    display=[int(x,0) for x in re.search(r'DISPLAY = ([^\r\n]+)',text)[1].split()]
    assert values[0]==0x53565231 and values[15]==0,values
    assert values[11:13]==[0,0] and display[1:]==[0,0],(values,display)
    records.append(dict(label=label,status=values,display=display))
    return values

def packet(value,kind=0x55):
    data=bytearray([0xaa,kind,value&255,value>>8]);crc=0
    for byte in data:
        crc^=byte
        for _ in range(8): crc=((crc<<1)^ (7 if crc&128 else 0))&255
    return data+bytes([crc])

with serial.Serial(args.serial,115200,timeout=.05,write_timeout=2) as uart:
    def send(value): uart.write(packet(value));uart.flush()
    try:
        send(256);time.sleep(.12);send(0);time.sleep(.12)
        baseline=snapshot('baseline')
        send(2);time.sleep(.5);send(0);time.sleep(.1)
        after=snapshot('movement_and_attacks')
        assert after[1]>baseline[1] and after[2]>baseline[2],(baseline,after)
        assert after[17]>baseline[17] and after[19]==0,(baseline,after)
        assert after[5]>baseline[5] and after[6]>baseline[6] and after[7]>=baseline[7],after
        uart.write(packet(0,0x56));uart.flush();time.sleep(.12)
        empty=snapshot('population_zero');assert empty[8]==0 and empty[28]==0 and empty[29]==1,empty
        uart.write(packet(256,0x56));uart.flush();time.sleep(1.2)
        measured=snapshot('population_256_hud',True)
        assert measured[8]==256 and measured[28]==256 and measured[24]>0,measured
        assert measured[25]>0 and measured[26]>0 and measured[27]>0,measured
        uart.write(packet(4096,0x56));uart.flush();time.sleep(.4)
        maximum=snapshot('population_capacity');assert 512<maximum[8]<=4096 and maximum[28]==4096,maximum
        uart.write(packet(64,0x56));uart.flush();time.sleep(.2)
        reduced=snapshot('population_64');assert reduced[8]==64 and reduced[28]==64,reduced
        uart.write(packet(128,0x56));uart.flush();time.sleep(.1)
        send(256);time.sleep(.12);send(0);time.sleep(.12)
        ready=snapshot('fresh_running')
        assert ready[16]==0 and ready[3]==100 and all(ready[i]>0 for i in (5,6,7)) and ready[29]==1,ready
    finally:
        send(0)
(args.output/'summary.json').write_text(json.dumps(dict(status='PASS',records=records,
    scope='short real UART/JTAG check; physical controller and HDMI appearance not checked',
    final_state='128 enemies, invulnerable player, running, all serial keys released'),indent=2)+'\n',encoding='utf-8')
print('SURVIVOR_BOARD_PASS attacks god_mode HUD population_0_256_4096_64; 128 enemies running')
