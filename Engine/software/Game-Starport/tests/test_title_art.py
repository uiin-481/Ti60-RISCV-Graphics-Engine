"""原生标题必须与最终资源逐像素一致，保留获准的主体构图。"""
from pathlib import Path
import sys,re
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'tools'))
from rgb565_sprites import read_sprite
png=ROOT/'assets/title/starport_title_bg.png'
assert Image.open(png).size==(960,540)
assert (ROOT/'assets/source/title_widescreen_concept.png').is_file()
h=(ROOT/'platform/pc/gushu_title.h').read_text(encoding='ascii')
b=bytes(int(x,16) for x in re.findall(r'0x([0-9a-fA-F]{2})',h))
assert b==read_sprite(png,(960,540))
print('GuShu title: approved source, native 960x540, exact RGB565 PASS')
