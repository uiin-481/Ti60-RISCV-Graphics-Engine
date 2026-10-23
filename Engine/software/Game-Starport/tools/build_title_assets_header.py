#!/usr/bin/env python3
"""Build the static RGB565 title backdrop and the keyed looping sprite atlas.

Editable input: assets/title/starport_title_bg.png (640x480 RGB)
                assets/title/title_ambient_fx.png (8 frames x 4 rows, 24x24)
"""
from __future__ import annotations
import argparse
from pathlib import Path
import sys
from PIL import Image
from rgb565_sprites import SpriteError, c_array, read_sprite, atomic_write_ascii

ROOT = Path(__file__).resolve().parents[1]


def convert(assets_dir: Path, output: Path) -> None:
    path = assets_dir / "starport_title_bg.png"
    with Image.open(path) as opened:
        if opened.format != "PNG" or opened.size != (640, 480):
            raise SpriteError("title backdrop must be 640x480 PNG")
        bg = opened.convert("RGB")
        encoded = bytearray(640 * 480 * 2)
        offset = 0
        for r, g, b in bg.getdata():
            rgb = ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)
            encoded[offset] = rgb & 255
            encoded[offset + 1] = rgb >> 8
            offset += 2
    fx = read_sprite(assets_dir / "title_ambient_fx.png", (192, 96))
    contents = "\n".join((
        "#ifndef SP_TITLE_ART_H",
        "#define SP_TITLE_ART_H",
        "#include <stdint.h>",
        "/* Generated with tools/build_title_assets_header.py; keep sources editable. */",
        "#define SP_TITLE_BG_WIDTH 640u",
        "#define SP_TITLE_BG_HEIGHT 480u",
        "#define SP_TITLE_FX_SIZE 24u",
        "#define SP_TITLE_FX_FRAMES 8u",
        c_array("sp_title_bg_rgb565", bytes(encoded), bytes_per_line=32),
        c_array("sp_title_ambient_fx", fx, bytes_per_line=32),
        "#endif",
        "",
    ))
    atomic_write_ascii(output, contents)
    print(f"Title RGB565 assets updated: {output}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--assets-dir", type=Path, default=ROOT / "assets/title")
    parser.add_argument("--output", type=Path, default=ROOT / "platform/pc/title_art.h")
    a = parser.parse_args()
    try:
        convert(a.assets_dir, a.output)
    except (SpriteError, FileNotFoundError, OSError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
