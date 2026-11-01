#!/usr/bin/env python3
"""Regression checks for packaged RGB565 asset authenticity (no PS dependency)."""
import hashlib
from pathlib import Path
import re
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / 'tools' / 'rgb565_assets.sha256'
EXPECTED = {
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
    'assets/boss/jade_v56/boss_ui.png',
    'assets/boss/jade_v56/boss_ui.rgb565',
    'assets/boss/jade_v56/manifest.json',
    'assets/boss/jade_v56/projectiles_baked.png',
    'assets/boss/jade_v56/projectiles_baked.rgb565',
    'assets/boss/jade_v56/projectiles_native.png',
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
    'assets/ui/v56_menus/dim.png',
    'assets/ui/v56_menus/dim.rgb565',
    'assets/ui/v56_menus/manifest.json',
    'assets/ui/v56_menus/panel.png',
    'assets/ui/v56_menus/panel.rgb565',
    'include/sp/boss_jade_art.h',
    'include/sp/gushu_labels.h',
    'include/sp/huishi_r4_layout.h',
    'include/sp/huishi_r4_timing.h',
    'include/sp/session_menu_art.h',
    'platform/pc/armored_mech.h',
    'platform/pc/attack_fx.h',
    'platform/pc/background_art.h',
    'platform/pc/boss_laser_fx.h',
    'platform/pc/enemy_sprites.h',
    'platform/pc/gushu_bolt.h',
    'platform/pc/gushu_bolt_blast.h',
    'platform/pc/gushu_bolt_pierce.h',
    'platform/pc/gushu_boss_ui.h',
    'platform/pc/gushu_bullets.h',
    'platform/pc/gushu_divine_feather.h',
    'platform/pc/gushu_hud.h',
    'platform/pc/gushu_labels.h',
    'platform/pc/gushu_session_dim.h',
    'platform/pc/gushu_session_panel.h',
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
    assert bullets.size == (48, 2352), bullets.size
    assert lasers.size == (256, 288), lasers.size
    dash = Image.open(ROOT / 'assets/player/player_dash_fx_64.png').convert('RGBA')
    assert dash.size == (384, 256), dash.size
    assert set(dash.getchannel('A').getdata()).issubset({0, 255})
    assert set(bullets.getchannel('A').getdata()).issubset({0, 255})
    assert set(lasers.getchannel('A').getdata()).issubset({0, 255})
    bullet_header=(ROOT/'platform/pc/gushu_bullets.h').read_text(encoding='ascii')
    data=bytes(int(h,16) for h in re.findall(r'0x([0-9a-fA-F]{2})',bullet_header))
    import sys
    sys.path.insert(0,str(ROOT/'tools'))
    from rgb565_sprites import read_sprite
    assert data==read_sprite(ROOT/'assets/boss/boss_bullets.png',(48,2352))
    from build_asset_pack import ASSETS,read_sources
    arrays,inputs=read_sources()
    asset_header=(ROOT/'include/sp/assets.h').read_text(encoding='utf-8')
    assert len(ASSETS)==int(re.search(r'#define SP_ASSET_COUNT (\d+)',asset_header).group(1))
    assert set(inputs)<=set(entries)
    assert all(len(arrays[symbol])==w*h*2 for _,symbol,w,h in ASSETS if symbol)
    for name,size,symbol in (
        ('floor_tile_512.png',(512,512),'sp_infinite_floor'),
        ('facility_prefabs_6x160.png',(960,160),'sp_infinite_prefabs'),
        ('totems_6x160.png',(960,160),'sp_infinite_totems'),
        ('contact_shadows_224x128.png',(224,128),'sp_infinite_scenery_shadows')):
        assert arrays[symbol]==read_sprite(ROOT/'assets/map'/name,size)
    for name in ('bolt','bolt_pierce','bolt_blast','divine_feather'):
        size=(216,288) if name in ('bolt_pierce','bolt_blast') else (144,192)
        assert arrays['sp_gushu_'+name]==read_sprite(ROOT/f'assets/attack_fx/{name}.png',size)

    # A touched but unchanged asset must remain valid (mtime-independent).
    sample = ROOT / 'assets/player/player_idle_32.png'
    assert sha(sample) == entries['assets/player/player_idle_32.png']
    assert hashlib.sha256(sample.read_bytes() + b'changed').hexdigest() != entries['assets/player/player_idle_32.png']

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
