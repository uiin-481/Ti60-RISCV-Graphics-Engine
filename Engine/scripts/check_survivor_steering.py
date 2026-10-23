"""Differential replay of a reference-normalized 1952-enemy crowd snapshot.

Host timing is diagnostic only. This tool never accesses the FPGA board.
"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_INPUT = ROOT / 'results/2026-10-17/system_optimization/live_final/second.bin'
DEFAULT_BASELINE = ROOT / 'results/2026-10-17/steering_optimization/baseline'
DEFAULT_OUTPUT = ROOT / 'results/2026-10-17/steering_optimization/host_validation'


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--baseline', type=Path, default=DEFAULT_BASELINE)
    parser.add_argument('--candidate', type=Path, default=ROOT)
    parser.add_argument('--input', type=Path, default=DEFAULT_INPUT)
    parser.add_argument('--output', type=Path, default=DEFAULT_OUTPUT)
    parser.add_argument('--cc', default=shutil.which('gcc'))
    parser.add_argument('--self-check', action='store_true', help='Compare two baseline builds; no candidate validation')
    args = parser.parse_args()
    if not args.cc:
        parser.error('gcc was not found; provide --cc')
    baseline = args.baseline.resolve()
    candidate = baseline if args.self_check else args.candidate.resolve()
    source_input = args.input.resolve()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    summary_path = output / 'summary.json'
    summary_path.write_text(json.dumps({'status': 'RUNNING', 'hardware_tested': False}) + '\n', encoding='utf-8')
    commands, sources, binaries = [], {}, {}
    harness = ROOT / 'software/tests/survivor_steering.c'
    try:
        for label, source in [('baseline', baseline), ('candidate', candidate)]:
            files = [source / 'software/survivor/survivor.c', source / 'software/survivor/survivor_scene.c']
            include = source / 'software/include'
            binary = output / (label + '.exe')
            command = [args.cc, '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror',
                       '-I', str(include), *map(str, files), str(harness), '-o', str(binary)]
            commands.append(command)
            result = subprocess.run(command, capture_output=True, text=True, timeout=60)
            (output / (label + '_compile.log')).write_text(result.stdout + result.stderr, encoding='utf-8')
            if result.returncode:
                raise RuntimeError(f'{label} compilation failed: {result.stderr[-4000:]}')
            sources[label] = {str(path): sha256(path) for path in [*files, include / 'survivor.h', harness]}
            binaries[label] = binary
        fixture = output / 'fixture.bin'
        command = [str(binaries['baseline']), 'normalize', str(source_input), str(fixture)]
        commands.append(command)
        result = subprocess.run(command, capture_output=True, text=True, timeout=30)
        (output / 'normalize.log').write_text(result.stdout + result.stderr, encoding='utf-8')
        if result.returncode:
            raise RuntimeError(f'Reference normalization failed: {result.stderr[-4000:]}')
        traces, timings = {}, {}
        for label in ('baseline', 'candidate'):
            command = [str(binaries[label]), 'run', str(fixture)]
            commands.append(command)
            result = subprocess.run(command, capture_output=True, text=True, timeout=120)
            (output / (label + '_trace.txt')).write_text(result.stdout, encoding='utf-8')
            (output / (label + '_diagnostics.log')).write_text(result.stderr, encoding='utf-8')
            if result.returncode:
                raise RuntimeError(f'{label} replay failed: {result.stderr[-4000:]}')
            traces[label] = result.stdout.splitlines()
            timings[label] = [json.loads(line.removeprefix('HOST_TIMING '))
                              for line in result.stderr.splitlines() if line.startswith('HOST_TIMING ')]
        if traces['baseline'] != traces['candidate']:
            for index, (before, after) in enumerate(zip(traces['baseline'], traces['candidate'])):
                if before != after:
                    raise RuntimeError(f'First state/draw mismatch at sample {index}:\n  baseline: {before}\n  candidate: {after}')
            raise RuntimeError('Trace lengths differ')
        if len(traces['baseline']) != 312:
            raise RuntimeError(f'Expected 312 samples, got {len(traces["baseline"])}')
        summary = dict(status='PASS', self_check=args.self_check, hardware_tested=False,
                       baseline=str(baseline), candidate=str(candidate), samples=312,
                       input=str(source_input), input_sha256=sha256(source_input),
                       fixture_sha256=sha256(fixture), fixture_bytes=fixture.stat().st_size,
                       normalized_by='baseline only; one complete duration=256 step from an asynchronously captured state',
                       comparison='Every complete game byte and emitted draw byte hashed with FNV-1a 64-bit, each step',
                       cases=['120 steps duration=256', '120 steps duration=1024', '72 directed invalidation steps'],
                       workspace='Overwritten before every step, as when scene binning reuses it',
                       timing_scope='Host CPU diagnostics only, not FPGA timing or a measured board speedup; first call after init vs subsequent calls',
                       host_timing=timings, source_sha256=sources, commands=commands)
        summary_path.write_text(json.dumps(summary, indent=2) + '\n', encoding='utf-8')
        print('SURVIVOR_STEERING_SELF_CHECK_PASS' if args.self_check else 'SURVIVOR_STEERING_PASS', '312 samples')
    except Exception as error:
        summary_path.write_text(json.dumps(dict(status='FAIL', hardware_tested=False,
                               error=str(error), source_sha256=sources, commands=commands), indent=2) + '\n', encoding='utf-8')
        print(str(error), file=sys.stderr)
        raise SystemExit(1) from error


if __name__ == '__main__':
    main()
