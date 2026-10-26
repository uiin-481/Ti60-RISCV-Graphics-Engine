#!/usr/bin/env python3
"""Catch Windows release script sprite-count regressions before shipping ZIPs.

Uses only the Python standard library and never executes PowerShell.
"""
from __future__ import annotations

import ast
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]


class PublishAssetContract(unittest.TestCase):
    def test_windows_packager_agrees_with_png_converter_and_manifest(self) -> None:
        converter = ast.parse((ROOT / 'tools/build_attack_fx_header.py').read_text(encoding='utf-8'))
        sheets = None
        for node in converter.body:
            if isinstance(node, ast.Assign) and any(
                isinstance(target, ast.Name) and target.id == 'SHEETS' for target in node.targets
            ):
                sheets = ast.literal_eval(node.value)
                break
        self.assertIsNotNone(sheets, 'converter must declare SHEETS')
        expected = {f'assets/attack_fx/{name}.png' for name, size, frames, rows in sheets}
        self.assertEqual(len(expected), 16, 'V7L adds authored blast and plasma atlases')

        script = (ROOT / 'publish_starport.ps1').read_text(encoding='utf-8-sig')
        block = re.search(r'\$fxFiles\s*=\s*@\((.*?)\)\s*# Derive', script, re.DOTALL)
        self.assertIsNotNone(block, 'PowerShell must enumerate the V5 sprite sheets')
        listed = set(re.findall(r"'((?:assets/attack_fx/)[^']+\.png)'", block.group(1)))
        self.assertEqual(listed, expected, 'Windows packager differs from PNG converter')
        self.assertIn('$expectedFxPngs = @($fxFiles | Where-Object', script)
        self.assertIn('$actualFxCount -ne $expectedFxPngs.Count', script)
        self.assertIn('Require-File (Relative-AssetPath $fxPng)', script)
        self.assertNotRegex(script, r'\$fxCount\s+-ne\s+10\b')
        # A changed V7 armored PNG must trigger regeneration and manifest update.
        self.assertIn("'assets/enemies/armored_mech_warning.png'", script)
        self.assertIn('tools\\build_armored_mech_header.py', script)
        self.assertIn("Convert-AssetGroup '更新重装机甲 RGB565'", script)
        pc=(ROOT / 'platform/pc/win32_main.c').read_text(encoding='utf-8')
        pack=(ROOT / 'tools/build_asset_pack.py').read_text(encoding='utf-8')
        self.assertIn('sp_assets_load(',pc)
        self.assertIn('"sp_armored_laser", 288, 384', pack)
        self.assertIn('"sp_armored_warning", 288, 384', pack)
        self.assertIn('#define SP_COMMAND_CAPACITY 16384', (ROOT/'include/sp/assets.h').read_text(encoding='utf-8'))


        manifest_lines = (ROOT / 'tools/rgb565_assets.sha256').read_text(encoding='ascii').splitlines()
        manifest = {line.split('  ', 1)[1] for line in manifest_lines if re.match(r'^[0-9a-f]{64}  ', line)}
        self.assertTrue(expected.issubset(manifest), 'new PNGs must be in SHA256 manifest')
        self.assertIn('platform/pc/attack_fx.h', manifest)
        self.assertIn('platform/pc/title_art.h', manifest)
        self.assertIn('assets/title/title_ambient_fx.png', manifest)
        self.assertIn('assets/title/starport_title_bg.png', manifest)
        # A complete distribution must ship every converter the Windows publish
        # script requires; ZIPs must not accidentally filter out build_*.py.
        converters = (
            'png_to_rgb565_header.py', 'build_background_header.py',
            'build_attack_fx_header.py', 'build_enemy_sprites_header.py',
            'build_stealth_header.py', 'build_armored_mech_header.py',
            'build_title_assets_header.py', 'build_ui_header.py',
            'rgb565_sprites.py',
        )
        for converter_name in converters:
            self.assertTrue((ROOT / 'tools' / converter_name).is_file(),
                            f'missing required converter: {converter_name}')
            self.assertIn(converter_name, script)
        self.assertIn('build_title_assets_header.py', script)
        self.assertIn('build_ui_header.py', script)
        self.assertIn("Convert-AssetGroup '更新原生 UI 贴图 RGB565'", script)
        self.assertIn('platform/pc/ui_art.h', script)
        # V7S: Windows fast publish must use the authored six-mode 32px atlas
        # and never silently regenerate the retired 4-frame player sheet.
        self.assertIn('tools\\build_player_animations_header.py', script)
        self.assertIn('build_player_animations_header.py',
                      (ROOT / 'tools/package_full_project.py').read_text(encoding='utf-8'))
        self.assertIn('build_player_animations_header.py', script)
        self.assertIn('assets/player/player_idle_32.png', script)
        self.assertIn('assets/player/player_walk_32.png', script)
        self.assertIn('assets/player/player_run_32.png', script)
        self.assertIn('assets/player/player_shoot_32.png', script)
        self.assertIn('assets/player/player_hurt_32.png', script)
        self.assertIn('assets/player/player_death_32.png', script)
        self.assertIn('platform/pc/player_anim.h', script)
        self.assertIn('assets/ui/upgrade_icons.png', script)
        self.assertIn('assets/ui/ui_components.png', script)
        self.assertIn('"sp_title_ambient_fx", 192, 96', pack)
        disk = {f'assets/attack_fx/{path.name}' for path in (ROOT / 'assets/attack_fx').glob('*.png')}
        self.assertEqual(disk, expected, 'a required PNG is missing or an unexpected PNG was packed')
        for path in expected:
            self.assertTrue((ROOT / path).is_file(), path)


if __name__ == '__main__':
    unittest.main(verbosity=2)
