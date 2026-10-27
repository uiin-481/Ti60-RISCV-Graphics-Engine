#!/usr/bin/env python3
"""Regression checks for packaged RGB565 asset authenticity (no PS dependency)."""
import hashlib
from pathlib import Path
import re
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / 'tools' / 'rgb565_assets.sha256'
EXPECTED = {
    'assets/player_walk.png', 'platform/pc/player_anim.h',
    'assets/boss/aegis_omega_idle_4f.png', 'assets/boss/aegis_omega_actions_96.png', 'platform/pc/boss_aegis.h',
    'assets/boss/boss_bullets.png', 'platform/pc/boss_bullets.h',
    'assets/boss/boss_laser_fx.png', 'platform/pc/boss_laser_fx.h',
    'assets/player/player_dash_fx_64.png', 'platform/pc/player_dash_fx.h',
    'assets/boss/aegis_omega_cinematics_96.png', 'platform/pc/boss_cinematics.h',
    *(f'assets/player/player_{action}_32.png' for action in
      ('idle','walk','run','shoot','hurt','death')),
    'assets/ui/ui_components.png', 'assets/ui/upgrade_icons.png', 'platform/pc/ui_art.h',
    'assets/title/starport_title_bg.png', 'assets/title/title_ambient_fx.png', 'platform/pc/title_art.h',
    'assets/backgrounds/starport_bg.png', 'platform/pc/background_art.h',
    'platform/pc/attack_fx.h', 'platform/pc/enemy_sprites.h', 'platform/pc/armored_mech.h',
    'platform/pc/stealth_sprites.h', 'assets/enemies/stealth_walk.png', 'assets/enemies/stealth_states.png',
    'assets/enemies/stealth_cloak_in.png', 'assets/enemies/stealth_cloak_out.png',
    *(f'assets/attack_fx/{name}.png' for name in (
        'bolt', 'bolt_pierce', 'bolt_blast', 'drone', 'bolt_impact', 'drone_impact', 'explosion',
        'wave_48', 'wave_64', 'wave_80', 'wave_96', 'wave_112', 'sprinter_warning', 'armored_shield', 'blast_explosion', 'plasma_field')),
    *(f'assets/enemies/{name}_walk.png' for name in ('chaser', 'sprinter', 'armored')),
    'assets/enemies/armored_mech_idle.png', 'assets/enemies/armored_mech_warning.png', 'assets/enemies/armored_mech_laser.png',
    'assets/map/floor_tile_512.png', 'assets/map/facility_prefabs_6x80.png', 'platform/pc/infinite_map_art.h',
}


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    entries = {}
    for line in MANIFEST.read_text(encoding='ascii').splitlines():
        if line.startswith('#') or not line.strip():
            continue
        assert re.fullmatch(r'[0-9a-fA-F]{64}  [a-zA-Z0-9_./-]+', line), f'bad manifest line: {line!r}'
        digest, rel = line.split('  ', 1)
        assert rel not in entries, f'duplicate entry: {rel}'
        entries[rel] = digest.lower()
    assert set(entries) == EXPECTED, f'missing/extra assets: {EXPECTED.symmetric_difference(entries)}'
    for rel, expected_digest in entries.items():
        assert sha(ROOT / rel) == expected_digest, f'stale header or updated PNG: {rel}'

    # Boss FX sheets must match the fixed source rectangles used by the C renderer.
    bullets = Image.open(ROOT / 'assets/boss/boss_bullets.png').convert('RGBA')
    lasers = Image.open(ROOT / 'assets/boss/boss_laser_fx.png').convert('RGBA')
    assert bullets.size == (288, 72), bullets.size
    assert lasers.size == (256, 288), lasers.size
    dash = Image.open(ROOT / 'assets/player/player_dash_fx_64.png').convert('RGBA')
    assert dash.size == (384, 256), dash.size
    assert set(dash.getchannel('A').getdata()).issubset({0, 255})
    assert set(bullets.getchannel('A').getdata()).issubset({0, 255})
    assert set(lasers.getchannel('A').getdata()).issubset({0, 255})
    bullet_header = (ROOT / 'platform/pc/boss_bullets.h').read_text(encoding='ascii')
    assert '#define SP_BOSS_BULLET_FRAME_SIZE 24u' in bullet_header
    assert '#define SP_BOSS_BULLET_VARIANTS 6u' in bullet_header
    assert '#define SP_BOSS_BULLET_LARGE_SIZE 48u' in bullet_header
    assert '#define SP_BOSS_BULLET_FRAMES 2u' in bullet_header

    # A touched but unchanged asset must remain valid (mtime-independent).
    sample = ROOT / 'assets/player_walk.png'
    assert sha(sample) == entries['assets/player_walk.png']
    assert hashlib.sha256(sample.read_bytes() + b'changed').hexdigest() != entries['assets/player_walk.png']

    # The user-visible new background must match the actual embedded RGB565,
    # not merely a PNG file sitting unused in the project.
    bg = Image.open(ROOT / 'assets/backgrounds/starport_bg.png').convert('RGB')
    assert bg.size == (1024, 768)
    header = (ROOT / 'platform/pc/background_art.h').read_text(encoding='ascii')
    values = bytes(int(h, 16) for h in re.findall(r'0x([0-9A-Fa-f]{2})', header))
    assert len(values) == 1024 * 768 * 2, len(values)
    pixels = bytearray()
    for red, green, blue in bg.getdata():
        rgb = ((red >> 3) << 11) | ((green >> 2) << 5) | (blue >> 3)
        pixels.extend((rgb & 255, rgb >> 8))
    assert values == pixels, 'background_art.h does not match starport_bg.png RGB565'
    print('OK: SHA256 asset/header entries verified; PNG changes detected independent of timestamp; 1024x768 RGB565 background verified')


if __name__ == '__main__':
    main()
