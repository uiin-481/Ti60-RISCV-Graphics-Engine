#!/usr/bin/env python3
"""把无限地图原尺寸美术缩小一半，使地板细节、建筑与玩家的比例和固定地图一致。

输入 assets/map/source_art/ 下的原尺寸图（与 10.24 分支的 assets/map 同名同尺寸）：
  floor_tile_512.png         512x512 无缝地板
  facility_prefabs_6x160.png 960x160，六个 160px 建筑，alpha 只有 0/255
输出 assets/map/：
  floor_tile_512.png         地板 2x2 均值缩到 256，再 2x2 平铺回 512（仍无缝，绘制命令数不变）
  facility_prefabs_6x80.png  480x80，六个 80px 建筑
建筑先预乘 alpha 再 2x2 均值，避免透明区颜色渗进边缘；覆盖过半的像素保留为不透明。
"""
from pathlib import Path

from PIL import Image

from rgb565_sprites import COLOR_KEY

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'assets/map/source_art'
OUTPUT = ROOT / 'assets/map'


def rgb565(r: int, g: int, b: int) -> int:
    return ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)


def load(name: str, size: tuple[int, int]) -> Image.Image:
    with Image.open(SOURCE / name) as img:
        if img.size != size:
            raise SystemExit(f'{name}: 尺寸 {img.size}，应为 {size}')
        return img.convert('RGBA')


floor = load('floor_tile_512.png', (512, 512)).convert('RGB').reduce(2)
tiled = Image.new('RGB', (512, 512))
for y in (0, 256):
    for x in (0, 256):
        tiled.paste(floor, (x, y))
tiled.convert('RGBA').save(OUTPUT / 'floor_tile_512.png', optimize=True)

prefabs = load('facility_prefabs_6x160.png', (960, 160)).convert('RGBa').reduce(2).convert('RGBA')
pixels = prefabs.load()
for y in range(prefabs.height):
    for x in range(prefabs.width):
        r, g, b, a = pixels[x, y]
        if a < 128:
            pixels[x, y] = (0, 0, 0, 0)
            continue
        # 不透明像素不能量化成透明色键，碰上时把绿色挪一档
        if rgb565(r, g, b) == COLOR_KEY:
            g = g - 4 if g >= 4 else g + 4
        pixels[x, y] = (r, g, b, 255)
prefabs.save(OUTPUT / 'facility_prefabs_6x80.png', optimize=True)
print('generated assets/map/floor_tile_512.png (256px detail tiled 2x2), facility_prefabs_6x80.png')
