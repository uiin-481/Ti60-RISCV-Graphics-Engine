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
    'CMakeLists.txt',
    'assets/attack_fx/armored_shield.png',
    'assets/attack_fx/blast_explosion.png',
    'assets/attack_fx/bolt.png',
    'assets/attack_fx/bolt_blast.png',
    'assets/attack_fx/bolt_impact.png',
    'assets/attack_fx/bolt_pierce.png',
    'assets/attack_fx/divine_feather.png',
    'assets/attack_fx/drone.png',
    'assets/attack_fx/drone_impact.png',
    'assets/attack_fx/explosion.png',
    'assets/attack_fx/plasma_field.png',
    'assets/attack_fx/sprinter_warning.png',
    'assets/attack_fx/wave_112.png',
    'assets/attack_fx/wave_48.png',
    'assets/attack_fx/wave_64.png',
    'assets/attack_fx/wave_80.png',
    'assets/attack_fx/wave_96.png',
    'assets/backgrounds/starport_bg.png',
    'assets/boss/boss_bullets.png',
    'assets/boss/boss_laser_fx.png',
    'assets/boss/huishi_r4/approved/huishi_arcs_192_60f.png',
    'assets/boss/huishi_r4/approved/huishi_body_128_60f.png',
    'assets/boss/huishi_r4/approved/huishi_glow_64_60f.png',
    'assets/boss/huishi_r4/approved/huishi_mist_192_60f.png',
    'assets/boss/huishi_r4/runtime/arcs_packed.png',
    'assets/boss/huishi_r4/runtime/body_packed.png',
    'assets/boss/huishi_r4/runtime/glow_packed.png',
    'assets/boss/huishi_r4/runtime/manifest.json',
    'assets/boss/huishi_r4/runtime/mist_packed.png',
    'assets/enemies/armored_mech_idle.png',
    'assets/enemies/armored_mech_laser.png',
    'assets/enemies/armored_mech_warning.png',
    'assets/enemies/armored_walk.png',
    'assets/enemies/chaser_walk.png',
    'assets/enemies/sprinter_walk.png',
    'assets/enemies/stealth_cloak_in.png',
    'assets/enemies/stealth_cloak_out.png',
    'assets/enemies/stealth_states.png',
    'assets/enemies/stealth_walk.png',
    'assets/map/facility_prefabs_6x80.png',
    'assets/map/facility_prefabs_6x160.png',
    'assets/map/totems_6x160.png',
    'assets/map/contact_shadows_224x128.png',
    'assets/map/floor_tile_512.png',
    'assets/player/player_dash_fx_64.png',
    'assets/player/player_death_32.png',
    'assets/player/player_hurt_32.png',
    'assets/player/player_idle_32.png',
    'assets/player/player_run_32.png',
    'assets/player/player_shoot_32.png',
    'assets/player/player_walk_32.png',
    'assets/source/boss_bullets_concept.png',
    'assets/source/fonts/LICENSE-OFL.txt',
    'assets/source/fonts/LICENSES/ark-pixel/OFL.txt',
    'assets/source/fonts/LICENSES/cubic-11/OFL.txt',
    'assets/source/fonts/LICENSES/galmuri/LICENSE.txt',
    'assets/source/fonts/fusion-pixel-12px-proportional-zh_hans.ttf',
    'assets/source/title_widescreen_concept.png',
    'assets/source/upgrade_frames_generated.png',
    'assets/source/v27_attack_baselines/blast_explosion.png',
    'assets/source/v55_projectiles/bolt.png',
    'assets/source/v55_projectiles/bolt_blast.png',
    'assets/source/v55_projectiles/bolt_pierce.png',
    'assets/source/v55_projectiles/divine_feather.png',
    'assets/title/starport_title_bg.png',
    'assets/ui/gushu_hud_960.png',
    'assets/ui/gushu_labels.png',
    'assets/ui/gushu_talismans.png',
    'assets/ui/gushu_upgrade_atlas.png',
    'assets/ui/hud_v35_bronze_frame.png',
    'assets/ui/hud_v43_talismans.png',
    'assets/ui/ui_components.png',
    'assets/ui/upgrade_icons.png',
    'assets/ui/upgrade_relic_atlas.png',
    'include/sp/gushu_labels.h',
    'include/sp/map_layout.h',
    'include/sp/huishi_r4_layout.h',
    'include/sp/huishi_r4_timing.h',
    'platform/pc/armored_mech.h',
    'platform/pc/attack_fx.h',
    'platform/pc/background_art.h',
    'platform/pc/boss_laser_fx.h',
    'platform/pc/enemy_sprites.h',
    'platform/pc/gushu_bolt.h',
    'platform/pc/gushu_bolt_blast.h',
    'platform/pc/gushu_bolt_pierce.h',
    'platform/pc/gushu_bullets.h',
    'platform/pc/gushu_divine_feather.h',
    'platform/pc/gushu_hud.h',
    'platform/pc/gushu_labels.h',
    'platform/pc/gushu_talismans.h',
    'platform/pc/gushu_title.h',
    'platform/pc/gushu_upgrades.h',
    'platform/pc/huishi_r4_arcs.h',
    'platform/pc/huishi_r4_body.h',
    'platform/pc/huishi_r4_glow.h',
    'platform/pc/huishi_r4_mist.h',
    'platform/pc/infinite_map_art.h',
    'platform/pc/player_anim.h',
    'platform/pc/player_dash_fx.h',
    'platform/pc/stealth_sprites.h',
    'platform/pc/ui_art.h',
    'platform/pc/win32_main.c',
    'publish_starport.cmd',
    'publish_starport.ps1',
    'run_full_regression.cmd',
    'src/core/game.c',
    'src/view/game_view.c',
    'tools/build_armored_mech_header.py',
    'tools/build_asset_pack.py',
    'tools/build_attack_fx_header.py',
    'tools/build_enemy_sprites_header.py',
    'tools/build_gushu_runtime_assets.py',
    'tools/build_huishi_r4_runtime.py',
    'tools/build_infinite_map_header.py',
    'tools/build_player_animations_header.py',
    'tools/build_stealth_header.py',
    'tools/build_title_assets_header.py',
    'tools/build_ui_header.py',
    'tools/rgb565_assets.sha256',
    'tools/rgb565_sprites.py',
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
