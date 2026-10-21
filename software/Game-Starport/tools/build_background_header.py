#!/usr/bin/env python3
from __future__ import annotations
import argparse
from pathlib import Path
from PIL import Image

EXPECTED_SIZE=(1024,768)

def convert(source: Path, output: Path) -> None:
    with Image.open(source) as f:
        image=f.convert("RGB")
    if image.size != EXPECTED_SIZE:
        raise SystemExit(f"背景尺寸错误：{image.width}×{image.height}，需要 1024×768")
    data=bytearray()
    pix=image.load()
    for y in range(image.height):
        for x in range(image.width):
            r,g,b=pix[x,y]
            rgb565=((r>>3)<<11)|((g>>2)<<5)|(b>>3)
            data.append(rgb565 & 0xFF)
            data.append((rgb565>>8)&0xFF)
    body='\n'.join('    '+', '.join(f"0x{v:02X}" for v in data[i:i+16])+',' for i in range(0,len(data),16))
    contents=(
        '#ifndef SP_BACKGROUND_ART_H\n'
        '#define SP_BACKGROUND_ART_H\n'
        '#include <stdint.h>\n'
        '#define SP_BACKGROUND_ART_WIDTH 1024\n'
        '#define SP_BACKGROUND_ART_HEIGHT 768\n'
        'static const uint8_t sp_background_art_rgb565[SP_BACKGROUND_ART_WIDTH * SP_BACKGROUND_ART_HEIGHT * 2] = {\n'
        + body + '\n};\n#endif\n'
    )
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(contents, encoding='ascii')
    print(f"已生成 {output}，{image.width}×{image.height}，{len(data)} 字节")

if __name__ == '__main__':
    parser=argparse.ArgumentParser(description='将 1024x768 背景 PNG 转成 Starport RGB565 头文件')
    parser.add_argument('source', type=Path)
    parser.add_argument('output', type=Path)
    args=parser.parse_args()
    convert(args.source, args.output)
