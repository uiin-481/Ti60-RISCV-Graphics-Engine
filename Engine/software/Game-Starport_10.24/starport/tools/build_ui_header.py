#!/usr/bin/env python3
from __future__ import annotations

from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
KEY = 0xF81F
SPECS = [
    (ROOT / "assets/ui/ui_components.png", "sp_ui_components", "SP_UI_COMPONENTS_WIDTH", "SP_UI_COMPONENTS_HEIGHT"),
    (ROOT / "assets/ui/upgrade_icons.png", "sp_ui_upgrade_icons", "SP_UI_UPGRADE_ICONS_WIDTH", "SP_UI_UPGRADE_ICONS_HEIGHT"),
]

def rgb565(r:int,g:int,b:int)->int:
    return ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)

def emit_array(name:str, img:Image.Image)->str:
    data=[]
    px=img.load()
    for y in range(img.height):
        for x in range(img.width):
            r,g,b = px[x,y][:3]
            value = rgb565(r,g,b)
            if value == KEY:
                value = rgb565(r, g, max(0, b-8))
            data.append(value & 0xFF)
            data.append((value >> 8) & 0xFF)
    lines=[]
    for i in range(0,len(data),16):
        lines.append('    ' + ','.join(f'0x{v:02X}' for v in data[i:i+16]) + ',')
    return 'static const uint8_t {}[{}] = {{\n{}\n}};\n'.format(name, len(data), '\n'.join(lines))

def main()->int:
    out=["#ifndef SP_UI_ART_H", "#define SP_UI_ART_H", "#include <stdint.h>", "/* Generated with tools/build_ui_header.py */"]
    for path,name,wdef,hdef in SPECS:
        img=Image.open(path).convert('RGBA')
        out.append(f'#define {wdef} {img.width}u')
        out.append(f'#define {hdef} {img.height}u')
        out.append(f'/* Source: {path.relative_to(ROOT).as_posix()} */')
        out.append(emit_array(name,img))
    out.append('#endif')
    (ROOT / 'platform/pc/ui_art.h').write_text('\n'.join(out) + '\n', encoding='ascii')
    print('Wrote', ROOT / 'platform/pc/ui_art.h')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
