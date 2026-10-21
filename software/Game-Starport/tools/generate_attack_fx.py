#!/usr/bin/env python3
"""Generate editable pixel-perfect attack PNG sheets and their RGB565 headers.

Requires Pillow: py -m pip install pillow
Run from project root: py tools/generate_attack_fx.py
All artwork is drawn locally by this script (not copied from external packs).
"""
from PIL import Image, ImageDraw
from pathlib import Path
import math

ROOT=Path(__file__).resolve().parents[1]
ASSETS=ROOT/'assets'/'attack_fx'
HEADER=ROOT/'platform'/'pc'/'attack_fx.h'
KEY=0xF81F
INK=(10,25,54,255); DK=(18,58,108,255)
BLUE=(22,115,236,255); CYAN=(33,213,241,255)
ICE=(126,248,250,255); WHITE=(238,254,255,255)
PURPLE=(135,98,239,255); LIGHTPURPLE=(193,167,255,255)
GOLD=(255,191,69,255); DARKGOLD=(229,117,33,255)
TRANSPARENT=(0,0,0,0)


def canvas(s): return Image.new('RGBA',(s,s),TRANSPARENT)

def rect(d, coords, color): d.rectangle(tuple(int(v) for v in coords),fill=color)

def particle(d,x,y,c,scale=1):
    x=int(x);y=int(y);scale=max(1,int(scale))
    d.rectangle((x,y,x+scale-1,y+scale-1),fill=c)

def make_bolt():
    out=[]
    for n in range(6):
        a=canvas(16); d=ImageDraw.Draw(a)
        # Always aims to the right. Trailing streaks pulse and offset frame-to-frame.
        for x,y,w,c in [(2,7+n%2,3,BLUE),(4,8-n%2,4,CYAN),(5,9,2,DK)]:
            d.rectangle((x,y,x+w,y),fill=c)
        d.ellipse((7,5,13,11),fill=BLUE)
        d.ellipse((8,6,12,10),fill=CYAN)
        d.rectangle((10,7,11,8),fill=WHITE)
        if n%2==0: particle(d,3,4,ICE); particle(d,5,12,BLUE)
        else: particle(d,4,11,CYAN); particle(d,7,4,ICE)
        if n in (1,4): particle(d,14,8,ICE)
        out.append(a)
    # 4 rows: right / down / left / up. Six consecutive frames in each row.
    sheet=Image.new('RGBA',(16*6,16*4),TRANSPARENT)
    for i,frame in enumerate(out):
        for direc in range(4):
            # Pillow positive angle rotates counterclockwise. down = -90 deg.
            sprite=frame.rotate(-90*direc,expand=False,resample=Image.Resampling.NEAREST)
            sheet.alpha_composite(sprite,(i*16,direc*16))
    return sheet,16,6,4


def make_drone():
    frames=[]
    for n in range(8):
        a=canvas(24); d=ImageDraw.Draw(a)
        d.ellipse((5,5,18,18),fill=INK)
        d.ellipse((7,7,16,16),fill=PURPLE)
        d.ellipse((8,8,15,15),fill=BLUE)
        d.ellipse((10,9,14,14),fill=CYAN)
        particle(d,11,10,WHITE,2)
        # Four moving arc sections orbiting the orb.
        for j in range(4):
            angle=2*math.pi*(j/4+n/8)
            cx=11.5+9.5*math.cos(angle)
            cy=11.5+9.5*math.sin(angle)
            particle(d,cx,cy,[ICE,BLUE,LIGHTPURPLE,CYAN][j],2)
        # animated electrical discharges
        angle=2*math.pi*(n/8)
        for j in range(2):
            v=angle+math.pi*j+0.3
            x=int(11+7*math.cos(v));y=int(11+7*math.sin(v))
            d.line((x,y,x+int(3*math.cos(v)),y+int(3*math.sin(v))),fill=ICE,width=1)
        frames.append(a)
    return join(frames),24,8,1


def make_impact(kind):
    frames=[];size=24
    for n in range(6):
        im=canvas(size);d=ImageDraw.Draw(im)
        t=n/5
        if kind=='bolt':
            primary=CYAN; secondary=BLUE
        else:
            primary=LIGHTPURPLE;secondary=PURPLE
        r=int(2+9*t)
        if n==0:
            d.ellipse((10,10,13,13),fill=WHITE)
        elif n<5:
            d.ellipse((12-r,12-r,11+r,11+r),outline=primary,width=2 if n<3 else 1)
            if n<3:d.ellipse((10,10,13,13),fill=WHITE)
            for j in range(6):
                theta=math.pi*2*j/6+(.2*n if kind=='drone' else 0)
                x=int(11.5+(r+1)*math.cos(theta));y=int(11.5+(r+1)*math.sin(theta))
                particle(d,x,y,secondary,2 if n<3 else 1)
        else:
            for x,y in [(3,11),(7,3),(18,7),(15,19)]:particle(d,x,y,secondary)
        frames.append(im)
    return join(frames),size,6,1


def make_explosion():
    frames=[];s=32
    for n in range(6):
        im=canvas(s);d=ImageDraw.Draw(im)
        if n<3:
            r=3+n*4
            d.ellipse((16-r,16-r,15+r,15+r),fill=GOLD)
            d.ellipse((16-max(1,r//2),16-max(1,r//2),16+max(1,r//2),16+max(1,r//2)),fill=WHITE)
            for j in range(8):
                theta=math.pi*j/4
                x=16+int((r+2)*math.cos(theta));y=16+int((r+2)*math.sin(theta))
                particle(d,x,y,CYAN,2)
        elif n<5:
            r=9+(n-3)*3
            d.ellipse((16-r,16-r,16+r,16+r),outline=CYAN,width=2)
            d.ellipse((19-r,19-r,13+r,13+r),outline=BLUE,width=1)
            for j in range(7):
                theta=math.pi*2*j/7+n*.2
                x=16+int((r+2)*math.cos(theta));y=16+int((r+2)*math.sin(theta))
                particle(d,x,y,GOLD,1)
        else:
            for x,y in [(4,12),(9,4),(24,8),(13,23),(27,22)]: particle(d,x,y,BLUE)
        frames.append(im)
    return join(frames),32,6,1


def make_wave(size):
    frames=[]
    maxrad=size//2-4
    for n in range(8):
        im=canvas(size);d=ImageDraw.Draw(im)
        cx=cy=size//2
        radius=max(2,round(maxrad*(n+1)/8))
        # Stepped neon sci-fi blast; outer cyan rim, blue interior rim and
        # angular debris leave enough negative space for the background.
        if n==0:
            d.ellipse((cx-4,cy-4,cx+4,cy+4),fill=BLUE)
            d.ellipse((cx-2,cy-2,cx+2,cy+2),fill=WHITE)
            d.line((cx-8,cy,cx+8,cy),fill=CYAN,width=1)
            d.line((cx,cy-8,cx,cy+8),fill=CYAN,width=1)
        elif n<=5:
            main=[WHITE,ICE,CYAN,CYAN,BLUE,BLUE,PURPLE,DK][n]
            shadow=BLUE if n<4 else DK
            d.ellipse((cx-radius-1,cy-radius-1,cx+radius+1,cy+radius+1),outline=shadow,width=2)
            d.ellipse((cx-radius,cy-radius,cx+radius,cy+radius),outline=main,width=2 if n<4 else 1)
            inner=max(1,radius-6)
            if n<=4:
                d.ellipse((cx-inner,cy-inner,cx+inner,cy+inner),outline=CYAN if n<3 else BLUE,width=1)
            for j in range(16):
                theta=math.pi*2*j/16+n*.12
                dist=radius+1+(j%4)*2
                px=cx+int(round(dist*math.cos(theta)))
                py=cy+int(round(dist*math.sin(theta)))
                if j%3 != 1:particle(d,px,py,ICE if n<3 else (CYAN if j%2==0 else BLUE),2 if n<3 else 1)
            if n in (1,2):
                d.line((cx-10,cy,cx+10,cy),fill=ICE,width=1)
                d.line((cx,cy-10,cx,cy+10),fill=ICE,width=1)
        else:
            # Tiny disconnected fragments die away rather than a flat fade.
            for j in range(24):
                if (j+n)%3 != 0:continue
                theta=math.pi*2*j/24+n*.11
                px=cx+int(round(radius*math.cos(theta)))
                py=cy+int(round(radius*math.sin(theta)))
                particle(d,px,py,BLUE if n==6 else DK,2 if n==6 else 1)
        frames.append(im)
    return join(frames),size,8,1


def join(frames):
    sz=frames[0].width
    im=Image.new('RGBA',(len(frames)*sz,sz),TRANSPARENT)
    for j,f in enumerate(frames):im.alpha_composite(f,(j*sz,0))
    return im


def to_rgb565(im):
    out=bytearray()
    for r,g,b,a in im.getdata():
        if a==0: val=KEY
        elif a==255:
            val=((r>>3)<<11)|((g>>2)<<5)|(b>>3)
            if val==KEY:raise ValueError('Palette collides with color key')
        else:raise ValueError('Unexpected alpha')
        out.append(val&255);out.append(val>>8)
    return out


def export():
    ASSETS.mkdir(parents=True,exist_ok=True)
    creations={'bolt':make_bolt(), 'drone':make_drone(),
               'bolt_impact':make_impact('bolt'),'drone_impact':make_impact('drone'),
               'explosion':make_explosion()}
    for size in (48,64,80,96,112):creations[f'wave_{size}']=make_wave(size)
    header=['#ifndef SP_ATTACK_FX_H','#define SP_ATTACK_FX_H','#include <stdint.h>',
      '/* RGB565 little-endian, transparent color key 0xF81F. AUTOGENERATED by tools/generate_attack_fx.py */']
    for name,(img,size,frames,rows) in creations.items():
        img.save(ASSETS/f'{name}.png')
        data=to_rgb565(img)
        nameup=name.upper();var='sp_fx_'+name
        header.append(f'#define SP_FX_{nameup}_SIZE {size}u')
        header.append(f'#define SP_FX_{nameup}_FRAMES {frames}u')
        header.append(f'#define SP_FX_{nameup}_HEIGHT {img.height}u')
        header.append(f'/* Sprite {name}: {img.width}x{img.height} px, {frames} frames, {rows} row(s). */')
        header.append(f'static const uint8_t {var}[{len(data)}] = {{')
        for i in range(0,len(data),32):
            header.append('    '+','.join(f'0x{x:02X}' for x in data[i:i+32])+',')
        header.append('};')
    header.append('#endif')
    HEADER.write_text('\n'.join(header)+'\n',encoding='ascii')
    # Animated preview showing three distinct styles.
    imgs=[]
    for i in range(8):
        backdrop=Image.new('RGB',(576,224),(17,27,48))
        specs=[('bolt',16,6,(110,55),4),('drone',24,8,(294,55),3),('wave_96',96,8,(470,55),1)]
        for name,sz,frames,(cx,cy),zoom in specs:
            src=creations[name][0]
            tile=src.crop(((i%frames)*sz,0,(i%frames+1)*sz,sz)).resize((sz*zoom,sz*zoom),Image.Resampling.NEAREST)
            rgb=Image.new('RGBA',backdrop.size);rgb.alpha_composite(tile,(cx-tile.width//2,cy if name!='wave_96' else 79))
            backdrop=Image.alpha_composite(backdrop.convert('RGBA'),rgb)
        imgs.append(backdrop)
    imgs[0].save(ASSETS/'preview.gif',save_all=True,append_images=imgs[1:],duration=100,loop=0,optimize=False)
    print('Generated',len(creations),'sprite sheets:', ', '.join(creations))
    print('RGB565 header', HEADER, 'bytes', HEADER.stat().st_size)

if __name__=='__main__':export()
