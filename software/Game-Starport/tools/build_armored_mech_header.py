#!/usr/bin/env python3
"""Build platform/pc/armored_mech.h from the armored mech PNG sheets."""
from __future__ import annotations

import argparse
from pathlib import Path
import sys

from rgb565_sprites import SpriteError, atomic_write_ascii, c_array, read_sprite

ROOT = Path(__file__).resolve().parents[1]
SPECS = (
    ("armored_mech_idle", (384, 384), "sp_armored_idle"),
    ("armored_mech_warning", (288, 384), "sp_armored_warning"),
    ("armored_mech_laser", (288, 384), "sp_armored_laser"),
)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--assets-dir", type=Path, default=ROOT / "assets/enemies")
    parser.add_argument("--output", type=Path, default=ROOT / "platform/pc/armored_mech.h")
    args = parser.parse_args()
    try:
        lines = ["#ifndef SP_ARMORED_MECH_H", "#define SP_ARMORED_MECH_H", "#include <stdint.h>"]
        for stem, size, name in SPECS:
            data = read_sprite(args.assets_dir / f"{stem}.png", size)
            lines.append(f"/* Source: assets/enemies/{stem}.png */")
            lines.append(c_array(name, data, bytes_per_line=16, spacing=" "))
        lines.append("#endif")
        atomic_write_ascii(args.output, "\n".join(lines) + "\n")
        print(f"RGB565 armored mech header updated: {args.output}")
        return 0
    except (SpriteError, FileNotFoundError, OSError) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
