#!/usr/bin/env python3
"""Author reproducible native 96px AEGIS-Ω turn and entrance cinematics.

Atlas: 8 columns x 3 rows; rows front->rear, rear->front, warp entrance.
Pixel-accurate, hard-alpha images; no smoothing and no runtime scaling.
"""
from pathlib import Path
from PIL import Image, ImageDraw
ROOT=Path(__file__).resolve().parents[1]
base=Image.open(ROOT/'assets/boss/aegis_omega_actions_96.png').convert('RGBA')
front=base.crop((0,0,96,96))
rear=base.crop((0,6*96,96,7*96))
atlas=Image.new('RGBA',(8*96,3*96))
blue=(46,175,252,255); bright=(176,248,255,255); orange=(255,116,65,255)

def scaled(src,w,h,dx=0,dy=0):
    w=max(1,int(w));h=max(1,int(h))
    out=Image.new('RGBA',(96,96));body=src.resize((w,h),Image.Resampling.NEAREST)
    out.paste(body,((96-w)//2+dx,(96-h)//2+dy),body)
    return out

# Actual rotating silhouette: armor compresses sideways through the edge-on pose
# then opens with the rear (or front) hull. Each transition is 8 distinct poses.
widths=[96,86,68,40,40,68,86,96]
for row,(begin,end) in enumerate(((front,rear),(rear,front))):
    for step,w in enumerate(widths):
        src=begin if step<4 else end
        frame=scaled(src,w,96)
        d=ImageDraw.Draw(frame)
        if step in (2,3,4,5):
            # Energized stabilizer fins visible while rotating.
            y=28+step%2
            d.line((48-w//2-2,y,48-w//2-2,y+16),fill=blue,width=1)
            d.line((48+w//2+1,y,48+w//2+1,y+16),fill=blue,width=1)
            d.point((48,y-5),fill=orange)
        atlas.paste(frame,(step*96,row*96))

# Entrance sequence: transport glow resolves into an actual 96x96 machine.
# Engine independently moves its world position as these native frames play.
scales=[(38,38),(50,54),(66,71),(76,81),(84,88),(91,93),(96,96),(96,96)]
for step,(w,h) in enumerate(scales):
    frame=scaled(front,w,h)
    d=ImageDraw.Draw(frame)
    spread=max(9,46-step*5)
    if step<6:
        # coherent hard-edged portal reticle, diminishing as the hull arrives
        d.point((48-spread,48),fill=blue)
        d.point((48+spread,48),fill=blue)
        d.point((48,48-spread),fill=bright)
        d.point((48,48+spread),fill=bright)
        if step%2==0:
            d.line((48-spread,48-3,48-spread,48+3),fill=blue,width=1)
            d.line((48+spread,48-3,48+spread,48+3),fill=blue,width=1)
    if step<=5:
        # two short bright thruster trails; never leave the 96px cell
        for x in (37,58):
            sy= min(91,48+h//2+1)
            if sy<94:
                d.line((x,sy,x, min(94,sy+max(1,6-step))),fill=blue,width=1)
    atlas.paste(frame,(step*96,2*96))

path=ROOT/'assets/boss/aegis_omega_cinematics_96.png'
atlas.save(path)
print('Authored',path,atlas.size)
