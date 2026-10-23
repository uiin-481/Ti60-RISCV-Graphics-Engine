#!/usr/bin/env python3
"""Rebuild editable 640x480 title and 8x4 FX sheet from approved concept art."""
from PIL import Image, ImageDraw
from pathlib import Path
import math
ROOT=Path(__file__).resolve().parents[1]
assets=ROOT/'assets/title'
assets.mkdir(parents=True,exist_ok=True)
src=Image.open(assets/'title_concept_source.png').convert('RGB')
# 16:9 approved composition is preserved, never crop away its text or station.
small=src.resize((640,360),Image.Resampling.LANCZOS)
base=Image.new('RGB',(640,480))
# Calm near-solid border regions extend the color mood of the approved artwork.
d=ImageDraw.Draw(base)
for y in range(60):
    t=y/60
    d.line((0,y,639,y),fill=(int(15+9*t),int(29+9*t),int(48+15*t)))
for y in range(420,480):
    t=(y-420)/60
    d.line((0,y,639,y),fill=(int(32-12*t),int(35-14*t),int(45-13*t)))
base.paste(small,(0,60))
# extend bottom with raised low-value grid/gangway lines; no new prominent elements
for y in range(435,480,14):
    d.line((0,y,639,y),fill=(34,41,51),width=1)
base.save(assets/'starport_title_bg.png',optimize=True)

# 4 independent 24x24 sheets, each 8 frames (horizontal). rows:
# 0 amber pulsing lamp; 1 white star glint; 2 slow blue ambient mote; 3 animated selection arrow.
N=8;S=24
sheet=Image.new('RGBA',(N*S,4*S),(0,0,0,0))

def px(im,x,y,color):
    if 0<=x<S and 0<=y<S:im.putpixel((x,y),color)

for f in range(N):
    # Warm orange beacon: small lens with intermittent bright frames
    lamp=Image.new('RGBA',(S,S),(0,0,0,0))
    mid=(12,12)
    level=(0,1,2,2,3,2,1,0)[f]
    amber=[(132,75,33,255),(218,112,40,255),(244,158,66,255),(255,209,107,255)][level]
    for dy in range(-2,3):
        for dx in range(-3,4):
            if dx*dx + dy*dy<=10:
                px(lamp,12+dx,12+dy,amber if abs(dx)+abs(dy)<4 else (153,72,35,255))
    if level>=2:
        for delta in (-4,4):
            px(lamp,12+delta,12,(199,119,58,255))
            px(lamp,12,12+delta,(199,119,58,255))
    sheet.alpha_composite(lamp,(f*S,0))

    # White/blue atmospheric glint: tiny radiating cross and changing ray lengths
    star=Image.new('RGBA',(S,S),(0,0,0,0))
    arm=(1,2,3,5,3,2,1,0)[f]
    if arm:
        for delta in range(-arm,arm+1):
            color=(181,216,230,255) if delta else (248,244,223,255)
            px(star,12+delta,12,color);px(star,12,12+delta,color)
        px(star,11,11,(130,180,221,255));px(star,13,13,(130,180,221,255))
    sheet.alpha_composite(star,(f*S,S))

    # Dust sparkle: moving dot across small local tile (soft blue 1-2px blocks)
    mote=Image.new('RGBA',(S,S),(0,0,0,0))
    dx=(f*2)%16 +4
    dy=(f*3)%12 +5
    px(mote,dx,dy,(115,184,209,255))
    if f%4 in (1,2):px(mote,dx+1,dy,(191,222,225,255))
    sheet.alpha_composite(mote,(f*S,2*S))

    # Menu cursor: restrained cyan-white pixel art triangular pointer with brightness sweep
    cursor=Image.new('RGBA',(S,S),(0,0,0,0))
    primary=(184,209,216,255) if f in (0,1,6,7) else (226,243,235,255)
    accent=(97,157,184,255)
    offset=1 if f in (2,3,4) else 0
    for ix in range(5):
        half=ix//2+1
        for iy in range(12-half,12+half+1):
            px(cursor,9+ix+offset,iy,primary if ix>1 else accent)
    for ix in range(2):
        px(cursor,8+offset+ix,12,(240,214,149,255))
    sheet.alpha_composite(cursor,(f*S,3*S))
sheet.save(assets/'title_ambient_fx.png',optimize=True)

print("Source PNG -> game title background + 8x4 FX frames complete")
