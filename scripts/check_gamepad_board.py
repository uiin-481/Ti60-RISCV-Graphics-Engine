"""Load the matched game and check real UART input using JTAG state readback.

Requires pyserial, the connected Ti60 board and its current FTDI URL. Reconfigures
the FPGA in SRAM using the existing checked bitstream; never writes Flash.
This is UART/firmware acceptance, not physical Xbox or HDMI visual acceptance.
"""
import argparse
import ast
import hashlib
import json
from pathlib import Path
import re
import socket
import subprocess
import sys
import time

import serial
from measure_game_density import symbols

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--serial', required=True)
    parser.add_argument('--ftdi-url', required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--hardware-archive', type=Path, default=ROOT / 'results/2026-10-15/triple_buffer/hardware')
    args = parser.parse_args()
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=False)
    elf = ROOT / 'build/download/soc_game_live/soc_game_live.elf'
    table = symbols(elf)
    game, size = table['game']
    hud, _ = table['hud']
    assert size == 4096*34+72  # 24-byte bullet, two u32 arrays and one u16 array.
    tree = ast.parse((ROOT / 'scripts/measure_game_density.py').read_text())
    capture = next(node.value.value for node in ast.walk(tree) if isinstance(node, ast.Assign)
                   and isinstance(node.value, ast.Constant) and isinstance(node.value.value, str)
                   and 'proc density_snapshot' in node.value.value)
    for name, value in {'GAME': hex(game+size-72), 'SETTINGS': hex(game+size-4), 'HUD': hex(hud),
                        'PART0': (out/'unused0.bin').as_posix(), 'PART1': (out/'unused1.bin').as_posix()}.items():
        capture = capture.replace('@'+name+'@', value)
    tcl = out / 'capture.tcl'
    tcl.write_text(capture, encoding='utf-8')
    raw = ROOT / 'results/2026-10-12/board_bringup/raw_debug_probe.tcl'
    command = f'source {{{raw.as_posix()}}}; source {{{tcl.as_posix()}}}; density_snapshot 0 0'
    records = []

    def snapshot(label):
        with socket.create_connection(('127.0.0.1', 16666), timeout=10) as client:
            client.settimeout(40)
            client.sendall(('capture {'+command+'}\x1a').encode())
            data = bytearray()
            while b'\x1a' not in data:
                chunk = client.recv(65536)
                if not chunk:
                    raise RuntimeError('OpenOCD disconnected')
                data.extend(chunk)
        text = data.split(b'\x1a', 1)[0].decode()
        (out / f'{label}.log').write_text(text, encoding='utf-8')
        if 'DENSITY_CAPTURE_PASS' not in text:
            raise RuntimeError(text)
        fields = {key: [int(v, 0) for v in re.search(key+r' = ([^\r\n]+)', text)[1].split()]
                  for key in ('GAME_STATE', 'FRAME_HEADER', 'DISPLAY_COUNTS', 'ENGINE_ERRORS')}
        state = fields['GAME_STATE']
        row = dict(label=label, x=state[11], y=state[12], input_tick=state[2], logic_tick=state[3],
                   paused=(state[16] >> 16)&255, skills=(state[16] >> 8)&255,
                   held=state[4], fields=fields)
        assert fields['DISPLAY_COUNTS'][1:] == [0, 0] and fields['ENGINE_ERRORS'] == [0, 0], row
        records.append(row)
        print(f"UART_BOARD {label}: x={row['x']/256} paused={row['paused']} skills={row['skills']} logic={row['logic_tick']}", flush=True)
        return row

    # Use the actual browser encoder for the packets sent to the physical board.
    javascript = "import {encodePacket} from './web/controller/protocols/game.mjs'; console.log(JSON.stringify([0,2,16|32,128,64,256].map(v=>[v,[...encodePacket(v&63,v&448)]])));"
    result = subprocess.run(['node', '--input-type=module', '-e', javascript], cwd=ROOT,
                            capture_output=True, check=True)
    packets = dict(json.loads(result.stdout))
    wire = []
    with serial.Serial(args.serial, 115200, timeout=0.05, write_timeout=2) as uart:
        subprocess.run([sys.executable, '-X', 'utf8', str(ROOT/'scripts/load_game_board.py'),
                        '--output', str(out/'board_load'), '--ftdi-url', args.ftdi_url,
                        '--hardware-archive', str(args.hardware_archive)], check=True, cwd=ROOT)
        deadline = time.monotonic()+8
        startup = bytearray()
        while time.monotonic()<deadline:
            startup.extend(uart.read(4096))
            if b'GAME_SETTINGS' in startup:
                break
        (out/'uart_startup.log').write_bytes(startup)
        assert b'GAME_RUNTIME' in startup and b'GAME_SETTINGS' in startup, startup

        def send(value):
            uart.write(bytes(packets[value])); uart.flush()
            wire.append(dict(value=value, packet=packets[value]))

        try:
            send(0);time.sleep(.2)
            baseline = snapshot('baseline')
            send(2);time.sleep(.12);send(0);time.sleep(.1)
            moved = snapshot('right_and_release')
            assert moved['x'] > baseline['x'] and moved['held'] == 0
            send(48);time.sleep(.12)
            combo = snapshot('slow_and_shoot')
            assert combo['held'] == 48
            send(0);send(128);time.sleep(.15)
            paused = snapshot('pause_once')
            assert paused['paused'] == 1
            time.sleep(.15)
            still = snapshot('pause_stays')
            assert still['paused'] == 1 and still['logic_tick'] == paused['logic_tick']
            send(128);time.sleep(.15)
            resumed = snapshot('resume')
            assert resumed['paused'] == 0 and resumed['logic_tick'] > paused['logic_tick']
            send(64);send(0);time.sleep(.15)
            skill = snapshot('short_skill')
            assert skill['skills'] == resumed['skills']-1
            send(256);send(0);time.sleep(.2)
            restarted = snapshot('restart')
            assert restarted['skills'] == 3 and restarted['x'] == 480*256 and restarted['paused'] == 0
        finally:
            send(0)
    summary = dict(status='PASS', serial_port=args.serial, elf_sha256=hashlib.sha256(elf.read_bytes()).hexdigest(),
                   hardware_rebuilt=False, flash_written=False, xbox_physically_tested=False,
                   browser_to_board_tested=False, hdmi_visually_tested=False, fps_measured=False,
                   packets=wire, snapshots=records,
                   scope='Real browser encoder -> physical UART -> running game state, verified through state-preserving JTAG snapshots. Not physical Xbox/browser-to-board/HDMI/FPS acceptance.')
    (out/'summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding='utf-8')
    print('GAMEPAD_UART_BOARD_PASS', flush=True)


if __name__ == '__main__':
    main()
