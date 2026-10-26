"""Read a running Starport board without changing its CPU register state."""
import argparse
import json
from pathlib import Path
import re
import socket
import time
import serial

ROOT=Path(__file__).resolve().parents[1]

def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as connection:
        connection.settimeout(600)
        checked='if {[catch {'+command+'} detail]} {echo "HOST_COMMAND_ERROR: $detail"}'
        connection.sendall(('capture {'+checked+'}\x1a').encode())
        data=bytearray()
        while b'\x1a' not in data:
            chunk=connection.recv(65536)
            if not chunk: raise RuntimeError('Debugger disconnected')
            data.extend(chunk)
    text=data.split(b'\x1a')[0].decode(errors='replace')
    if 'HOST_COMMAND_ERROR' in text: raise RuntimeError(text)
    return text

def packet(value,kind=0x55):
    data=bytearray([0xaa,kind,value&255,value>>8,0]); crc=0
    for byte in data[:4]:
        crc^=byte
        for _ in range(8): crc=((crc<<1)^(7 if crc&128 else 0))&255
    data[4]=crc
    return data

def send(value,kind=0x55):
    uart=serial.Serial(port=None,baudrate=115200,timeout=.2)
    uart.dtr=False; uart.rts=False; uart.port='COM14'; uart.open()
    try: uart.write(packet(value,kind)); uart.flush()
    finally: uart.close()

def paused_command(commands):
    raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
    script='source {'+raw+'}; poll off; set saved {}; set halted 0; '+r'''
    set flags [engine_raw_debug_transfer 0x100000000042e0000000]
    if {[expr "0x$flags"] & 2} {error "CPU was already halted"}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set halted 1
        halt; wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        '''+commands+r'''
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        if {$halted} {engine_raw_debug_write 0x10b80000 0x02000000}
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo STARPORT_PROBE_PASS
    '''
    return rpc(script)


def probe(output,dump=False):
    output=Path(output).resolve(); output.parent.mkdir(parents=True,exist_ok=True)
    commands=''
    if dump:
        commands='''
        if {[lindex $status 35]!=3 || [lindex $status 31]!=0} {error "Request an exact frame capture first"}
        set commands_address [lindex $status 29]
        if {$commands_address!=0x07600000} {error "Invalid native command address"}
        set address [lindex $status 23]
        if {$address!=0x200000 && $address!=0x400000 && $address!=0x600000} {error "Invalid frame address"}
        set count [lindex $status 9]
        if {$count<1 || $count>16384} {error "Invalid command count"}
        dump_image {'''+output.with_suffix('.rgb565').as_posix()+'''} $address 1036800
        dump_image {'''+output.with_suffix('.commands').as_posix()+'''} $commands_address [expr {$count*44}]
        '''
    commands='''
        set status [read_memory 0xa00000 32 40]
        echo "STATUS $status"
        echo "DISPLAY [read_memory 0xf8101000 32 34]"
        echo "ENGINE [read_memory 0xf8100000 32 16]"
        '''+commands
    text=paused_command(commands); output.with_suffix('.log').write_text(text)
    data={}
    for name in ('STATUS','DISPLAY','ENGINE'):
        match=re.search(r'^'+name+r' (.+)$',text,re.M)
        if not match: raise RuntimeError(text)
        data[name.lower()]=[int(x,0) for x in match[1].split()]
    output.with_suffix('.json').write_text(json.dumps(data,indent=2)+'\n')
    s=data['status']
    assert s[0]==0x53505431, 'Not the Starport runtime'
    print(json.dumps(dict(submitted=s[1],presented=s[2],tick=s[3],phase=s[4],enemies=s[5],
        logic_ms=s[6]/200000,logic_steps=s[7],view_ms=s[8]/200000,commands=s[9],
        draw_ms=s[10]/200000,submit_ms=s[26]/200000,present_wait_ms=s[27]/200000,buffer_wait_ms=s[28]/200000,pending=s[31],capture=s[35],underflows=s[11],read_errors=s[12],error=s[15],hp=s[18],
        boss_hp=s[20],framebuffer=hex(s[23]),present_fps=s[25]/10,total_steps=s[32],dropped_steps=s[33],
        game_speed_percent=round(100*s[32]/(s[32]+s[33]),2) if s[32]+s[33] else None),indent=2),flush=True)
    return data

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output',type=Path,required=True); p.add_argument('--dump',action='store_true')
    p.add_argument('--input',type=lambda x:int(x,0)); p.add_argument('--wait',type=float,default=.5)
    args=p.parse_args()
    if args.input is not None: send(args.input); time.sleep(args.wait)
    probe(args.output,args.dump)
