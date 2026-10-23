#!/usr/bin/env python3
"""Rebuild editable V7 Armored PNG atlases from the original V6D 4-frame art.

Only an offline asset authoring tool: gameplay renders RGB565 sprites, never
procedural lasers. Original 4x8 sheet is preserved as the source input.
"""
from pathlib import Path
from PIL import Image, ImageDraw
import math

ROOT = Path(__file__).resolve().parents[1] / 'assets/enemies'
FRAMES = 8
DIRECTIONS = ((0,-1),(1,-1),(1,0),(1,1),(0,1),(-1,1),(-1,0),(-1,-1))
CELL=96
CLEAR=(0,0,0,0)


def walk():
    source=Image.open(ROOT/'armored_mech_walk_source_4f.png').convert('RGBA')
    assert source.size == (192,384)
    atlas=Image.new('RGBA',(384,384),CLEAR)
    for d in range(8):
        frames=[source.crop((k*48,d*48,(k+1)*48,(d+1)*48)) for k in range(4)]
        for k in range(8):
            if not (k%2):
                piece=frames[k//2].copy()
            else:
                a=frames[k//2]
                b=frames[(k//2+1)%4]
                # Motion in-between: alternate pixels from consecutive poses;
                # draw only opaque pixels, preserving exact 0/255 alpha contract.
                piece=Image.new('RGBA',(48,48),CLEAR)
                ap=a.load(); bp=b.load(); out=piece.load()
                for y in range(48):
                    for x in range(48):
                        # Prefer next pose on articulated lower-body area.
                        use_next = ((x + (y//2) + k) % 4 < (3 if y>=24 else 2))
                        p=bp[x,y] if use_next else ap[x,y]
                        if p[3] == 0:
                            other=ap[x,y] if use_next else bp[x,y]
                            p=other if other[3] == 255 and ((x+y+k)%3==0) else p
                        out[x,y]=(*p[:3],255) if p[3]>=128 else CLEAR
            atlas.alpha_composite(piece,(k*48,d*48))
    atlas.save(ROOT/'armored_mech_idle.png',optimize=True)


def sprite_for(direction,phase,laser):
    ux,uy=DIRECTIONS[direction]
    length=math.hypot(ux,uy)
    ux/=length; uy/=length
    vx,vy=-uy,ux
    img=Image.new('RGBA',(CELL,CELL),CLEAR)
    px=img.load()
    # Beam body and a crisp pixel glow; all nonzero alphas are opaque.
    for y in range(CELL):
        for x in range(CELL):
            rx=x-47.5; ry=y-47.5
            along=rx*ux+ry*uy
            across=abs(rx*vx+ry*vy)
            if abs(along)>47: continue
            if not laser:
                power=[1,2,2,3,4,4][phase]
                width=1.0+power*.27
                if across<width: color=(255,96+power*15,83+power*8,255)
                elif across<width+1.2: color=(157+power*12,18,34,255)
                elif across<width+2.2 and (x+y+phase)%3==0: color=(78,16,30,255)
                else: continue
                if int(along+48)%21 in (0,1) and across<7: color=(255,75,55,255)
            else:
                power=(1,2,4,4,5,1)[phase]
                width=1.3+power*.65
                if across<=1.3: color=(255,235,255,255)
                elif across<=width*.48: color=(248,107+min(power*15,120),255,255)
                elif across<=width: color=(174,53,241,255)
                elif across<=width+2: color=(78,31,156,255)
                elif across<=width+4 and ((x*7+y*5+phase*11)%5==0): color=(68,25,117,255)
                else: continue
                # Larger dynamic sparks at the brightest stage.
                if power>=4 and abs(along)%19<2 and across<width+5: color=(239,92,255,255)
                if phase==5 and ((x*3+y*11)%4 !=0): continue
            px[x,y]=color
    draw=ImageDraw.Draw(img)
    if not laser:
        # Red lock tick, not a giant warning circle on every beam segment.
        if phase>=2:
            r=6
            col=(237,42,45,255) if phase<4 else (255,117,75,255)
            draw.arc((48-r,48-r,48+r,48+r),40,138,fill=col,width=1)
            draw.arc((48-r,48-r,48+r,48+r),220,318,fill=col,width=1)
            draw.line((48+int(vx*9),48+int(vy*9),48+int(vx*13),48+int(vy*13)),fill=col,width=1)
    else:
        if phase>=1:
            col=(255,183,252,255) if phase<5 else (159,83,184,255)
            for i in range(8):
                t=((i*31+direction*17+phase*13)%91)-45
                dist=6+((i*7+phase*5)%7)
                side=-1 if i%2 else 1
                cx=int(48+ux*t+vx*dist*side)
                cy=int(48+uy*t+vy*dist*side)
                if 0<=cx<96 and 0<=cy<96:
                    draw.point((cx,cy),fill=col)
                    if i%3==0 and 0<=cx+1<96: draw.point((cx+1,cy),fill=col)
    return img


def effect_atlas(laser):
    atlas=Image.new('RGBA',(CELL*6,CELL*8),CLEAR)
    for d in range(8):
        for f in range(6): atlas.paste(sprite_for(d,f,laser),(f*CELL,d*CELL))
    atlas.save(ROOT / ('armored_mech_laser.png' if laser else 'armored_mech_warning.png'),optimize=True)


if __name__=='__main__':
    walk()
    print('Regenerated 384x384 walk only. For thin V7C warning/laser, run build_armored_v7c_art.py.')
