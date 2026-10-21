#!/usr/bin/env python3
"""V7C thin-beam pixel-art authoring utility (offline, Pillow required).

The V7B neon concept is re-authored as real 48x48 opaque/keyed pixel art.
Atlas: 6 phases across, 8 directions down (N NE E SE S SW W NW).
Laser phase 0 muzzle, 1 tip, 2..4 traveling core, 5 cooling afterglow.
Warning phase 0..3 tracking, 4 small reticle, 5 locked centerline.
RGB565 conversion is performed by build_armored_mech_header.py (not here).
Re-running this authoring tool overwrites hand-edited warning/laser PNGs.
"""
from __future__ import annotations
from pathlib import Path
import math
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1] / 'assets' / 'enemies'
CELL = 48
DIRS = ((0,-1),(1,-1),(1,0),(1,1),(0,1),(-1,1),(-1,0),(-1,-1))
CLEAR = (0,0,0,0)


def sprite(direction: int, phase: int, laser: bool) -> Image.Image:
    dx,dy=DIRS[direction]
    norm=math.hypot(dx,dy)
    ux,uy=dx/norm,dy/norm
    vx,vy=-uy,ux
    art=Image.new('RGBA',(CELL,CELL),CLEAR)
    p=art.load()
    # Every drawable body segment is centered on its 48px tile. It has an
    # uninterrupted thin line right up to the ±24px projection boundaries.
    # Slightly overlap tiles when rendering (44px step), so no broken joins.
    for y in range(CELL):
        for x in range(CELL):
            rx,ry=x-23.5,y-23.5
            along=rx*ux+ry*uy
            across=abs(rx*vx+ry*vy)
            if abs(along)>24.0:
                continue
            if not laser:
                if phase==4:
                    continue
                flicker = (x*13+y*7+phase*11)%19
                if across<0.83:
                    col=(255,128 if phase!=5 else 180,80,255)
                elif across<1.8:
                    col=(208,46,43,255)
                elif across<3.1 and flicker<11:
                    col=(87,17,25,255)
                else:
                    continue
                if phase in (0,1,2,3) and abs((along+phase*7)%18-9)<1.0 and across<2.0:
                    col=(255,211,135,255)
            else:
                if phase==0 or phase==1:
                    continue
                if phase==5:
                    if across<0.84 and ((x+y+phase)%3!=0):
                        col=(167,64,224,255)
                    elif across<2.0 and (x+y)%4==0:
                        col=(81,26,125,255)
                    else:
                        continue
                else:
                    if across<1.30:
                        col=(255,243,255,255)
                    elif across<2.5:
                        col=(239,102,247,255)
                    elif across<4.35:
                        col=(113,44,188,255)
                    elif across<5.6 and (x*11+y*7+phase)%3==0:
                        col=(56,22,101,255)
                    else:
                        continue
                    # Moving pinprick pulse: energy travels along the beam;
                    # core thickness never exceeds ~4px of bright pixels.
                    moving = (along+24+(phase-2)*9)%23
                    if abs(moving-11)<1.2 and across<4.3:
                        col=(249,178,255,255)
            p[x,y]=col
    draw=ImageDraw.Draw(art)
    ox=oy=23.5
    if not laser and phase==4:
        # Separate (once per ray, not every tile) tracking/locked reticle.
        red=(255,111,90,255)
        draw.arc((15,15,32,32),0,72,fill=red,width=1)
        draw.arc((15,15,32,32),108,180,fill=red,width=1)
        draw.arc((15,15,32,32),200,272,fill=red,width=1)
        draw.arc((15,15,32,32),308,355,fill=red,width=1)
        draw.line((23,12,23,17),fill=red,width=1)
        draw.line((23,30,23,35),fill=red,width=1)
        draw.line((12,23,17,23),fill=red,width=1)
        draw.line((30,23,35,23),fill=red,width=1)
        draw.point((23,23),fill=(255,243,185,255))
    elif laser and phase==0:
        # Muzzle flare. Limited to 24px instead of a massive overlay.
        for radius,c in ((8,(71,24,118,255)),(5,(175,70,225,255)),(2,(255,236,255,255))):
            draw.ellipse((24-radius,24-radius,24+radius,24+radius),outline=c,width=1)
        draw.line((24-ux*10,24-uy*10,24+ux*13,24+uy*13),fill=(255,205,255,255),width=2)
    elif laser and phase==1:
        # Tip 6–8px of bright light with two tiny discharge arcs.
        draw.ellipse((21,21,27,27),fill=(246,169,255,255))
        draw.ellipse((23,23,25,25),fill=(255,248,255,255))
        for sign in (-1,1):
            points=[]
            for t,s in ((-9,9),(-3,6),(2,10)):
                points.append((round(24+ux*t+vx*s*sign),round(24+uy*t+vy*s*sign)))
            draw.line(points,fill=(125,56,191,255),width=1)
    return art


def atlas(laser: bool) -> Image.Image:
    image=Image.new('RGBA',(CELL*6,CELL*8),CLEAR)
    for direction in range(8):
        for phase in range(6):
            tile=sprite(direction,phase,laser)
            image.paste(tile,(phase*CELL,direction*CELL))
    return image


if __name__=='__main__':
    for laser,name in ((False,'armored_mech_warning.png'),(True,'armored_mech_laser.png')):
        a=atlas(laser)
        a.save(ROOT/name,optimize=True)
        print(f'{name}: {a.width}x{a.height}; 6x8 x 48px')
