"""Prevent partial blast/plasma frames and stealth/icon regressions."""
from pathlib import Path
import hashlib
import tempfile
import subprocess
import sys
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]

# These assets are explicitly outside the V7P visual change request. The
# hashes are V7N baseline bytes, not newly generated replacements.
BASELINE = {
    'assets/ui/upgrade_icons.png': 'c6adc4ce3c078e',
    'assets/ui/ui_components.png': 'c70fe77d4fad',
    'assets/enemies/stealth_cloak_in.png': '1fb2140ef7005d',
    'assets/enemies/stealth_cloak_out.png': 'b5998228928046',
    'assets/enemies/stealth_states.png': 'a2f9c8f3cab091',
    'platform/pc/stealth_sprites.h': 'f23455b3f22e',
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
