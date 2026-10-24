#!/usr/bin/env python3
"""V8G hand-painted map art importer.

The artwork is supplied in assets/map/source_art/, rather than procedurally
painted. Prepares six images for the fixed-size RGB565 color-key atlas.
Requires Pillow on the *host* only; no image library is used at runtime.
"""
from __future__ import annotations
from collections import deque
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'assets' / 'map'
SOURCE = BASE / 'source_art'
NAMES = (
    '01_hangar_platform.png',
    '02_energy_station.png',
    '03_supply_station.png',
    '04_defense_turret.png',
    '05_corridor_connector.png',
    '06_machine_obstacle.png',
)
SIZE = 160


def remove_background(image: Image.Image) -> Image.Image:
    """Remove the outer almost-black matte, without erasing enclosed shadows."""
    rgba = image.convert('RGBA')
    w, h = rgba.size
    pix = rgba.load()
    visited = bytearray(w * h)
    queue = deque()

    def is_outer_dark(x: int, y: int) -> bool:
        r, g, b, _ = pix[x, y]
        return r <= 15 and g <= 28 and b <= 45

    def push(x: int, y: int) -> None:
        index = y * w + x
        if not visited[index] and is_outer_dark(x, y):
            visited[index] = 1
            queue.append((x, y))

    for x in range(w):
        push(x, 0)
        push(x, h - 1)
    for y in range(h):
        push(0, y)
        push(w - 1, y)

    while queue:
        x, y = queue.popleft()
        if x > 0: push(x-1, y)
        if y > 0: push(x, y-1)
        if x+1 < w: push(x+1, y)
        if y+1 < h: push(x, y+1)

    for y in range(h):
        for x in range(w):
            if visited[y * w + x]:
                pix[x, y] = (0, 0, 0, 0)
    return rgba


def main() -> None:
    floor = Image.open(SOURCE / 'base_floor_512.png').convert('RGBA')
    if floor.size != (512, 512):
        raise SystemExit('Expected 512x512 floor source')
    floor.save(BASE / 'floor_tile_512.png', optimize=True)

    atlas = Image.new('RGBA', (SIZE * len(NAMES), SIZE), (0, 0, 0, 0))
    for index, name in enumerate(NAMES):
        source = remove_background(Image.open(SOURCE / name))
        bbox = source.getbbox()
        if bbox is None:
            raise SystemExit(f'Empty art: {name}')
        source = source.crop(bbox)
        ratio = min(152 / source.width, 146 / source.height, 1.0)
        w = max(1, round(source.width * ratio))
        h = max(1, round(source.height * ratio))
        source = source.resize((w, h), Image.Resampling.LANCZOS)
        # RGB565 key sprites have only fully transparent or opaque pixels.
        alpha = source.getchannel('A').point(lambda value: 255 if value >= 128 else 0)
        source.putalpha(alpha)
        # Center, leaving a small margin to avoid adjoining cells touching.
        dest_x = index * SIZE + (SIZE - w) // 2
        dest_y = (SIZE - h) // 2
        atlas.alpha_composite(source, (dest_x, dest_y))
        print(f'{index}: {name} -> {w}x{h}, atlas cell {index}')
    atlas.save(BASE / 'facility_prefabs_6x160.png', optimize=True)
    print('OK: finished authored 512px floor and six 160px transparent prefab cells')


if __name__ == '__main__':
    main()
