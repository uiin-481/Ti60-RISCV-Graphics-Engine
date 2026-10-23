"""Check actual CPU pixels and optionally compare an earlier renderer on one host.

Host timing is not an RV32/DDR or physical-board performance measurement.
"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT/'build/software_render_checks')
    parser.add_argument('--baseline', type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    cc = shutil.which('gcc')
    if not cc:
        raise RuntimeError('Host GCC required')
    flags = ['-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-I', str(ROOT/'software/include')]
    sources = [ROOT/'software/drivers/software_render.c', ROOT/'software/tests/software_render_checks.c']
    commands = []

    def run(command):
        result = subprocess.run(list(map(str, command)), capture_output=True, text=True, timeout=120)
        commands.append(dict(command=list(map(str, command)), exit_code=result.returncode,
                             output=result.stdout+result.stderr))
        if result.returncode:
            raise RuntimeError(result.stdout+result.stderr)
        return result.stdout

    objects = []
    if args.baseline:
        baseline = args.baseline.resolve()
        obj = args.output/'baseline.o'
        run([cc, *flags, '-Dsoftware_rectangle=baseline_rectangle', '-Dsoftware_render=baseline_render',
             '-c', baseline, '-o', obj])
        flags.append('-DRENDER_BASELINE=1')
        objects.append(obj)
    exe = args.output/'software_render_checks.exe'
    run([cc, *flags, *sources, *objects, '-o', exe])
    result = run([exe])
    assert 'SOFTWARE_RENDER_PASS' in result
    inputs = [*sources, *sorted((ROOT/'software/include').glob('*.h')), Path(__file__).resolve()]
    if args.baseline:
        inputs.append(baseline)
    summary = dict(status='PASS', hardware_tested=False, timing_scope='Windows host only', commands=commands,
                   source_sha256={str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs})
    (args.output/'summary.json').write_text(json.dumps(summary, indent=2)+'\n', encoding='utf-8')
    print(result, end='')


if __name__ == '__main__':
    main()
