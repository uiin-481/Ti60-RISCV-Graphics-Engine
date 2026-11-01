"""验证获准的四层晦蚀源图、实际图集像素、区域边界和压缩预算。"""
from pathlib import Path
from PIL import Image
import hashlib,json,re,sys
root=Path(__file__).resolve().parents[1];sys.path.insert(0,str(root/'tools'))
from build_asset_pack import encode
meta=json.loads((root/'assets/boss/huishi_r4/runtime/manifest.json').read_text())
assert meta['source_frames']==60 and meta['draw_order']==['mist','arcs','body','glow']
assert meta['max_draw_commands']<=6 and len(meta['frames'])==60
compressed=0
for name,layer in meta['layers'].items():
    side=layer['size'][0];source=root/f'assets/boss/huishi_r4/approved/huishi_{name}_{side}_60f.png'
    assert hashlib.sha256(source.read_bytes()).hexdigest()==layer['source_sha256']
    assert Image.open(source).size==(8*side,8*side)
    im=Image.open(root/f'assets/boss/huishi_r4/runtime/{name}_packed.png').convert('RGBA')
    assert im.size==tuple(layer['atlas_size'])
    expected=bytearray()
    for r,g,b,a in im.getdata():
        c=0xf81f if a==0 else ((r>>3)<<11)|((g>>2)<<5)|(b>>3);expected.extend((c&255,c>>8))
    header=(root/f'platform/pc/huishi_r4_{name}.h').read_text()
    actual=bytes(int(x,16) for x in re.findall(r'0x([0-9A-Fa-f]{2})',header))
    assert actual==expected,(name,'header and runtime PNG differ')
    compressed+=len(encode(actual))
for frame in meta['frames']:
    assert sum(count for start,count in frame)<=6
    for li,(start,count) in enumerate(frame):
        w,h=meta['layers'][meta['draw_order'][li]]['atlas_size']
        for sx,sy,rw,rh,dx,dy,alpha in meta['regions'][start:start+count]:
            assert 0<=sx<=sx+rw<=w and 0<=sy<=sy+rh<=h
            assert 0<=alpha<=255
assert compressed<=600*1024,compressed
print(f'Huishi: 4 approved layers, 60 pose bindings, <=6 patches, exact RGB565, {compressed}B compressed PASS')
