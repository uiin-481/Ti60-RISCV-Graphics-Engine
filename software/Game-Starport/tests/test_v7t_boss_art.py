from pathlib import Path
from PIL import Image
import subprocess,sys,tempfile,hashlib
root=Path(__file__).resolve().parents[1]
source=root/'assets/boss/aegis_omega_actions_96.png'
im=Image.open(source).convert('RGBA')
assert im.size==(768,1152)
assert set(im.getchannel('A').getdata())<={0,255}
for band,frames in enumerate((4,6,4,6,3,8)*2):
    for frame in range(frames):
        region=im.crop((frame*96,band*96,(frame+1)*96,(band+1)*96))
        bb=region.getchannel('A').getbbox()
        assert bb and 0<bb[0] and 0<bb[1] and bb[2]<96 and bb[3]<96,(band,frame,bb)
    for blank in range(frames,8):
        region=im.crop((blank*96,band*96,(blank+1)*96,(band+1)*96))
        assert region.getchannel('A').getbbox() is None,(band,blank)
from importlib.util import spec_from_file_location,module_from_spec
spec=spec_from_file_location('rgb565_sprites',str(root/'tools/rgb565_sprites.py'))
import sys
sys.path.insert(0,str(root/'tools'))
from rgb565_sprites import read_sprite
expected=read_sprite(source,(768,1152))
header=(root/'platform/pc/boss_aegis.h').read_text(encoding='ascii')
import re
actual=bytes(int(h,16) for h in re.findall(r'0x([0-9A-F]{2})',header))
assert actual==expected, f'RGB565 mismatch {len(actual)} vs {len(expected)}'
assert hashlib.sha256(source.read_bytes()).hexdigest() in (root/'tools/rgb565_assets.sha256').read_text()
print('AEGIS-OMEGA 12 front/rear action bands and 96px native RGB565/header contract: PASS')
