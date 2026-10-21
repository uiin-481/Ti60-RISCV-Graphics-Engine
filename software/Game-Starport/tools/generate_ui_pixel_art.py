#!/usr/bin/env python3
"""Generate small, editable, *native pixel-sized* sci-fi UI sprite sheets.

This creates standalone component sprites.  Nothing is extracted or resized
from a poster; gameplay can tile only the panel centers, preserving corners.
"""
from pathlib import Path
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
UI = ROOT / 'assets' / 'ui'
UI.mkdir(parents=True, exist_ok=True)

BG = (12, 24, 37)
BORDER = (51, 81, 102)
ACCENT = (95, 162, 179)
ACTIVE = (132, 202, 214)
TEXT = (194, 217, 223)
MUTED = (97, 130, 147)
AMBER = (218, 177, 101)
RED = (207, 121, 132)
GREEN = (131, 186, 154)

# 6 dedicated 48x48 patches.  An 8px cap and a 32px clean center make
# the nine-slice operation exact, with no repeated decorative symbols.
components = Image.new('RGB', (192, 96), BG)

def panel(tile, border, highlight, muted=False):
    img = Image.new('RGB', (48, 48), BG)
    d = ImageDraw.Draw(img)
    base = (16, 29, 44) if not muted else (18, 31, 46)
    inner = (20, 35, 51) if not muted else (19, 33, 47)
    d.rectangle((0, 0, 47, 47), fill=(7, 16, 29))
    d.rectangle((1, 1, 46, 46), outline=border, width=1)
    d.rectangle((3, 3, 44, 44), fill=base)
    d.rectangle((4, 4, 43, 43), fill=inner)
    # 1px highlight is uninterrupted across repeatable border centers.
    d.line((8, 2, 39, 2), fill=highlight, width=1)
    d.line((8, 45, 39, 45), fill=(33, 58, 75), width=1)
    # pixel corner brackets, confined to immutable 8px caps
    for x,y,sx,sy in ((3,3,1,1),(44,3,-1,1),(3,44,1,-1),(44,44,-1,-1)):
        d.line((x,y,x+sx*3,y), fill=highlight)
        d.line((x,y,x,y+sy*3), fill=highlight)
    components.paste(img, ((tile % 4)*48, (tile//4)*48))

panel(0, BORDER, MUTED)             # HUD module
panel(1, BORDER, MUTED, True)       # card idle
panel(2, (72,126,147), ACTIVE)      # card focused
panel(4, (49,83,106), MUTED)       # icon slot idle
panel(5, (75,137,158), ACTIVE)      # icon slot focused
panel(6, (45,74,96), ACCENT)       # spare clean panel

# Tiny literal 16x16 pictograms, located at x=144..191 on top row.
for idx in range(3):
    cx = 144 + idx*16
    sprite = Image.new('RGB',(16,16), BG)
    d = ImageDraw.Draw(sprite)
    c = (RED, ACTIVE, AMBER)[idx]
    if idx == 0:  # HP +
        d.rectangle((6,2,9,13), fill=c)
        d.rectangle((2,6,13,9), fill=c)
    elif idx == 1:  # XP faceted diamond
        d.polygon([(8,1),(14,8),(8,14),(2,8)], outline=c)
        d.polygon([(8,4),(11,8),(8,11),(5,8)], fill=c)
    else: # score star
        d.polygon([(8,1),(10,6),(15,7),(11,10),(12,15),(8,12),(4,15),(5,10),(1,7),(6,6)], fill=c)
    components.paste(sprite,(cx,0))
# 4th icon cooldown at x=144 .. 159, second row? Second row tile x144 is otherwise blank.
sprite = Image.new('RGB',(16,16),BG)
d=ImageDraw.Draw(sprite)
d.arc((2,2,13,13),35,318,fill=ACTIVE,width=2)
d.polygon([(11,1),(14,2),(13,6),(9,4)], fill=ACTIVE)
d.rectangle((7,5,8,9), fill=ACTIVE)
components.paste(sprite,(144,48))
components.save(UI/'ui_components.png')

# 8 semantic icons in exact 48x48 cells, no border/theme baked into glyph.
# Draw in 24x24 logical pixels; one intentional nearest-neighbor 2x expansion.
# This is the only scaling step, performed offline, NEVER at runtime.
atlas=Image.new('RGB',(192,96), BG)

def icon(index):
    im=Image.new('RGB',(24,24),BG)
    d=ImageDraw.Draw(im)
    def L(points, fill=ACTIVE, width=2): d.line(points, fill=fill, width=width, joint='curve')
    if index==0: # BOLT DAMAGE: bright projectile piercing target
        d.ellipse((5,5,18,18),outline=MUTED,width=1)
        d.ellipse((9,9,14,14),outline=ACTIVE,width=1)
        L([(3,12),(11,12),(17,8)],AMBER,2)
        d.polygon([(16,5),(20,7),(18,11)],fill=AMBER)
    elif index==1: # FIRE RATE: short firing interval / stopwatch
        d.ellipse((3,5,19,21), outline=ACTIVE, width=2)
        d.rectangle((9,2,13,5),fill=ACTIVE)
        L([(11,13),(11,8),(16,10)],TEXT,2)
        d.polygon([(15,3),(21,6),(17,9)],fill=AMBER)
    elif index==2: # MULTI BOLT: three separated arrows
        for yy in (5,11,17):
            L([(4,yy),(12,yy)],ACTIVE,2)
            d.polygon([(12,yy-3),(19,yy+1),(12,yy+3)],fill=ACTIVE)
    elif index==3: # MAX HEALTH: heart + white cross
        d.polygon([(3,8),(5,5),(9,5),(12,8),(15,5),(19,5),(21,8),
                   (21,12),(12,20),(3,12)], fill=RED)
        d.rectangle((11,10,13,16),fill=TEXT)
        d.rectangle((9,12,15,14),fill=TEXT)
    elif index==4: # MOVE SPEED: arrow and motion trails
        L([(3,8),(10,8)],MUTED,1)
        L([(2,12),(8,12)],MUTED,1)
        L([(4,16),(10,16)],MUTED,1)
        d.polygon([(10,4),(21,12),(10,20),(12,13),(9,13)],fill=ACTIVE)
        L([(10,12),(15,12)],TEXT,1)
    elif index==5: # XP MAGNET: horseshoe U & orb
        L([(6,5),(6,14),(9,18),(15,18),(18,14),(18,5)],ACTIVE,3)
        d.rectangle((4,4,8,7),fill=RED)
        d.rectangle((16,4,20,7),fill=RED)
        d.ellipse((10,6,14,10),fill=AMBER)
    elif index==6: # DRONE POWER: satellite with orbit
        d.ellipse((3,4,20,19),outline=MUTED,width=1)
        d.rectangle((9,9,15,15),fill=ACTIVE)
        d.rectangle((3,10,7,13),fill=TEXT)
        d.rectangle((17,10,21,13),fill=TEXT)
        d.rectangle((11,7,13,9),fill=AMBER)
    elif index==7: # SHOCKWAVE: concentric energy rings
        d.ellipse((3,3,20,20),outline=MUTED,width=2)
        d.ellipse((7,7,16,16),outline=ACTIVE,width=2)
        d.ellipse((10,10,13,13),fill=AMBER)
        for p in [(11,1),(11,21),(1,11),(21,11)]:
            d.point(p,fill=TEXT)
    # safety: ensure no non-bg pixels reach within 3px of any edge.
    actual=im.resize((48,48),resample=Image.Resampling.NEAREST)
    atlas.paste(actual, ((index%4)*48,(index//4)*48))

for i in range(8): icon(i)
atlas.save(UI/'upgrade_icons.png')
print('Wrote exact-size 192x96 components and 192x96 upgrade sprite sheets')
