#!/usr/bin/env python3
"""V7C narrow ray asset checks: transparency, cropping, directions, density.

Tests art itself, not just ctest of the converter. No real-time clock assertions.
"""
from pathlib import Path
import math
import unittest
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
CELL=48
DIRECTIONS=((0,-1),(1,-1),(1,0),(1,1),(0,1),(-1,1),(-1,0),(-1,-1))

class ArmoredArtContract(unittest.TestCase):
    def test_atlases_are_thin_binary_and_replayable(self):
        for name, upper_density in (('warning',0.14),('laser',0.17)):
            path=ROOT/'assets/enemies'/f'armored_mech_{name}.png'
            with Image.open(path) as file:
                art=file.convert('RGBA')
            self.assertEqual(art.size,(288,384))
            alpha=art.getchannel('A')
            self.assertEqual(set(alpha.getdata()), {0,255})
            nonzero=sum(v==255 for v in alpha.getdata())
            self.assertLess(nonzero/(288*384),upper_density)
            self.assertGreater(nonzero,350)
            frames=[]
            for direction in range(8):
                per_dir=[]
                for frame in range(6):
                    cell=art.crop((frame*CELL,direction*CELL,(frame+1)*CELL,(direction+1)*CELL))
                    per_dir.append(cell.tobytes())
                    # Keyed RGB565 can't represent opaque FF00FF (or neighbor colors
                    # rounding to it). The converter independently checks this.
                    for r,g,b,a in cell.getdata():
                        if a:
                            rgb=((r>>3)<<11)|((g>>2)<<5)|(b>>3)
                            self.assertNotEqual(rgb,0xf81f)
                    # Source crop contract for 10 repeated body pieces.
                    if name=='warning' and frame == 4:
                        continue # full-width tip reticle
                    if name=='laser' and frame in (0,1):
                        continue # full-width endcaps
                    if direction in (0,4):
                        self.assertIsNone(cell.crop((0,0,16,48)).getchannel('A').getbbox())
                        self.assertIsNone(cell.crop((32,0,48,48)).getchannel('A').getbbox())
                    if direction in (2,6):
                        self.assertIsNone(cell.crop((0,0,48,16)).getchannel('A').getbbox())
                        self.assertIsNone(cell.crop((0,32,48,48)).getchannel('A').getbbox())
                frames.extend(per_dir)
                self.assertGreaterEqual(len(set(per_dir)),4)
            self.assertEqual(len(frames),48)

    def test_segment_directions_follow_gameplay_ray(self):
        # For each direction, verify that an active body has dense core pixels
        # near +/- 19px along the correct quantized direction. This catches
        # accidental diagonal reflections and mismatched atlas rows.
        laser=Image.open(ROOT/'assets/enemies/armored_mech_laser.png').convert('RGBA')
        for direction, (dx,dy) in enumerate(DIRECTIONS):
            norm=math.hypot(dx,dy)
            dx,dy=dx/norm,dy/norm
            cell=laser.crop((2*CELL,direction*CELL,3*CELL,(direction+1)*CELL))
            p=cell.load()
            for sign in (-1,1):
                cx=23.5+dx*18*sign
                cy=23.5+dy*18*sign
                near=sum(p[x,y][3]>0 for y in range(max(0,int(cy)-2),min(48,int(cy)+3))
                         for x in range(max(0,int(cx)-2),min(48,int(cx)+3)))
                self.assertGreater(near,0, f'laser dir={direction}, sign={sign} not aligned')

if __name__=='__main__':
    unittest.main(verbosity=2)
