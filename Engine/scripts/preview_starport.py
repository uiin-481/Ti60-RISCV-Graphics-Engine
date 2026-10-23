"""Convert actual 960x540 RGB565 render/readback files to viewable PNGs."""
import argparse
from pathlib import Path
import struct
from PIL import Image

def convert(source):
    data=source.read_bytes()
    if len(data)!=960*540*2: raise ValueError('Expected a native 960x540 RGB565 frame: '+str(source))
    words=struct.unpack('<518400H',data)
    rgb=bytes(channel for pixel in words for channel in (
        ((pixel>>11)*255+15)//31, (((pixel>>5)&63)*255+31)//63, ((pixel&31)*255+15)//31))
    target=source.with_suffix('.png')
    Image.frombytes('RGB',(960,540),rgb).save(target)
    return target

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('source',type=Path);args=p.parse_args()
    files=sorted(args.source.glob('*.rgb565')) if args.source.is_dir() else [args.source]
    for file in files: print(convert(file))
