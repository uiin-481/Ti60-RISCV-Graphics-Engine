"""Check the current five-scene demo using browser packets and completed pixels.

Requires the current soc_controller already running in Demo mode. This script
does not load firmware or write Flash. --offline only validates reference
generation; it does not contact UART/JTAG or claim board validation.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import socket
import subprocess
import time

from board_clock import core_clock_hz
from demo_reference import DemoReference, pixel, probes

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--port', default='COM14')
parser.add_argument('--output', type=Path, required=True)
parser.add_argument('--offline', action='store_true')
args = parser.parse_args()
args.output.mkdir(parents=True, exist_ok=True)
(args.output/'summary.json').write_text('{"status":"RUNNING","hardware_tested":false}\n', encoding='utf-8')
reference = DemoReference(args.output/'reference')
module = ROOT/'web/controller/protocols/demo.mjs'
js = '''import {encode,sceneDefaults} from MODULE;
const cases=[
 ['compositor',0,{}],['compositor_max',0,{count:4096,width:1,height:1,size:3}],
 ['landscape',1,{}],['landscape_crop',1,{width:1,height:1,alpha:0,key_enable:0}],
 ['wave',2,{}],['wave_max_area',2,{count:1,width:768,height:640,alpha:255}],
 ['galaxy',3,{count:4096}],['galaxy_transparent',3,{count:4096,alpha:0}],
 ['stress',4,{count:32768,size:3}],['stress_empty',4,{count:0,alpha:0}]];
process.stdout.write(JSON.stringify(cases.map(([name,test,changes])=>{
 const config={...sceneDefaults(test),...changes,paused:1};
 const packet=Array.from(encode(config)),word=o=>packet[o]|packet[o+1]<<8|packet[o+2]<<16;
 return {name,config,packet,flags:packet[4],details:word(5),style:word(8)};
})));'''.replace('MODULE', json.dumps(module.as_uri()))
cases = json.loads(subprocess.run([shutil.which('node'), '--input-type=module', '-e', js],
                                 capture_output=True, check=True).stdout)
inputs = {**reference.hashes, str(module): hashlib.sha256(module.read_bytes()).hexdigest(),
          str(Path(__file__).resolve()): hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
records = []
for case in cases:
    image = reference.render(case['name'], case['config']['count'], case['flags'], case['details'], case['style'], 0)
    case['image'] = image
    if args.offline:
        records.append(dict(case=case['name'], config=case['config'], status='PASS',
                            image_sha256=hashlib.sha256(image).hexdigest()))


def rpc(command):
    checked = 'if {[catch {'+command+'} detail]} {echo "HOST_COMMAND_ERROR: $detail"}'
    with socket.create_connection(('127.0.0.1', 16666), timeout=5) as client:
        client.settimeout(60)
        client.sendall(('capture {'+checked+'}\x1a').encode())
        data = bytearray()
        while b'\x1a' not in data:
            part = client.recv(65536)
            if not part:
                raise RuntimeError('Debugger disconnected')
            data.extend(part)
    result = data.split(b'\x1a', 1)[0].decode(errors='replace')
    if 'HOST_COMMAND_ERROR' in result:
        raise RuntimeError(result)
    return result


def io(label, points=()):
    output = rpc('demo_board_io {'+' '.join(str(v) for point in points for v in point)+'}')
    (args.output/(label+'.log')).write_text(output, encoding='utf-8')
    assert 'DEMO_BOARD_IO_PASS' in output, output
    result = {key: [int(v, 0) for v in re.search(key+r' = ([^\r\n]+)', output)[1].split()]
              for key in ('STATUS', 'BENCH', 'DISPLAY', 'LINK')}
    status = result['STATUS']
    assert status[0] == 0x424c5431 and status[11] == status[15] == 0, result
    assert result['DISPLAY'][1:3] == [0, 0], result
    assert result['LINK'][0] == 0x53425705, result
    result['pixels'] = [(int(x), int(y), (int(word, 0) >> (16*(int(x) & 1))) & 65535)
                       for x, y, word in re.findall(r'PIXEL (\d+) (\d+) (0x[0-9a-fA-F]+)', output)]
    assert len(result['pixels']) == len(points), output
    return result


def apply(uart, case):
    uart.reset_input_buffer(); uart.write(bytes(case['packet'])); uart.flush()
    deadline = time.monotonic()+60
    lines = []
    while time.monotonic() < deadline:
        line = uart.readline().decode(errors='replace').strip()
        if line:
            lines.append(line)
        if re.fullmatch(r'BLT(?: \d+){12}', line):
            values = list(map(int, line.split()[1:]))
            if values[:2]+values[-2:] == [case['config']['count'], case['flags'], case['details'], case['style']]:
                assert values[8] == 0, values
                (args.output/(case['name']+'_uart.log')).write_text('\n'.join(lines)+'\n', encoding='utf-8')
                return values
        if line.startswith(('BITBLT_ERROR', 'CONTROLLER_ERROR')):
            raise AssertionError(line)
    raise AssertionError((case['name'], 'No matching UART acknowledgement', lines))


if not args.offline:
    import serial
    raw = (ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
    rpc('source {'+raw+'};'+r'''
proc demo_board_io {points} {
    poll off
    set saved {}
    set halted 0
    set flags [engine_raw_debug_transfer 0x100000000042e0000000]
    set was_halted [expr {([expr "0x$flags"] & 2) != 0}]
    set rc [catch {
        if {$was_halted} {error "CPU was already halted"}
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set halted 1
        halt
        wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        set status [read_memory 0xa00000 32 20]
        echo "STATUS = $status"
        echo "BENCH = [read_memory 0xf900af80 32 22]"
        echo "DISPLAY = [read_memory 0xf8101058 32 5]"
        echo "LINK = [read_memory 0xf8101100 32 14]"
        foreach {x y} $points {
            set address [expr {([lindex $status 13]+2*(960*$y+$x)) & ~3}]
            echo "PIXEL $x $y [read_memory $address 32 1]"
        }
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        if {$halted && !$was_halted} {engine_raw_debug_write 0x10b80000 0x02000000}
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo DEMO_BOARD_IO_PASS
}
''')
    with serial.Serial(args.port, 115200, timeout=.15, write_timeout=2) as uart:
        for case in cases:
            telemetry = apply(uart, case)
            # Matching telemetry can precede the first committed paused frame.
            # Poll only this correctness run; no speed measurement includes JTAG.
            deadline = time.monotonic()+60
            while True:
                time.sleep(.25)
                result = io(case['name']+'_state')
                s, link = result['STATUS'], result['LINK']
                if (s[1] == s[2] and s[1] > 0 and s[14] == 0 and s[18:20] == [0, 0] and
                    s[3:5] == [case['config']['count'], case['flags']] and
                    link[1:3] == [0, case['config']['count'] | case['flags'] << 16] and
                    link[12:14] == [case['details'], case['style']]):
                    break
                assert time.monotonic() < deadline, (case['name'], 'Paused frame did not drain', result)
            result = io(case['name'], probes())
            rows = [dict(x=x, y=y, actual=got, expected=pixel(case['image'], x, y))
                    for x, y, got in result.pop('pixels')]
            assert all(row['actual'] == row['expected'] for row in rows), (case['name'], [r for r in rows if r['actual'] != r['expected']])
            result.update(case=case['name'], config=case['config'], telemetry=telemetry, pixels=rows, status='PASS')
            records.append(result)
            (args.output/(case['name']+'.json')).write_text(json.dumps(result, indent=2)+'\n', encoding='utf-8')
            print(case['name'], 'PASS', len(rows), 'pixels', flush=True)

for name, digest in inputs.items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest() == digest, name
summary = dict(status='PASS', hardware_tested=not args.offline, role='accelerator', records=records,
               expected_core_clock_hz=core_clock_hz(), source_sha256=inputs, flash_written=False,
               physical_two_board_hdmi_tested=False, physical_gamepad_tested=False,
               scope='Current five-scene reference generation only' if args.offline else
                     'Browser encoder, UART acknowledgement, completed DDR pixels; no timing measurement')
(args.output/'summary.json').write_text(json.dumps(summary, indent=2)+'\n', encoding='utf-8')
print('DEMO_REFERENCE_PASS' if args.offline else 'DEMO_BOARD_PASS', len(records), 'configurations')
