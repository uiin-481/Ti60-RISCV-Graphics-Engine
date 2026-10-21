#!/usr/bin/env python3
"""Extract authored V7L RGB565-ready projectile/effect frames from concept sheets.

Non-uniform source composition is cropped manually; it is NOT a grid atlas.
All final cells are unscaled at runtime, have binary alpha, and share a center.
"""
from pathlib import Path
from collections import deque
from PIL import Image, ImageEnhance

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / 'assets' / 'source'
DST = ROOT / 'assets' / 'attack_fx'

# Carefully chosen isolated visual motifs (left,top,right,bottom), not source grid slots.
PIERCE_BOXES = [(18, 30, 168, 140), (18, 171, 174, 278),
                (19, 312, 173, 425), (18, 451, 170, 559),
                (18, 591, 176, 710), (18, 741, 174, 842)]
BLAST_BOXES = [(12, 25, 164, 140), (189, 30, 344, 141),
               (369, 30, 527, 140), (551, 25, 694, 138),
               (11, 165, 166, 281), (186, 166, 345, 278)]
EXPLODE_BOXES = [(22, 450, 172, 583), (190, 446, 344, 584),
                 (361, 446, 514, 580), (535, 446, 689, 590),
                 (712, 440, 858, 590), (885, 442, 1028, 590)]
PLASMA_BOXES = [(22, 1064, 165, 1231), (191, 1062, 341, 1235),
                (358, 1063, 510, 1236), (534, 1060, 686, 1234),
                (709, 1060, 860, 1234), (883, 1060, 1032, 1236)]


def largest_component(alpha: Image.Image) -> Image.Image:
    """Drop partial neighboring motifs accidentally entering a hand-picked crop."""
    w, h = alpha.size
    data = alpha.tobytes()
    seen = bytearray(w*h)
    biggest = []
    for start, value in enumerate(data):
        if not value or seen[start]:
            continue
        pending = [start]
        seen[start] = 1
        part = []
        while pending:
            pos = pending.pop()
            part.append(pos)
            x = pos % w
            y = pos // w
            for dy in (-1, 0, 1):
                ny = y + dy
                if ny < 0 or ny >= h: continue
                for dx in (-1, 0, 1):
                    nx = x + dx
                    if nx < 0 or nx >= w: continue
                    index = ny*w + nx
                    if not seen[index] and data[index]:
                        seen[index] = 1
                        pending.append(index)
        if len(part) > len(biggest):
            biggest = part
    result = bytearray(w*h)
    for index in biggest:
        result[index] = 255
    return Image.frombytes('L', (w,h),bytes(result))


def isolated(source: Image.Image, box, size: int, max_w: int, max_h: int) -> Image.Image:
    tile = source.crop(box).convert('RGBA')
    # Generated art has substantial 0..3 alpha noise. Threshold before any
    # resampling so it cannot turn into opaque color-key garbage.
    a = largest_component(tile.getchannel('A').point(lambda p: 255 if p >= 75 else 0))
    tile.putalpha(a)
    bounds = a.getbbox()
    output = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    if not bounds:
        raise ValueError(f'No useful source pixels in {box}')
    tile = tile.crop(bounds)
    factor = min(max_w / tile.width, max_h / tile.height)
    dims = (max(1, round(tile.width * factor)), max(1, round(tile.height * factor)))
    tile = tile.resize(dims, Image.Resampling.LANCZOS)
    rgba = list(tile.getdata())
    tile.putdata([(r, g, b, 255 if alpha >= 90 else 0) for r, g, b, alpha in rgba])
    output.alpha_composite(tile, ((size - dims[0]) // 2, (size - dims[1]) // 2))
    return output


def bolts(source, rects, name):
    cell=24
    output=Image.new('RGBA', (cell*6, cell*4), (0,0,0,0))
    for frame, box in enumerate(rects):
        right=isolated(source,box,cell,22,18)
        for direction, degrees in enumerate((0,-90,180,90)):
            sprite=right.rotate(degrees, resample=Image.Resampling.NEAREST, expand=False)
            output.paste(sprite,(frame*cell,direction*cell))
    output.save(DST/name)


def effects(source,rects,name,cell):
    sheet=Image.new('RGBA',(6*cell,cell),(0,0,0,0))
    for frame,box in enumerate(rects):
        image=isolated(source,box,cell,cell-2,cell-2)
        sheet.paste(image,(frame*cell,0))
    sheet.save(DST/name)


def main():
    blue=Image.open(SRC/'pierce_source.png').convert('RGBA')
    orange=Image.open(SRC/'blast_plasma_source.png').convert('RGBA')
    bolts(blue,PIERCE_BOXES,'bolt_pierce.png')
    bolts(orange,BLAST_BOXES,'bolt_blast.png')
    effects(orange,EXPLODE_BOXES,'blast_explosion.png',32)
    effects(orange,PLASMA_BOXES,'plasma_field.png',48)
    print('Wrote 4 game-ready RGBA atlases (24px bolts; 32px blast; 48px plasma)')

if __name__=='__main__':
    main()
