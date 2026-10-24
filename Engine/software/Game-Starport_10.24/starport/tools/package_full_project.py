#!/usr/bin/env python3
"""Build a verified COMPLETE source ZIP. Never filter out 'build_*.py' files.

Examples:
    python tools/package_full_project.py --output ../Starport_Source.zip

Only directory components (build directories, caches, dist) are excluded.
"""
from __future__ import annotations

import argparse
import hashlib
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
EXCLUDE_DIR = {'.git', '__pycache__', '.pytest_cache', '.mypy_cache', 'dist', '.vs', 'output'}
REQUIRED = (
    'CMakeLists.txt', 'publish_starport.cmd', 'publish_starport.ps1',
    'run_full_regression.cmd', 'src/core/game.c', 'src/view/game_view.c',
    'platform/pc/win32_main.c', 'platform/pc/ui_art.h',
    'assets/ui/ui_components.png', 'assets/ui/upgrade_icons.png',
    'tools/rgb565_assets.sha256', 'tools/png_to_rgb565_header.py',
    'tools/build_player_animations_header.py',
    'tools/build_boss_header.py', 'tools/build_boss_bullets_header.py',
    'tools/build_boss_laser_fx_header.py', 'tools/build_player_dash_header.py',
    'tools/build_boss_cinematics_header.py', 'tools/build_boss_cinematics_art.py',
    'assets/boss/aegis_omega_idle_4f.png', 'assets/boss/aegis_omega_actions_96.png',
    'assets/boss/boss_bullets.png', 'assets/boss/boss_laser_fx.png', 'tools/build_boss_action_atlas.py',
    'platform/pc/boss_aegis.h', 'platform/pc/boss_bullets.h', 'platform/pc/boss_laser_fx.h',
    'platform/pc/player_dash_fx.h', 'assets/player/player_dash_fx_64.png',
    'assets/boss/aegis_omega_cinematics_96.png', 'platform/pc/boss_cinematics.h',
    'assets/player/player_idle_32.png', 'assets/player/player_walk_32.png',
    'assets/player/player_run_32.png', 'assets/player/player_shoot_32.png',
    'assets/player/player_hurt_32.png', 'assets/player/player_death_32.png',
    'tools/build_infinite_map_header.py', 'tools/generate_infinite_map_art.py',
    'assets/map/floor_tile_512.png', 'assets/map/facility_prefabs_6x160.png',
    'assets/map/source_art/base_floor_512.png',
    'assets/map/source_art/01_hangar_platform.png', 'assets/map/source_art/02_energy_station.png',
    'assets/map/source_art/03_supply_station.png', 'assets/map/source_art/04_defense_turret.png',
    'assets/map/source_art/05_corridor_connector.png', 'assets/map/source_art/06_machine_obstacle.png',
    'tests/test_v8g_map_art.py', 'docs/V8G_RELEASE_NOTES.md',
    'platform/pc/infinite_map_art.h',
    'tools/build_background_header.py', 'tools/build_attack_fx_header.py',
    'tools/build_enemy_sprites_header.py', 'tools/build_stealth_header.py',
    'tools/build_armored_mech_header.py', 'tools/build_title_assets_header.py',
    'tools/build_ui_header.py', 'tools/rgb565_sprites.py',
)

def keep(rel: Path) -> bool:
    if any(part in EXCLUDE_DIR or part == 'build' or part.startswith('build-') or
           part.startswith('build_') or part == 'CMakeFiles' for part in rel.parts[:-1]):
        return False
    if rel.suffix.lower() in {'.pyc', '.obj', '.o', '.exe', '.pdb', '.ilk', '.lib', '.a'}:
        return False
    return True

def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    target = args.output.resolve()
    sources = {
        p.relative_to(ROOT).as_posix(): p
        for p in ROOT.rglob('*')
        if p.is_file() and keep(p.relative_to(ROOT)) and p.resolve() != target
    }
    missing = set(REQUIRED) - set(sources)
    if missing:
        raise SystemExit('Incomplete source directory: ' + ', '.join(sorted(missing)))
    target.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(target, 'w', compression=ZIP_DEFLATED, compresslevel=9) as z:
        for name, path in sorted(sources.items()):
            z.write(path, arcname='starport/' + name)
    with ZipFile(target) as z:
        failure = z.testzip()
        if failure is not None:
            raise SystemExit('ZIP CRC error: ' + failure)
        found = [name for name in z.namelist()]
        expected = {'starport/' + name for name in sources}
        if set(found) != expected or len(found) != len(expected):
            raise SystemExit('ZIP inventory does not match source directory')
        for name, path in sources.items():
            expected_hash = hashlib.sha256(path.read_bytes()).digest()
            actual_hash = hashlib.sha256(z.read('starport/' + name)).digest()
            if actual_hash != expected_hash:
                raise SystemExit('ZIP content mismatch: ' + name)
    print(f'OK: complete source archive: {target}; files={len(sources)}; bytes={target.stat().st_size}')

if __name__ == '__main__':
    main()
