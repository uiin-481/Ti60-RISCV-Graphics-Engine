#!/usr/bin/env python3
"""Build platform/pc/enemy_sprites.h from two 256x32 and one 128x32 PNG sheet.

Run from any directory: python tools/build_enemy_sprites_header.py
Optional: --assets-dir DIR --output FILE (useful for offline validation).
Only *_walk.png sheets are runtime inputs; individual frames and 2x2 files
remain editable source references and are never overwritten.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import sys

from rgb565_sprites import SpriteError, atomic_write_ascii, c_array, read_sprite

ROOT = Path(__file__).resolve().parents[1]
ENEMIES = ("chaser", "sprinter", "armored")


def convert(assets_dir: Path, output: Path) -> None:
    lines = [
        "#ifndef SP_ENEMY_SPRITES_H",
        "#define SP_ENEMY_SPRITES_H",
        "#include <stdint.h>",
        "/* Chaser/sprinter 8 frames x 32px; armored_walk 4 frames (unused in runtime). */",
        "#define SP_ENEMY_SHEET_WIDTH 256u",
        "#define SP_ENEMY_SHEET_HEIGHT 32u",
        "#define SP_ENEMY_FRAME_SIZE 32u",
    ]
    for name in ENEMIES:
        data = read_sprite(assets_dir / f"{name}_walk.png", (128 if name == "armored" else 256, 32))
        lines.append(f"/* Source: assets/enemies/{name}_walk.png */")
        lines.append(c_array("sp_enemy_" + name, data, bytes_per_line=16, spacing=" "))
    lines.append("#endif")
    atomic_write_ascii(output, "\n".join(lines) + "\n")
    print(f"RGB565 enemy header updated: {output} ({len(ENEMIES)} converted sprite sheets)")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--assets-dir", type=Path, default=ROOT / "assets/enemies")
    parser.add_argument("--output", type=Path, default=ROOT / "platform/pc/enemy_sprites.h")
    args = parser.parse_args()
    try:
        convert(args.assets_dir, args.output)
    except (SpriteError, FileNotFoundError, OSError) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
