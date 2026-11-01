#!/usr/bin/env python3
"""从保留的原生六帧底稿重建古蜀金铜爆炸，保持轮廓与帧边距。"""
from pathlib import Path
import argparse
from PIL import Image, ImageDraw

ROOT=Path(__file__).resolve().parents[1]
SOURCE=ROOT/'assets/source/v27_attack_baselines/blast_explosion.png'
DEST=ROOT/'assets/attack_fx/blast_explosion.png'
# 与古蜀 V55 的 authored_recolor 使用同一色阶及亮度换算。
GOLD_RAMP=[
    (43,35,27),(66,45,29),(85,56,33),(112,73,38),
    (148,89,44),(177,109,49),(204,129,55),(229,154,69),
    (244,180,87),(252,206,116),(255,232,158),(255,247,209),
]


def build():
    source=Image.open(SOURCE).convert('RGBA')
    if source.size!=(576,96):
        raise ValueError(f'爆炸底稿必须为六帧 96px：{source.size}')
    image=Image.new('RGBA',source.size,(0,0,0,0))
    pixels=source.load()
    target=image.load()
    for y in range(source.height):
        for x in range(source.width):
            r,g,b,a=pixels[x,y]
            if not a:
                continue
            brightness=0.46*max(r,g,b)+0.54*((r+g+b)/3)
            index=min(len(GOLD_RAMP)-1,int(brightness*len(GOLD_RAMP)/256))
            target[x,y]=(*GOLD_RAMP[index],255)
    draw=ImageDraw.Draw(image)
    for frame in range(6):
        cx,cy=frame*96+48,48
        radius=19+frame*3
        for dx,dy in ((radius,0),(0,radius),(-radius,0),(0,-radius)):
            draw.point((cx+dx,cy+dy),fill=(142,238,198,255))
            draw.point((cx+dx+1,cy+dy),fill=(63,94,79,255))
    return image


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,default=DEST)
    args=parser.parse_args()
    args.output.parent.mkdir(parents=True,exist_ok=True)
    build().save(args.output,optimize=True)
    print(f'GuShu blast RGB565 source regenerated: {args.output}')


if __name__=='__main__':
    main()
