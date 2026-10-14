"""Run the unchanged physical stress application, capture its ring, then resume."""
import hashlib
import json
import re
from pathlib import Path
import shutil
import subprocess
import sys
import time

base = Path(__file__).resolve().parent
root = base.parents[3]
logs = base / 'qos_after'
logs.mkdir(exist_ok=True)
rpc = base.parent / 'openocd_rpc.py'
def command(tcl, name):
    result = subprocess.run([sys.executable, str(rpc), tcl], text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=900)
    (logs / name).write_text(result.stdout)
    print(result.stdout, flush=True)
    assert result.returncode == 0
    return result.stdout

started = time.time()
output = command('engine_start_stress', 'start.log')
assert 'STRESS_RESUME_SENT' in output
checkpoint_serial = None
for elapsed in range(30, 121, 30):
    time.sleep(max(0, started + elapsed - time.time()))
    print(f'Physical stress running: {elapsed} seconds', flush=True)
    if elapsed == 30:
        output = command(f'source {(base / "capture_line_fault.tcl").as_posix()}; engine_capture_line_fault',
                         'checkpoint_30s.log')
        counts = [int(value, 16) for value in re.search(r'DISPLAY_COUNTS = ([^\r\n]+)', output).group(1).split()]
        header = [int(value, 16) for value in re.search(r'FRAME_HEADER = ([^\r\n]+)', output).group(1).split()]
        checkpoint_serial = header[3]
        assert counts[1:] == [0, 0] and checkpoint_serial > 0, 'Physical stress failed at first checkpoint; CPU left halted'
        command('engine_raw_debug_write 0x10b80000 0x02000000', 'resume_checkpoint.log')
run_seconds = time.time() - started
output = command('engine_collect_stress', 'capture.log')
assert 'Stress records saved' in output, 'No successful physical capture; inspect capture.log'
subprocess.run([sys.executable, str(base / 'analyze_capture.py')], check=True)
summary = json.loads((base / 'capture_summary.json').read_text())
summary['run_seconds_before_capture'] = run_seconds
summary['serial_at_30_seconds'] = checkpoint_serial
summary['hardware_display_counts'] = [int(value, 16) for value in
    re.search(r'DISPLAY_COUNTS = ([^\r\n]+)', output).group(1).split()]
summary['bitstream_sha256'] = hashlib.sha256((root / 'build/board/ti60_board_top.bit').read_bytes()).hexdigest()
summary['elf_sha256'] = hashlib.sha256((root / 'build/download/soc_game_stress/soc_game_stress.elf').read_bytes()).hexdigest()
summary['status'] = 'PASS' if (summary['hardware_display_counts'][1:] == [0, 0]
                                  and summary['underflow_frames_last'] == 0 and summary['read_errors_last'] == 0
                                  and not summary['missing_serials'] and summary['captured_frames'] >= 100
                                  and summary['latest_serial'] > checkpoint_serial
                                  and summary['instance_count_min'] == summary['instance_count_max'] == 2049) else 'FAIL'
for name in ['frame_records.bin', 'capture_summary.json']:
    shutil.copyfile(base / name, logs / name)
(logs / 'physical_result.json').write_text(json.dumps(summary, indent=2)+'\n')
print(json.dumps(summary, indent=2), flush=True)
assert summary['status'] == 'PASS', 'Physical stress still fails; CPU left halted for diagnosis'
command('engine_raw_debug_write 0x10b80000 0x02000000', 'resume_after_capture.log')
print('Physical acceptance passed; application resumed.', flush=True)
