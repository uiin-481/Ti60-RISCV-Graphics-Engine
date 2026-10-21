#!/usr/bin/env python3
"""把 Aseprite 导出的 128x32 RGBA PNG (4 帧，每帧 32x32) 转成 Starport C 纹理头文件。

用法:
  py -m pip install pillow
  py png_to_rgb565_header.py player_walk.png starport/platform/pc/player_anim.h

生成的像素按项目要求使用 little-endian RGB565，透明像素使用 0xF81F Color Key。
"""
from __future__ import annotations

import argparse
from pathlib import Path
from PIL import Image

KEY = 0xF81F
EXPECTED_SIZE = (128, 32)

def convert(source: Path, output: Path) -> None:
    with Image.open(source) as file:
        image = file.convert('RGBA')
    if image.size != EXPECTED_SIZE:
        raise SystemExit(
            f'贴图尺寸错误：{image.width}×{image.height}，'
            '需要 128×32（四帧、每帧 32×32、水平排列、无间距）'
        )

    data = bytearray()
    pixels = image.load()
    for y in range(image.height):
        for x in range(image.width):
            r, g, b, a = pixels[x, y]
            if a not in (0, 255):
                raise SystemExit('PNG 含有半透明像素。请在 Aseprite 中使用纯透明或不透明像素。')
            if a == 0:
                rgb565 = KEY
            else:
                rgb565 = (r >> 3) << 11 | (g >> 2) << 5 | (b >> 3)
                if rgb565 == KEY:
                    raise SystemExit('不透明像素转换后等于透明色 0xF81F；请更改该像素颜色。')
            data.append(rgb565 & 0xFF)
            data.append(rgb565 >> 8)

    body = '\n'.join(
        '    ' + ', '.join(f'0x{v:02X}' for v in data[i:i+16]) + ','
        for i in range(0, len(data), 16)
    )
    contents = (
        '#ifndef SP_PLAYER_ANIM_H\n'
        '#define SP_PLAYER_ANIM_H\n'
        '#include <stdint.h>\n'
        '/* 4 horizontal frames, 32x32 each; RGB565 little-endian, Key=0xF81F. */\n'
        '#define SP_PLAYER_ANIM_WIDTH 128\n'
        '#define SP_PLAYER_ANIM_HEIGHT 32\n'
        'static const uint8_t sp_player_anim_rgb565[SP_PLAYER_ANIM_WIDTH * SP_PLAYER_ANIM_HEIGHT * 2] = {\n'
        + body + '\n};\n#endif\n'
    )
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(contents, encoding='ascii')
    print(f'已生成 {output}，{image.width}×{image.height}，4 帧，{len(data)} 字节')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path, help='Aseprite 导出的 128x32 PNG')
    parser.add_argument('output', type=Path, help='输出到 starport/platform/pc/player_anim.h')
    args = parser.parse_args()
    convert(args.source, args.output)
