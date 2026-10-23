"""Compare a drained current-demo accelerator frame against the shared C reference.

Run check_bitblt_board.py first with the current firmware. Historical case
records and old artwork are rejected rather than used as today's oracle.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import socket

from demo_reference import DemoReference, pixel, probes

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--output', type=Path, required=True)
parser.add_argument('--case', choices=['basic', 'default', 'small_max', 'large_max', 'dense_max', 'zero'], default='basic')
args = parser.parse_args()
case = json.loads((args.output/(args.case+'.json')).read_text(encoding='utf-8'))
assert case['status'] == 'PASS' and case['samples'] > 0
for name, digest in case['source_sha256'].items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest() == digest, name
bench = case['BENCH']
assert bench[4] == bench[5] and case['STATUS'][18:20] == [0, 0], 'Frame is not drained'
phase, base = bench[15], bench[13]
reference = DemoReference(args.output/'reference')
config = case['config']
data = reference.render(args.case, config['count'], config['flags'], config['details'], config['style'], phase)
points = probes()
addresses = [(base+2*(960*y+x)) & ~3 for x, y in points]
raw = (ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
command = 'source {'+raw+'};'+r'''
poll off
set saved {}
set rc [catch {
    engine_raw_debug_write 0x10b80000 0x00020000
    engine_raw_wait_halted
    halt
    wait_halt 2000
    for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
    echo "CURRENT [read_memory 0xa00000 32 20]"
    foreach address {@ADDRESSES@} {echo "PIXEL [read_memory $address 32 1]"}
} detail]
set cleanup [catch {
    foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
    engine_raw_debug_write 0x10b80000 0x02000000
} cleanup_detail]
poll off
if {$cleanup} {error $cleanup_detail}
if {$rc} {error $detail}
echo PIXELS_READ_PASS
'''.replace('@ADDRESSES@', ' '.join(map(hex, addresses)))
with socket.create_connection(('127.0.0.1', 16666), timeout=5) as client:
    client.settimeout(60)
    client.sendall(('capture {'+command+'}\x1a').encode())
    received = bytearray()
    while b'\x1a' not in received:
        part = client.recv(65536)
        if not part:
            raise RuntimeError('Debugger disconnected')
        received.extend(part)
output = received.split(b'\x1a', 1)[0].decode(errors='replace')
(args.output/(args.case+'_pixels.log')).write_text(output, encoding='utf-8')
assert 'PIXELS_READ_PASS' in output, output
current = [int(v, 0) for v in re.search(r'CURRENT ([^\r\n]+)', output)[1].split()]
assert current[0] == 0x424c5431 and current[13:15] == [base, phase]
assert current[3:5] == [config['count'], config['flags']] and current[18:20] == [0, 0]
words = [int(v, 0) for v in re.findall(r'PIXEL (0x[0-9a-fA-F]+)', output)]
assert len(words) == len(points), output
rows = [dict(x=x, y=y, actual=(word >> (16*(x & 1))) & 65535, expected=pixel(data, x, y))
        for (x, y), word in zip(points, words)]
assert all(row['actual'] == row['expected'] for row in rows), [r for r in rows if r['actual'] != r['expected']]
reference.verify_sources()
(args.output/(args.case+'_pixels.json')).write_text(json.dumps(dict(
    status='PASS', hardware_tested=True, case=args.case, phase=phase, config=config, pixels=rows,
    source_sha256=reference.hashes, reference_image_sha256=hashlib.sha256(data).hexdigest()), indent=2)+'\n', encoding='utf-8')
print(f'BITBLT_PIXELS_PASS {args.case}: {len(rows)} current-scene pixel comparisons')
