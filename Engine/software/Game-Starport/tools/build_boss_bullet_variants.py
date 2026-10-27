#!/usr/bin/env python3
"""由原 3 色 Boss 弹底图生成 6 色板、大小两种尺寸的弹幕图集。

底图 assets/boss/boss_bullets_base.png 为 144x24：蓝、紫、橙各 2 帧 24px。
输出 assets/boss/boss_bullets.png 为 288x72：
  第 0 行（y 0..23）：色板 0..5 各 2 帧 24px 小玉；
  第 1 行（y 24..71）：色板 0..5 各 1 帧 48px 大玉（第 0 帧最近邻放大 2 倍）。
色板顺序：0 橙红、1 蓝、2 紫、3 绿、4 金、5 青白（与 game.h 的 SP_BOSS_LOOK 一致）。
绿、金、青白由原色调整色相与饱和度得到，透明像素保持全透明。
美术提供正式图时按同一布局直接替换输出图即可，不必再运行本脚本。
"""
from __future__ import annotations

import colorsys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "assets/boss/boss_bullets_base.png"
OUTPUT = ROOT / "assets/boss/boss_bullets.png"
FRAME = 24

# (底图帧起点, 色相偏移度数, 饱和度倍数, 亮度倍数)
PALETTES = [
    (4, 0.0, 1.0, 1.0),    # 0 橙红
    (0, 0.0, 1.0, 1.0),    # 1 蓝
    (2, 0.0, 1.0, 1.0),    # 2 紫
    (0, -72.0, 1.0, 1.0),  # 3 绿
    (4, 22.0, 1.0, 1.08),  # 4 金
    (0, -14.0, 0.45, 1.12),  # 5 青白
]


def shift(img: Image.Image, hue: float, sat: float, val: float) -> Image.Image:
    if hue == 0.0 and sat == 1.0 and val == 1.0:
        return img.copy()
    out = Image.new("RGBA", img.size)
    src = img.load()
    dst = out.load()
    for y in range(img.height):
        for x in range(img.width):
            r, g, b, a = src[x, y]
            if a == 0:
                dst[x, y] = (0, 0, 0, 0)
                continue
            h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
            h = (h + hue / 360.0) % 1.0
            s = min(1.0, s * sat)
            v = min(1.0, v * val)
            rr, gg, bb = colorsys.hsv_to_rgb(h, s, v)
            dst[x, y] = (round(rr * 255), round(gg * 255), round(bb * 255), 255)
    return out


def main() -> None:
    with Image.open(BASE) as base_img:
        base = base_img.convert("RGBA")
    if base.size != (144, 24):
        raise SystemExit(f"{BASE}: expected 144x24, got {base.size}")
    sheet = Image.new("RGBA", (288, 72), (0, 0, 0, 0))
    for index, (start, hue, sat, val) in enumerate(PALETTES):
        frames = []
        for f in range(2):
            src = base.crop(((start + f) * FRAME, 0, (start + f + 1) * FRAME, FRAME))
            frames.append(shift(src, hue, sat, val))
        sheet.paste(frames[0], (index * 48, 0))
        sheet.paste(frames[1], (index * 48 + 24, 0))
        sheet.paste(frames[0].resize((48, 48), Image.NEAREST), (index * 48, 24))
    sheet.save(OUTPUT)
    print("Wrote", OUTPUT)


if __name__ == "__main__":
    main()
