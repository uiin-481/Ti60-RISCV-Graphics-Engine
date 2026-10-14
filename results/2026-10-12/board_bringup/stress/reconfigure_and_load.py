"""Reconfigure volatile FPGA state, start local OpenOCD, and load/verify stress ELF."""
import hashlib
import os
import socket
import subprocess
import sys
import time
from pathlib import Path

base = Path(__file__).resolve().parent
root = base.parents[3]
sys.path.insert(0, str(root / 'scripts'))
from build_board_reference import tool_environment

home = Path('E:/Efinity/2026.1')
bit = root / 'build/board/ti60_board_top.bit'
logs = base / 'qos_after'
logs.mkdir(exist_ok=True)
with socket.create_connection(('127.0.0.1', 6666), timeout=5) as connection:
    connection.sendall(b'shutdown\x1a')
time.sleep(1)
env = tool_environment(home)
env['PYTHONPATH'] = str(home / 'debugger/bin') + ';' + str(home / 'pgm/bin')
command = [str(home / 'python311/bin/python.exe'), str(home / 'pgm/bin/efx_pgm/ftdi_program.py'),
           str(bit), '-m', 'jtag', '-u', 'ftdi://0x0403:0x6011:2:6/2',
           '-b', 'Generic Board Profile Using FT4232H', '--jtag_clock_freq', '6000000']
with (logs / 'program_current_stress.log').open('w') as log:
    result = subprocess.run(command, env=env, stdout=log, stderr=subprocess.STDOUT, timeout=180)
assert result.returncode == 0, 'Programming failed; inspect program_current_stress.log'
stdout = (logs / 'openocd_current_stress.log').open('w')
stderr = (logs / 'openocd_current_stress.err.log').open('w')
process = subprocess.Popen([str(home / 'debugger/openocd/bin/openocd.exe'),
                            '-c', 'telnet_port disabled', '-f',
                            str(root / 'build/download/soc_game_stress/openocd.cfg')],
                           cwd=root / 'build/download/soc_game_stress',
                           stdout=stdout, stderr=stderr, creationflags=subprocess.CREATE_NO_WINDOW)
(logs / 'openocd_current_stress.pid').write_text(str(process.pid))
time.sleep(2)
rpc = base.parent / 'openocd_rpc.py'
for command in [f'source {(base / "load_via_tcl.tcl").as_posix()}', 'engine_load_stress']:
    subprocess.run([sys.executable, str(rpc), command], check=True)
subprocess.run([sys.executable, str(base / 'verify_readback.py')], check=True)
for file in [base.parent / 'raw_debug_probe.tcl', base / 'start_stress_raw.tcl',
             base.parent / 'capture_raw_state.tcl', base / 'collect_via_tcl.tcl']:
    subprocess.run([sys.executable, str(rpc), f'source {file.as_posix()}'], check=True)
print('FPGA reconfigured; current-clock stress firmware loaded and verified; CPU halted.', flush=True)
