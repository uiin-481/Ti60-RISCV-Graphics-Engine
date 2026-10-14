"""Check the saved measurement and archive the evidence without touching the board."""
import csv
import hashlib
import json
from pathlib import Path
import shutil

BASE = Path(__file__).resolve().parent
ROOT = BASE.parents[2]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False)+'\n', encoding='utf-8')


fresh = json.loads((BASE/'fresh_measurement/result.json').read_text())
initial = json.loads((BASE/'verified_measurement/result.json').read_text())
readback = json.loads((BASE/'readback.json').read_text())
assert readback['status'] == 'PASS'
assert fresh['elf_sha256'] == initial['elf_sha256'] == readback['elf_sha256']
assert fresh['present_fps'] == 30 and not fresh['stable_60']
assert fresh['input_log_count_end'] < fresh['input_log_capacity']
assert not fresh['input_log_full_begin'] and not fresh['input_log_full_end']
assert fresh['god_mode'] == 1 and fresh['lives'] == 3 and fresh['hits'] == 0
assert fresh['display_underflows'] == fresh['display_read_errors'] == 0
with (BASE/'fresh_measurement/frames.csv').open() as source:
    rows = [{k: int(v) for k,v in row.items()} for row in csv.DictReader(source)]
assert len(rows) == fresh['measured_frames'] == 1505
assert all(b['serial']-a['serial'] == 1 and b['logical_frame']-a['logical_frame'] == 2
           and b['presented_time']-a['presented_time'] == 2475000 for a,b in zip(rows,rows[1:]))
assert abs(sum(row['objects'] for row in rows)/len(rows)-fresh['objects_mean']) < 1e-9

previous = ROOT/'results/2026-10-13/game_density_limit'
old_manifest = json.loads((previous/'sha256_manifest.json').read_text())
for name, expected in old_manifest.items():
    if name not in ('README.md','physical_result.json'):
        assert digest(previous/name) == expected, name
historical = json.loads((previous/'physical_result.json').read_text())
historical['tested_density_bracket_percent'] = None
historical['boundary_status'] = 'NOT_ESTABLISHED'
historical['maximum_observed_objects_in_original_60fps_windows'] = historical.pop(
    'maximum_observed_objects_in_60fps_windows', 188)
historical['boundary_correction'] = (
    'A passing 199% window and one failing 200% window do not establish a monotonic capacity limit. '
    'See ../game_500_trial: fresh 500% averaged 499.995 objects at 30 FPS; '
    'a different long-running state reached 60 FPS. Original samples remain unchanged.')
historical['followup_result'] = '../game_500_trial/physical_result.json'
save(previous/'physical_result.json', historical)
for name in ('README.md','physical_result.json'):
    old_manifest[name] = digest(previous/name)
save(previous/'sha256_manifest.json', old_manifest)

snapshot = BASE/'verification_source'
snapshot.mkdir(exist_ok=True)
for source in (ROOT/'scripts/measure_game_density.py', ROOT/'tools/decode_frame_log.py',
               ROOT/'build/download/soc_game_live/manifest.json'):
    shutil.copy2(source, snapshot/source.name)
shutil.copy2(BASE/'openocd.log', BASE/'openocd_snapshot.log')
save(BASE/'physical_result.json', dict(
    status='APPROX_500_MEASURED_NOT_STABLE_60', current_density_percent=500,
    current_god_mode=True, primary_measurement=fresh,
    earlier_different_runtime_state=initial,
    readback=readback, loaded_build=json.loads((BASE/'loaded_build.json').read_text()),
    cpu_after_capture='resumed',
    limitations=[
        '500% emission density produces about 500 active bullets, not an exact fixed count.',
        'Input log was not full during the primary measurement; the earlier window was after capacity.',
        'The differing runtime states have not been isolated in a controlled causal experiment.',
        '60 seconds run yielded 1505 saved post-warm-up frames over 50.133 seconds.',
        'The measurements do not establish a universal maximum bullet count.']))
manifest = {path.relative_to(BASE).as_posix():digest(path) for path in sorted(BASE.rglob('*'))
            if path.is_file() and path.name not in ('sha256_manifest.json','openocd.log','openocd.pid')
            and '__pycache__' not in path.parts}
save(BASE/'sha256_manifest.json',manifest)
for directory in (BASE, previous):
    hashes = json.loads((directory/'sha256_manifest.json').read_text())
    for name, expected in hashes.items():
        assert digest(directory/name) == expected, name
    print(f'{directory.name}: {len(hashes)} archived files verified')
print('FRESH_500_EVIDENCE_PASS')
