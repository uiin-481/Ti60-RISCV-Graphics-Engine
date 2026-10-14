"""Reproduce the accepted old hardware from an independent, empty build tree."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent / 'baseline_rebuild'
WORK = ROOT / 'build/baseline_rebuild'
ARCHIVE = ROOT / 'results/2026-10-13/game_1000_optimization/hardware_v3'

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    WORK.mkdir(parents=True, exist_ok=False)
    OUT.mkdir(parents=True, exist_ok=False)
    manifest = json.loads((ARCHIVE / 'sha256_manifest.json').read_text())
    copied = {}
    for name, expected in manifest.items():
        if not name.startswith('verified_build/source/'):
            continue
        source = ARCHIVE / name
        assert digest(source) == expected, name
        relative = Path(name).relative_to('verified_build/source')
        target = WORK / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, target)
        assert digest(target) == expected, name
        copied[relative.as_posix()] = expected
    helpers = ['scripts/build_board.py', 'scripts/build_board_reference.py',
               'scripts/prepare_board_constraints.py', 'scripts/board_clock.py',
               'board/ti60f225/board.json',
               'results/2026-10-13/game_1000_optimization/archive_hardware.py']
    for name in helpers:
        target = WORK / name
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(ROOT / name, target)
    (OUT / 'inputs.json').write_text(json.dumps(dict(
        source_archive=str(ARCHIVE), workspace=str(WORK),
        hardware_source_sha256=copied,
        helper_sha256={name: digest(WORK / name) for name in helpers}), indent=2))
    for step in ('interface', 'map', 'constraints', 'pnr', 'pgm', 'archive'):
        if step == 'constraints':
            command = [sys.executable, '-X', 'utf8', str(WORK / 'scripts/prepare_board_constraints.py')]
        elif step == 'archive':
            command = [sys.executable, '-X', 'utf8', str(WORK / helpers[-1]), str(OUT / 'hardware')]
        else:
            command = [sys.executable, '-X', 'utf8', str(WORK / 'scripts/build_board.py'),
                       '--efinity', 'E:/Efinity/2026.1', '--flow', step]
        print('START', step, flush=True)
        result = subprocess.run(command, cwd=WORK)
        if result.returncode:
            (OUT / 'status.json').write_text(json.dumps(dict(status='FAIL', step=step, exit_code=result.returncode)))
            raise SystemExit(result.returncode)
    (OUT / 'status.json').write_text(json.dumps(dict(status='BUILT_NOT_BOARD_TESTED')))

if __name__ == '__main__':
    main()
