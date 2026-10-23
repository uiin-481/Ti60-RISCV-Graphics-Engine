#!/usr/bin/env python3
"""PNG-to-RGB565 release converter regressions (requires Pillow).

Tests the real command-line scripts against the checked-in C arrays and checks
that bad Aseprite exports never destroy a previously usable C header.
"""
from __future__ import annotations

import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
from rgb565_sprites import SpriteError, read_sprite  # noqa: E402

ATTACK_NAMES = (
    "bolt", "bolt_pierce", "bolt_blast", "drone", "bolt_impact", "drone_impact", "explosion",
    "wave_48", "wave_64", "wave_80", "wave_96", "wave_112",
    "sprinter_warning", "armored_shield", "blast_explosion", "plasma_field",
)
ENEMY_NAMES = ("chaser", "sprinter", "armored")
ARMORED_MECH_NAMES = ("armored_mech_idle", "armored_mech_warning", "armored_mech_laser")
ARMORED_MECH_SIZES = {"armored_mech_idle": (384, 384), "armored_mech_warning": (288, 384), "armored_mech_laser": (288, 384)}

STEALTH_NAMES = ("stealth_walk", "stealth_states", "stealth_cloak_in", "stealth_cloak_out")
STEALTH_SIZES = {
    "stealth_walk": (160, 40),
    "stealth_states": (160, 120),
    "stealth_cloak_in": (288, 48),
    "stealth_cloak_out": (288, 48),
}


def arrays(header: Path) -> dict[str, bytes]:
    text = header.read_text(encoding="ascii")
    result = {}
    pattern = r"static const uint8_t ((?:sp_(?:fx|enemy|stealth)_\w+)|(?:sp_armored_\w+))\[(\d+)\] = \{([^}]+)\};"
    for match in re.finditer(pattern, text):
        name, length, contents = match.groups()
        data = bytes(int(n, 16) for n in re.findall(r"0x([0-9a-fA-F]{2})", contents))
        if len(data) != int(length):
            raise AssertionError(f"{name}: bad C array length")
        result[name] = data
    return result


class ConverterTests(unittest.TestCase):
    def setUp(self) -> None:
        self.dir = tempfile.TemporaryDirectory(prefix="starport_converter_test_")
        self.addCleanup(self.dir.cleanup)
        self.temp = Path(self.dir.name)

    def run_converter(self, script: str, output: Path,
                      assets_dir: Path | None = None) -> subprocess.CompletedProcess[str]:
        cmd = [sys.executable, str(ROOT / "tools" / script), "--output", str(output)]
        if assets_dir is not None:
            cmd.extend(("--assets-dir", str(assets_dir)))
        return subprocess.run(cmd, cwd=self.temp, text=True, capture_output=True, check=False)

    def test_title_art_regeneration_exact_bytes(self) -> None:
        output = self.temp / "title_art.h"
        result = self.run_converter("build_title_assets_header.py", output)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(output.read_bytes(), (ROOT / "platform/pc/title_art.h").read_bytes())
        fx = read_sprite(ROOT / "assets/title/title_ambient_fx.png", (192, 96))
        self.assertIn(b"static const uint8_t sp_title_ambient_fx[36864]", output.read_bytes())
        self.assertEqual(len(fx), 192*96*2)

    def test_attack_fx_regeneration_exact_bytes(self) -> None:
        output = self.temp / "attack_fx.h"
        old = arrays(ROOT / "platform/pc/attack_fx.h")
        result = self.run_converter("build_attack_fx_header.py", output)
        self.assertEqual(result.returncode, 0, result.stderr)
        generated = arrays(output)
        self.assertEqual(set(generated), {"sp_fx_" + name for name in ATTACK_NAMES})
        self.assertEqual(generated, old)
        self.assertIn("#define SP_FX_BOLT_HEIGHT 64u", output.read_text())
        for name in ATTACK_NAMES:
            sheet = ROOT / "assets/attack_fx" / f"{name}.png"
            with Image.open(sheet) as img:
                expected_size = img.size
            self.assertEqual(generated["sp_fx_" + name], read_sprite(sheet, expected_size))

    def test_enemy_regeneration_exact_bytes(self) -> None:
        output = self.temp / "enemy_sprites.h"
        old = arrays(ROOT / "platform/pc/enemy_sprites.h")
        result = self.run_converter("build_enemy_sprites_header.py", output)
        self.assertEqual(result.returncode, 0, result.stderr)
        generated = arrays(output)
        self.assertEqual(set(generated), {"sp_enemy_" + name for name in ENEMY_NAMES})
        self.assertEqual(generated, old)
        self.assertIn("#define SP_ENEMY_SHEET_WIDTH 128u", output.read_text())
        for name in ENEMY_NAMES:
            self.assertEqual(generated["sp_enemy_" + name], read_sprite(
                ROOT / "assets/enemies" / f"{name}_walk.png", (128, 32)))


    def test_armored_mech_regeneration_exact_bytes(self) -> None:
        output = self.temp / "armored_mech.h"
        old = arrays(ROOT / "platform/pc/armored_mech.h")
        result = self.run_converter("build_armored_mech_header.py", output)
        self.assertEqual(result.returncode, 0, result.stderr)
        generated = arrays(output)
        self.assertEqual(set(generated), {"sp_armored_idle", "sp_armored_warning", "sp_armored_laser"})
        self.assertEqual(generated, old)
        for name in ARMORED_MECH_NAMES:
            sheet = ROOT / "assets/enemies" / f"{name}.png"
            self.assertEqual(generated["sp_armored_" + name.split("armored_mech_")[1]], read_sprite(sheet, ARMORED_MECH_SIZES[name]))

    def test_stealth_regeneration_exact_bytes(self) -> None:
        output = self.temp / "stealth_sprites.h"
        old = arrays(ROOT / "platform/pc/stealth_sprites.h")
        result = self.run_converter("build_stealth_header.py", output)
        self.assertEqual(result.returncode, 0, result.stderr)
        generated = arrays(output)
        self.assertEqual(set(generated), {"sp_" + name for name in STEALTH_NAMES})
        self.assertEqual(generated, old)
        for name in STEALTH_NAMES:
            sheet = ROOT / "assets/enemies" / f"{name}.png"
            self.assertEqual(generated["sp_" + name], read_sprite(sheet, STEALTH_SIZES[name]))

    def test_reject_invalid_enemy_size_without_overwriting_header(self) -> None:
        assets = self.temp / "enemies"
        assets.mkdir()
        for name in ENEMY_NAMES:
            shutil.copy2(ROOT / "assets/enemies" / f"{name}_walk.png", assets / f"{name}_walk.png")
        with Image.open(assets / "sprinter_walk.png") as original:
            cropped = original.crop((0, 0, 32, 32))
        cropped.save(assets / "sprinter_walk.png")
        output = self.temp / "enemy_sprites.h"
        output.write_bytes(b"previous valid header")
        result = self.run_converter("build_enemy_sprites_header.py", output, assets)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("expected 128x32", result.stderr)
        self.assertEqual(output.read_bytes(), b"previous valid header")

    def test_reject_semitransparent_attack_without_overwriting_header(self) -> None:
        assets = self.temp / "attack_fx"
        assets.mkdir()
        for name in ATTACK_NAMES:
            shutil.copy2(ROOT / "assets/attack_fx" / f"{name}.png", assets / f"{name}.png")
        with Image.open(assets / "wave_96.png") as original:
            modified = original.convert("RGBA")
        modified.putpixel((0, 0), (10, 25, 54, 128))
        modified.save(assets / "wave_96.png")
        output = self.temp / "attack_fx.h"
        output.write_bytes(b"previous valid header")
        result = self.run_converter("build_attack_fx_header.py", output, assets)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("semi-transparent pixel", result.stderr)
        self.assertEqual(output.read_bytes(), b"previous valid header")

    def test_reject_opaque_magenta_color_collision(self) -> None:
        sheet = self.temp / "collision.png"
        im = Image.new("RGBA", (128, 32), (0, 0, 0, 0))
        im.putpixel((1, 0), (255, 0, 255, 255))
        im.save(sheet)
        with self.assertRaisesRegex(SpriteError, "0xF81F"):
            read_sprite(sheet, (128, 32))

    def test_changed_png_changes_only_generated_pixels(self) -> None:
        assets = self.temp / "enemies"
        assets.mkdir()
        for name in ENEMY_NAMES:
            shutil.copy2(ROOT / "assets/enemies" / f"{name}_walk.png", assets / f"{name}_walk.png")
        sheet = assets / "chaser_walk.png"
        with Image.open(sheet) as original:
            modified = original.convert("RGBA")
        for y in range(32):
            for x in range(128):
                if modified.getpixel((x, y))[3] == 255:
                    modified.putpixel((x, y), (0, 255, 0, 255))
                    break
            else:
                continue
            break
        modified.save(sheet)
        result = self.run_converter("build_enemy_sprites_header.py", self.temp / "enemy.h", assets)
        self.assertEqual(result.returncode, 0, result.stderr)
        now = arrays(self.temp / "enemy.h")
        original = arrays(ROOT / "platform/pc/enemy_sprites.h")
        self.assertNotEqual(now["sp_enemy_chaser"], original["sp_enemy_chaser"])
        self.assertEqual(now["sp_enemy_sprinter"], original["sp_enemy_sprinter"])
        self.assertEqual(now["sp_enemy_armored"], original["sp_enemy_armored"])

    def test_sources_untouched_by_conversion(self) -> None:
        images = [ROOT / "assets/attack_fx" / f"{n}.png" for n in ATTACK_NAMES]
        images += [ROOT / "assets/enemies" / f"{n}_walk.png" for n in ENEMY_NAMES]
        images += [ROOT / "assets/enemies" / f"{n}.png" for n in ARMORED_MECH_NAMES]
        before = {p: hashlib.sha256(p.read_bytes()).digest() for p in images}
        self.assertEqual(self.run_converter("build_attack_fx_header.py", self.temp / "attack.h").returncode, 0)
        self.assertEqual(self.run_converter("build_enemy_sprites_header.py", self.temp / "enemies.h").returncode, 0)
        self.assertEqual(before, {p: hashlib.sha256(p.read_bytes()).digest() for p in images})


if __name__ == "__main__":
    unittest.main(verbosity=2)
