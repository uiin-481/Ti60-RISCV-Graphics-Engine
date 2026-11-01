"""将当前宽屏标题 PNG 无损转换为 RGB565 头文件。"""
import argparse
from pathlib import Path
from rgb565_sprites import read_sprite,c_array,atomic_write_ascii
ROOT=Path(__file__).resolve().parents[1]
def convert(assets_dir,output):
    data=read_sprite(assets_dir/'starport_title_bg.png',(960,540))
    atomic_write_ascii(output,'#pragma once\n#include <stdint.h>\n'+c_array('sp_gushu_title',data)+'\n')
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--assets-dir',type=Path,default=ROOT/'assets/title')
    p.add_argument('--output',type=Path,default=ROOT/'platform/pc/gushu_title.h')
    a=p.parse_args();convert(a.assets_dir,a.output)
if __name__=='__main__':main()
