"""Replay an identical dense fixture at a logic-step boundary on the real board.

Mode 3 restores LOG+0x1000 and times fixed or elapsed-duration steps. The debugger only
writes that staging area and the mailbox, preserving every CPU register.
Finishing resets the game to the requested population (not a session restore).
"""
import argparse
import hashlib
import json
import re
import socket
import struct
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--fixture', type=Path, required=True)
p.add_argument('--output', type=Path, required=True)
p.add_argument('--restore-count', type=int, default=4096)
p.add_argument('--realtime-only', action='store_true',
               help='Use normal elapsed Q8 time instead of fixed steps (updated firmware required)')
p.add_argument('--idle', action='store_true', help='Use stationary input for the elapsed-time test')
a = p.parse_args()
if a.idle and not a.realtime_only:
    p.error('--idle requires --realtime-only')
data = a.fixture.read_bytes()
if len(data) != 164880 or not 0 <= a.restore_count <= 4096:
    p.error('Expected a 4096-slot game snapshot and population 0..4096')
a.output.mkdir(parents=True, exist_ok=False)
target = struct.unpack_from('<H', data, 68)[0]

def rpc(command):
    with socket.create_connection(('127.0.0.1', 16666), timeout=5) as client:
        client.settimeout(120)
        client.sendall(('capture {' + command + '}\x1a').encode())
        reply = bytearray()
        while b'\x1a' not in reply:
            chunk = client.recv(65536)
            if not chunk:
                raise RuntimeError('Debugger disconnected')
            reply.extend(chunk)
    return reply.split(b'\x1a', 1)[0].decode(errors='replace')

raw = (ROOT / 'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
rpc('source {' + raw + '};' + r'''
proc survivor_steering_io {request fixture readback} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        halt
        wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        if {$fixture ne ""} {
            load_image $fixture 0xa01000 bin
            dump_image $readback 0xa01000 164880
        }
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
    echo STEERING_IO_PASS
}
''')

def io(request=(), fixture=None):
    command = 'survivor_steering_io {' + ' '.join(map(str, request)) + '} {'
    command += fixture.resolve().as_posix() if fixture else ''
    readback = a.output.resolve() / 'fixture_readback.bin'
    log = rpc(command + '} {' + readback.as_posix() + '}')
    if 'STEERING_IO_PASS' not in log or re.search(r'(?im)^.*(error|differs|mismatch).*$', log):
        (a.output / 'debug_error.log').write_text(log)
        raise RuntimeError(log)
    if fixture and readback.read_bytes() != data:
        raise RuntimeError('Staged fixture readback differs')
    result = {key: [int(v, 0) for v in re.search(key + r' = ([^\r\n]+)', log)[1].split()]
              for key in ('BENCH', 'STATUS')}
    if result['STATUS'][15]:
        raise RuntimeError(result)
    return result

initial = io(fixture=a.fixture)
sequence = initial['BENCH'][0]
rows = []
try:
    cases = [('dense_realtime_idle' if a.idle else 'dense_realtime_combat', 0, 0 if a.idle else 1)] if a.realtime_only else [
        ('dense_tick', 256, 0), ('dense_long_step', 1024, 0), ('dense_moving_combat', 256, 1)]
    for name, duration, pattern in cases:
        sequence += 1
        io([sequence, 3, target, duration, 120, pattern])
        deadline = time.monotonic() + 40
        # Let the measured elapsed-time run finish before halting for a read.
        # A mid-run JTAG pause would become part of the next game duration.
        time.sleep(15 if a.realtime_only else 8)
        reads = 0
        while True:
            result = io()
            reads += 1
            if result['BENCH'][8] == sequence:
                break
            if time.monotonic() > deadline:
                raise RuntimeError(result)
            time.sleep(3)
        b, s = result['BENCH'], result['STATUS']
        assert s[28] == target and s[11:13] == [0, 0], result
        if a.realtime_only:
            assert s[1] > struct.unpack_from('<I', data)[0], 'Firmware did not advance elapsed time'
        keys = ['logic_us', 'enemy_us', 'projectile_us', 'refill_us', 'export_us', 'tiles_us', 'draw_us']
        row = dict(name=name, duration=duration, actual_population=s[8], target_population=s[28],
                   elapsed_duration=a.realtime_only, last_hud_step_us=s[31],
                   debug_polls_before_completion=reads-1,
                   **dict(zip(keys, b[9:16])),
                   **dict(zip(['move_us', 'crowd_setup_us', 'crowd_apply_us', 'combat_us'], b[21:25])),
                   frames=b[16], fps=b[17]/10, state_hash=f'{b[18]:08x}',
                   shots_fired=b[19], contacts=b[20], status=s)
        rows.append(row)
        (a.output / (name + '.json')).write_text(json.dumps(row, indent=2) + '\n')
        print(json.dumps(row), flush=True)
finally:
    sequence += 1
    io([sequence, 0, a.restore_count, 0, 0, 0])

summary = dict(status='PASS', cases=rows, reset_population=a.restore_count,
               fixture_sha256=hashlib.sha256(data).hexdigest(),
               scope=('real-board 120 elapsed-time steps' if a.realtime_only else 'real-board 120 fixed-step fixture replays')+
                     '; first 29 steps excluded; final game reset')
(a.output / 'summary.json').write_text(json.dumps(summary, indent=2) + '\n')
print('SURVIVOR_STEERING_BOARD_PASS')
