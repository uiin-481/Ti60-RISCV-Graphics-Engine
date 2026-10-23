#!/usr/bin/env python3
"""Only rebuild authored orange BLAST explosion sprites (six 96x96 cells).

The original concept isn't a regular grid: earlier 32px extraction used
misaligned x-ranges that produced half disks in the last two frames.
This generator crops around six true explosion centers, preserving aspect
ratio and a blank margin around every frame; it does not change other assets.
"""
from pathlib import Path
from PIL import Image
import argparse

ROOT=Path(__file__).resolve().parents[1]
SRC=ROOT/'assets/source/blast_plasma_source.png'
DEST=ROOT/'assets/attack_fx/blast_explosion.png'
CELL=96
# Authored explosion row centers left->right: ring, flash, ring expansion,
# detonation, molten cloud, smoke dissipating. Excludes the unrelated bolt.
CENTERS=(250,414,569,723,883,1046)
CROP_Y0,CROP_Y1=437,580
HALF_WIDTH=76


def crop_frame(image: Image.Image, cx: int) -> Image.Image:
    cut=image.crop((cx-HALF_WIDTH,CROP_Y0,cx+HALF_WIDTH,CROP_Y1)).convert('RGBA')
    # Weak red artifacts from nearby art use alpha <120; source also contains
    # full-opacity background noise in places. Keep the source signal intact
    # in the center; trim only scatter at the outer elliptical perimeter.
    px=cut.load()
    w,h=cut.size
    for y in range(h):
        for x in range(w):
            r,g,b,a=px[x,y]
            dx=(x-w/2)/(w/2)
            dy=(y-h/2)/(h/2)
            radial=dx*dx+dy*dy
            if a < 125 or radial > 0.97 or (radial > 0.78 and a < 232):
                px[x,y]=(0,0,0,0)
            else:
                px[x,y]=(r,g,b,255)
    bounds=cut.getchannel('A').getbbox()
    if bounds is None:
        raise ValueError(f'Empty frame centered at {cx}')
    # Keep 8px authored headroom at all sides, no runtime scaling ever.
    left,top,right,bottom=bounds
    pic=cut.crop((left,top,right,bottom))
    scale=min(80/pic.width,80/pic.height)
    size=(max(1,round(pic.width*scale)),max(1,round(pic.height*scale)))
    pic=pic.resize(size,Image.Resampling.LANCZOS)
    r,g,b,a=pic.split()
    a=a.point(lambda p:255 if p>=120 else 0)
    pic=Image.merge('RGBA',(r,g,b,a))
    frame=Image.new('RGBA',(CELL,CELL),(0,0,0,0))
    frame.paste(pic,((CELL-size[0])//2,(CELL-size[1])//2),pic)
    # Pillow's mask compositing can create translucent edges; enforce binary.
    r,g,b,a=frame.split()
    frame=Image.merge('RGBA',(r,g,b,a.point(lambda p:255 if p>=127 else 0)))
    return frame


def main() -> None:
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=DEST)
    args=parser.parse_args()
    art=Image.open(SRC).convert('RGBA')
    atlas=Image.new('RGBA',(6*CELL,CELL),(0,0,0,0))
    for i,cx in enumerate(CENTERS):
        atlas.paste(crop_frame(art,cx),(i*CELL,0))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    atlas.save(args.output)
    print(f'Wrote {args.output}: {atlas.size}, six {CELL}x{CELL} frames with 8px headroom')

if __name__=='__main__':
    main()
