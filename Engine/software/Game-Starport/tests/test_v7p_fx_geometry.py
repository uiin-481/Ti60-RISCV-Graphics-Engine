"""Prevent partial blast/plasma frames and stealth/icon regressions."""
from pathlib import Path
import hashlib
import tempfile
import subprocess
import sys
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]

# UI 已按古蜀迁移更新；隐纹为原生双向图集，固定新图像和头文件哈希。
BASELINE = {
    'assets/ui/upgrade_icons.png': 'c164b526cfd5a7547a76a89bda7aec379905b3088cb3f606c8a62379c642effb',
    'assets/ui/ui_components.png': '57023de57b4cb0e3e12c2e3237eb96756c946b9e696facfce3f156f26e88e01b',
    'assets/enemies/stealth_cloak_in.png': 'ef5441d7708f9a357599a1604941912202d09779aac4344d757646f912990dde',
    'assets/enemies/stealth_cloak_out.png': '518d912dc38c2f99e96791b1a251c9328aa07be249c8d275bd01d616cf5c8bf1',
    'assets/enemies/stealth_states.png': 'e8d119924a9050aa9275817d9105a2459dbf8eca0d3ceb4744656b0edcd65f89',
    'platform/pc/stealth_sprites.h': '051d703695f927ccdcce26343bb77cd6b53caca53d095a15a3240340acb7ae23',
}
for rel, prefix in BASELINE.items():
    assert hashlib.sha256((ROOT/rel).read_bytes()).hexdigest().startswith(prefix), rel

expected={'blast_explosion':(576,96,7), 'plasma_field':(384,64,1)}
for name,(width,side,margin) in expected.items():
    with Image.open(ROOT/f'assets/attack_fx/{name}.png') as img:
        assert img.size==(width,side), (name,img.size)
        rgba=img.convert('RGBA')
        hashes=[]
        for frame in range(6):
            cell=rgba.crop((frame*side,0,(frame+1)*side,side))
            alpha=cell.getchannel('A')
            assert set(alpha.getdata()).issubset({0,255}), (name,frame,'binary alpha')
            box=alpha.getbbox()
            assert box is not None,(name,frame,'empty frame')
            x0,y0,x1,y1=box
            assert min(x0,y0,side-x1,side-y1)>=margin,(name,frame,box)
            assert x1-x0>side//4 and y1-y0>side//4,(name,frame,'half or missing art',box)
            hashes.append(hashlib.sha256(cell.tobytes()).digest())
        assert len(set(hashes))==6,name

c=(ROOT/'src/view/game_view.c').read_text(encoding='utf-8')
assert 'assets.blast_explosion_asset;\n            side = 96u;' in c
assert 'assets.plasma_field_asset;\n            side = 64u;' in c
assert 'assets.stealth_cloak_in_asset;\n            side = 48u;' in c
assert 'assets.stealth_cloak_out_asset;\n            side = 48u;' in c

# Regenerator must produce exactly the checked-in sprite, so a later rebuild
# cannot silently restore the cropped half-explosion.
source=ROOT/'assets/attack_fx/blast_explosion.png'
with tempfile.TemporaryDirectory() as temp:
    out=Path(temp)/'blast_explosion.png'
    result=subprocess.run([sys.executable,str(ROOT/'tools/rebuild_blast_explosion.py'),'--output',str(out)],capture_output=True,text=True)
    assert result.returncode==0,result.stderr
    with Image.open(source) as original, Image.open(out) as rebuilt:
        assert original.size == rebuilt.size
        assert original.convert('RGBA').tobytes() == rebuilt.convert('RGBA').tobytes(), 'blast pixel drift'
print('OK: blast 6x96, plasma 6x64, spider 6x48, unchanged UI/stealth art')
