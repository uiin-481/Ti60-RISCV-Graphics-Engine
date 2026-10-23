"""Check browser encoding, controller mapping and the actual firmware decoder."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    out = ROOT / 'build/gamepad_checks'
    out.mkdir(parents=True, exist_ok=True)
    commands = []

    def run(args):
        result = subprocess.run(list(map(str, args)), capture_output=True, timeout=60)
        text = (result.stdout + result.stderr).decode('utf-8', errors='replace')
        commands.append({'command': list(map(str, args)), 'output': text, 'exit_code': result.returncode})
        if result.returncode:
            raise RuntimeError(text)
        print(text, end='', flush=True)
        return result.stdout

    node, cc = shutil.which('node'), shutil.which('gcc')
    if not node or not cc:
        raise RuntimeError('需要 Node.js 与本机 GCC')
    browser_tests = sorted((ROOT / 'web/controller/tests').glob('*.test.mjs'))
    run([node, '--test', '--test-reporter=tap', *browser_tests])
    fixture = out / 'browser_packets.bin'
    result = subprocess.run([node, str(ROOT / 'web/controller/tests/export-fixtures.mjs')], capture_output=True, check=True)
    fixture.write_bytes(result.stdout)
    exe = out / 'gamepad_serial_checks.exe'
    run([cc, '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-I', ROOT / 'software/include',
         '-I', ROOT/'software/Game-Starport/include',
         ROOT / 'software/drivers/gamepad_serial.c', ROOT / 'software/Game-Starport/src/core/game.c',
         ROOT / 'software/tests/gamepad_serial_checks.c', '-o', exe])
    run([exe, fixture])
    sources = [ROOT / name for name in ('software/drivers/gamepad_serial.c', 'software/include/gamepad_serial.h',
        'software/Game-Starport/src/core/game.c', 'software/Game-Starport/include/sp/game.h',
        'software/tests/gamepad_serial_checks.c', 'web/controller/protocols/game.mjs',
        'web/controller/app.mjs', 'web/controller/game-console.mjs',
        'web/controller/tests/export-fixtures.mjs', 'scripts/check_gamepad.py')]
    sources.extend(browser_tests)
    (out / 'summary.json').write_text(json.dumps({'status': 'PASS', 'hardware_tested': False,
        'commands': commands, 'source_sha256': {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in sources}},
        ensure_ascii=False, indent=2), encoding='utf-8')


if __name__ == '__main__':
    main()
