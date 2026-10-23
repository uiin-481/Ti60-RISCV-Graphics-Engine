#!/usr/bin/env python3
"""Regenerate embedded stealth enemy sprite sheets from editable RGBA PNGs."""
from pathlib import Path
import argparse
from rgb565_sprites import read_sprite, c_array, atomic_write_ascii, SpriteError
ROOT = Path(__file__).resolve().parents[1]
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--assets-dir',type=Path,default=ROOT/'assets/enemies')
    p.add_argument('--output',type=Path,default=ROOT/'platform/pc/stealth_sprites.h')
    a=p.parse_args()
    try:
        lines=['#ifndef SP_STEALTH_SPRITES_H','#define SP_STEALTH_SPRITES_H','#include <stdint.h>']
        specs=(
            ('stealth_walk',(160,40)),
            ('stealth_states',(160,120)),
            ('stealth_cloak_in',(288,48)),
            ('stealth_cloak_out',(288,48)),
        )
        for name,size in specs:
            lines.append(c_array('sp_'+name, read_sprite(a.assets_dir/(name+'.png'),size)))
        lines.append('#endif')
        atomic_write_ascii(a.output,'\n'.join(lines)+'\n')
        print('Stealth sprites embedded:',a.output)
    except (SpriteError,OSError) as e:
        print(e)
        return 1
    return 0
if __name__=='__main__': raise SystemExit(main())
