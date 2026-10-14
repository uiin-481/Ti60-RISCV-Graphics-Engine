"""Archive the exact live-game firmware, sources and existing validation evidence."""
from pathlib import Path
import hashlib
import json
import shutil

base = Path(__file__).resolve().parent
root = base.parents[2]
package = root / 'build/download/soc_game_live'

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def copy(source, target):
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source, target)

manifest = read(package / 'manifest.json')
readback = read(base / 'readback.json')
elf_hash = digest(package / 'soc_game_live.elf')
assert elf_hash == manifest['firmware_source']['elf_sha256'] == readback['elf_sha256']
assert readback['status'] == 'PASS'
for name, expected in manifest['firmware_source']['source_sha256'].items():
    source = Path(name)
    assert digest(source) == expected, name
    relative = source.relative_to(root) if source.is_relative_to(root) else Path('board_reference') / source.relative_to(root.parent)
    copy(source, base / 'source' / relative)
for source in package.iterdir():
    if source.is_file():
        copy(source, base / 'firmware' / source.name)
for folder in ['hud', 'game_replay']:
    summary = root / 'build' / folder / 'summary.json'
    result = read(summary)
    assert result['status'] == 'PASS', folder
    for name, expected in result.get('source_sha256', {}).items():
        assert digest(Path(name)) == expected, name
    copy(summary, base / f'{folder}_checks.json')
copy(root / 'build/hud/hud_preview.png', base / 'hud_preview.png')
copy(root / 'build/hud/checks.log', base / 'hud_checks.log')
for name in ['software/tests/hud_checks.c', 'software/tests/runtime_checks.c',
             'scripts/check_hud.py', 'scripts/check_game.py', 'docs/board_bringup.md']:
    copy(root / name, base / 'source' / name)
copy(base / 'openocd.log', base / 'openocd_snapshot.log')
snapshot = (base / 'openocd_snapshot.log').read_text(encoding='utf-8')
assert 'GAME_HUD_CAPTURED_AND_RESUMED' in snapshot
assert 'Raw JTAG response not complete' in snapshot
bit_hash = digest(root / 'build/board/ti60_board_top.bit')
assert bit_hash == read(root / 'results/2026-10-13/display_underflow_fix/physical_result.json')['bitstream_sha256']
result = {
    'status': 'READBACK_PASS_AND_USER_VISUAL_CONFIRMATION',
    'app': 'soc_game_live', 'elf_sha256': elf_hash, 'bitstream_sha256': bit_hash,
    'host_hud_checks': 'PASS', 'host_game_checks': 'PASS',
    'download_readback': 'PASS',
    'user_confirmations': [
        '游戏和数据都看到了',
        'SW0复位后重新加载；松开按键并短按SW2，用户确认：开始运动了',
    ],
    'captured_before_sw2': {
        'hud_frames': 2, 'game_paused': True, 'input_held': '0x80',
        'display_frame_count': 1862, 'underflows': 0, 'read_errors': 0,
        'source': 'openocd_snapshot.log',
    },
    'after_sw2': {
        'motion': 'USER_CONFIRMED',
        'jtag_capture': 'FAILED_RESPONSE_HEADER_00',
        'fps': None, 'underflows': None, 'read_errors': None,
    },
    'scope': 'Visual game/HUD and SW2 resume; no long-duration stability or full control acceptance',
}
(base / 'physical_result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
hashes = {p.relative_to(base).as_posix(): digest(p) for p in sorted(base.rglob('*'))
          if p.is_file() and p.name not in {'sha256_manifest.json', 'openocd.log', 'openocd.pid'}
          and '__pycache__' not in p.parts}
(base / 'sha256_manifest.json').write_text(json.dumps(hashes, indent=2) + '\n', encoding='utf-8')
for name, expected in hashes.items():
    assert digest(base / name) == expected, name
print(f'GAME_HUD_ARCHIVE_PASS files={len(hashes)} elf={elf_hash}')
