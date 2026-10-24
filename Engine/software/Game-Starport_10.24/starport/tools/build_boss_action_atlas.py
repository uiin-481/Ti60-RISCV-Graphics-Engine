#!/usr/bin/env python3
"""Build AEGIS-OMEGA 12-band front/rear action atlas, native 96x96 pixels.

Bands 0..5 preserve original front action artwork; 6..11 are authored rear
armor views of the same six actions. Pure RGBA 0/255, never rescaled.
"""
from pathlib import Path
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
source = ROOT / 'assets/boss/aegis_omega_idle_4f.png'
out_file = ROOT / 'assets/boss/aegis_omega_actions_96.png'
S = 96
src = Image.open(source).convert('RGBA')
if src.size != (384, 96):
    raise SystemExit('Expected 4x96 source; got ' + str(src.size))
base = [src.crop((i*S,0,(i+1)*S,S)) for i in range(4)]
frames = (4,6,4,6,3,8)
atlas = Image.new('RGBA', (S*8, S*12))

BLUE=(51,172,255,255); CYAN=(125,240,255,255)
WHITE=(233,252,255,255); ORANGE=(255,116,49,255)
VIOLET=(141,110,244,255); RED=(254,82,65,255)

def ring(img,rad,color,width=1,xy=(48,45)):
    d=ImageDraw.Draw(img)
    for w in range(width):
        rr=rad+w
        d.ellipse((xy[0]-rr,xy[1]-rr,xy[0]+rr,xy[1]+rr),outline=color)

def core(img,r,color,center=(48,45)):
    d=ImageDraw.Draw(img)
    d.ellipse((center[0]-r,center[1]-r,center[0]+r,center[1]+r),fill=color)

def shard(img,x,y,size,color):
    d=ImageDraw.Draw(img)
    d.polygon([(x,y-size),(x+size,y),(x,y+size),(x-size,y)],fill=color)

def frame_at(action,index):
    img = base[index%4].copy()
    d = ImageDraw.Draw(img)
    if action==0: # authored reactor idle, preserved original
        return img
    if action==1: # bloom in middle reactor, cannon tips charge
        t=index+1
        ring(img, 12+t//2, BLUE if t<4 else CYAN, 1)
        core(img, 2+t//2, CYAN if t<=3 else WHITE)
        for x in (18,76):
            d.rectangle((x-3,30-t//2,x+3,33), fill=BLUE if t<4 else WHITE)
            d.rectangle((x-1,29-t//2,x+1,30), fill=CYAN)
        if t>=4:
            for x,y in ((48,17),(48,72),(20,44),(76,44)):
                shard(img,x,y,2,BLUE)
    elif action==2: # flash and cannon recoil (two guns remain aligned)
        t=index
        ring(img,15-t%2,BLUE if t%2 else WHITE)
        core(img,6-t//2,WHITE)
        for x in (18,76):
            d.rectangle((x-5,29-t,x+5,33-t),fill=CYAN)
            d.line((x,24-t,x,29-t),fill=WHITE,width=2)
            shard(img,x,21-t, 3 if t<2 else 2,BLUE)
        d.line((41,69,55,69),fill=ORANGE,width=2)
    elif action==3: # white-blue exposed core and sparks/unstable vents
        t=index
        ring(img, 17+(t%3), VIOLET if t%2 else BLUE)
        core(img, 6+(t%2)*2, WHITE if t%2 else CYAN)
        for x,y in [(25,29),(71,27),(36,69),(64,66)]:
            d.line((x-2,y,x+2,y),fill=ORANGE if t%2 else RED)
        shard(img,37+(t*3)%18,18+(t%3)*3, 2,WHITE if t%2 else CYAN)
        shard(img,72-(t*4)%18,70-(t%2)*4,2,ORANGE)
    elif action==4: # short impact and shield ripple
        t=index
        ring(img,19-t*2, VIOLET, 2)
        core(img,5,WHITE if t==0 else CYAN)
        for x,y in [(25+t*3,30),(71-t*3,29),(48,17+t*3)]:
            shard(img,x,y,2,RED if t==0 else VIOLET)
        if t == 0:
            d.line((28,37,37,31),fill=WHITE,width=2)
    elif action==5: # physically disintegrating silhouette, sparks and fragments
        t=index
        if t==0:
            core(img,9,WHITE)
            ring(img,16,CYAN,2)
        elif t==1:
            ring(img,19,WHITE,2)
            core(img,7,WHITE)
        else:
            # Cut structural pieces deterministically, never clip at frame edge.
            # No dark background: destroyed pixels become transparent.
            alpha=img.getchannel('A')
            ap=alpha.load()
            for y in range(8,86):
                for x in range(5,91):
                    if ap[x,y]>0 and ((x//5+y//7+t*3)%11)<min(10,t*2):
                        ap[x,y]=0
            img.putalpha(alpha)
            if t<6:
                ring(img, 14+t*3, BLUE if t%2 else VIOLET)
                core(img,max(1,8-t), WHITE if t%2 else ORANGE)
            d=ImageDraw.Draw(img)
        for j in range(2+t*2):
            x=12+(j*17+t*13)%72
            y=10+(j*23+t*7)%72
            shard(img,x,y,1+(j%2), (ORANGE,CYAN,VIOLET)[j%3])
    return img

def rear_frame(action, index):
    """True back armor, not a mirrored front with an exposed face/core.

    Reuse the established hull silhouette and guns, conceal the front blue
    reactor using polygonal armor plating, show central rear exhaust vents.
    Slight frame changes retain idle/charge/fire/hurt action readability.
    """
    img = frame_at(action, index)
    if action == 5 and index >= 4:
        return img  # shattered hull is silhouette-neutral
    d = ImageDraw.Draw(img)
    dark=(18,27,48,255); navy=(30,42,69,255)
    steel=(59,76,110,255); edge=(102,125,160,255)
    white=(146,162,191,255); hot=(255,123,58,255)
    cyan=(82,202,255,255)
    # Cover front reactor and ring with stacked rear-plate silhouette.
    # All authored shapes are inside the existing silhouette boundary.
    d.polygon([(38,24),(57,24),(68,33),(70,47),(63,61),(52,66),
               (42,66),(30,60),(25,48),(29,34)], fill=dark)
    d.polygon([(39,27),(56,27),(65,35),(67,47),(60,57),(51,63),
               (42,63),(33,56),(28,46),(31,36)], fill=steel)
    d.polygon([(40,31),(55,31),(61,37),(62,47),(56,55),(48,58),
               (39,55),(34,47),(35,38)], fill=navy)
    # Panel-seam highlights and unmistakable dorsal armor spine.
    d.line([(35,37),(41,30),(54,30),(61,37)],fill=edge,width=2)
    d.line([(33,49),(40,56),(54,56),(64,49)],fill=dark,width=2)
    d.rectangle((45,32,50,39),fill=dark)
    d.rectangle((46,33,49,38),fill=hot if action==3 and index%2 else (220,87,56,255))
    d.polygon([(43,42),(52,42),(56,48),(51,54),(43,54),(39,48)],fill=steel)
    # Paired rear thruster windows (seen from above, not face/eyes).
    phase = index & 1
    port = white if action == 1 and index >= 3 else cyan
    for x in (38,56):
        d.rectangle((x-4,44,x-1,49),fill=dark)
        d.rectangle((x-3,45,x-2,48),fill=port)
        d.rectangle((x-3,50,x-2,51),fill=hot)
    # Lower center back exhaust gradually flares on attack frames.
    d.rectangle((45,57,51,62),fill=dark)
    d.rectangle((47,58,49,61),fill=cyan if action in (1,2,3) else edge)
    if action==1:
        # charging both engines, never falsely reveal the FRONT reactor
        for x in (34,62):
            d.rectangle((x-2,51-(index//2),x+1,54),fill=cyan if index<4 else white)
    elif action==2:
        for x in (33,63):
            d.rectangle((x-1,51-index//2,x+1,54), fill=white)
    elif action==3:
        d.line([(44,30),(51,29)],fill=hot if phase else cyan,width=2)
        d.line([(45,60),(51,60)],fill=white if phase else cyan,width=2)
    elif action==4:
        d.line([(36,40),(40,39)],fill=(255,240,228,255),width=1)
    return img

for row,n in enumerate(frames):
    for i in range(n):
        atlas.alpha_composite(frame_at(row,i),(i*S,row*S))
        atlas.alpha_composite(rear_frame(row,i),(i*S,(row+6)*S))
if not set(atlas.getchannel('A').getdata()) <= {0,255}:
    raise SystemExit('Non-binary alpha in generated atlas')
atlas.save(out_file)
print('Generated',out_file,'size',atlas.size, 'bands',(frames,frames))
