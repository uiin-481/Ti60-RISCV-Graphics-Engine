#!/usr/bin/env python3
"""Shared lossless-alpha PNG -> little-endian RGB565 key-color conversion.

Only alpha 0/255 is supported by the runtime texture contract. Intentionally
reject semi-transparent art and opaque colors that quantize to 0xF81F.
"""
from __future__ import annotations

import os
from pathlib import Path
import tempfile

from PIL import Image

COLOR_KEY = 0xF81F


class SpriteError(ValueError):
    """Invalid user-provided sprite sheet."""


def read_sprite(source: Path, expected_size: tuple[int, int]) -> bytes:
    """Convert full sheet in row-major pixel order; low byte precedes high."""
    with Image.open(source) as img:
        if img.format != "PNG":
            raise SpriteError(f"{source}: input must be PNG, got {img.format}")
        if img.size != expected_size:
            raise SpriteError(
                f"{source}: size {img.width}x{img.height}, expected "
                f"{expected_size[0]}x{expected_size[1]}"
            )
        rgba = img.convert("RGBA").tobytes()

    result = bytearray(len(rgba) // 2)
    for index in range(0, len(rgba), 4):
        r, g, b, a = rgba[index:index + 4]
        if a == 0:
            value = COLOR_KEY
        elif a == 255:
            value = ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)
            if value == COLOR_KEY:
                pixel = index // 4
                raise SpriteError(
                    f"{source}: opaque pixel at "
                    f"({pixel % expected_size[0]},{pixel // expected_size[0]}) "
                    "quantizes to 0xF81F transparency key"
                )
        else:
            pixel = index // 4
            raise SpriteError(
                f"{source}: semi-transparent pixel (alpha={a}) at "
                f"({pixel % expected_size[0]},{pixel // expected_size[0]}); "
                "only 0 and 255 are allowed"
            )
        output = index // 2
        result[output] = value & 0xFF
        result[output + 1] = value >> 8
    return bytes(result)


def c_array(name: str, data: bytes, bytes_per_line: int = 32,
            spacing: str = "") -> str:
    rows = (
        "    " + ("," + spacing).join(f"0x{byte:02X}" for byte in data[pos:pos + bytes_per_line]) + ","
        for pos in range(0, len(data), bytes_per_line)
    )
    return f"static const uint8_t {name}[{len(data)}] = {{\n" + "\n".join(rows) + "\n};"


def atomic_write_ascii(output: Path, content: str) -> None:
    """Do not replace a usable header with a failed/partial conversion."""
    output.parent.mkdir(parents=True, exist_ok=True)
    name = None
    try:
        with tempfile.NamedTemporaryFile(
            mode="w", encoding="ascii", newline="\n", suffix=".tmp",
            prefix="." + output.name + ".", dir=output.parent,
            delete=False,
        ) as file:
            name = file.name
            file.write(content)
        os.replace(name, output)
    finally:
        if name is not None and os.path.exists(name):
            os.unlink(name)
