"""C两遍构表 + 实际硬件输入；黄金图像只使用原有逐像素参考。"""
import ctypes as ct
import json
import random
from pathlib import Path
import struct
import subprocess
import sys

from reference_renderer import Surface, draw, write_ppm
from scene_format import asset_bytes, instance_bytes, bins, HEADER, SPEC

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/scene_fixtures"
TILE = SPEC['layout']['TILE_SIZE']
WIDTH, HEIGHT, TARGET = 2*TILE+3, TILE+5, 0x10000
STRIDE = (WIDTH*2+15)&~15
NTILES = ((WIDTH+TILE-1)//TILE)*((HEIGHT+TILE-1)//TILE)
MEMORY_BYTES = (TARGET+HEIGHT*STRIDE+4095)&~4095


def native_builder():
    dll = OUT / "scene_bins.dll"
    subprocess.run(["gcc", "-std=c11", "-O2", "-Wall", "-Wextra", "-Werror", "-shared",
                    "-I", str(ROOT / "software/include"), str(ROOT / "software/drivers/scene_bins.c"),
                    "-o", str(dll)], check=True, capture_output=True)
    fn = ct.CDLL(str(dll)).engine_build_tiles
    fn.argtypes = [ct.c_void_p, ct.c_uint32, ct.c_void_p, ct.c_uint32,
                   ct.c_uint32, ct.c_uint32, ct.c_void_p, ct.c_uint32,
                   ct.c_void_p, ct.c_uint32, ct.c_void_p, ct.c_uint32, ct.c_void_p, ct.c_void_p, ct.c_void_p, ct.c_void_p]
    fn.restype = ct.c_int
    return fn


def c_bins(fn, assets, instances, capacity=512, width=WIDTH, height=HEIGHT,
           scratch_short=0, progress=None):
    ntiles = ((width+TILE-1)//TILE)*((height+TILE-1)//TILE)
    a = ct.create_string_buffer(b"".join(map(asset_bytes, assets)))
    i = ct.create_string_buffer(b"".join(instance_bytes(v, k) for k, v in enumerate(instances)))
    tiles = (ct.c_uint32 * (ntiles*2))()
    refs = (ct.c_uint32 * (capacity + 2))(*([0xDEADBEEF] * (capacity + 2)))
    scratch = (ct.c_uint32 * (ntiles+2*len(instances)+2))()
    scratch[-2] = scratch[-1] = 0xDEADBEEF
    n = ct.c_uint32(0xFFFF)
    work = ct.c_uint32(0xFFFF)
    status = fn(a, len(assets), i, len(instances), width, height, tiles, ntiles,
                refs, capacity, scratch, len(scratch)-2-scratch_short, ct.byref(n), ct.byref(work), progress, None)
    if status==0:
        expected=width*height
        for instance in instances:
            asset=assets[instance['asset']]
            x,y=instance['x'],instance['y']
            expected+=max(0,min(width,x+asset['width'])-max(0,x))*max(0,min(height,y+asset['height'])-max(0,y))
        assert work.value==min(0xffffffff,expected)
    assert refs[capacity] == refs[capacity + 1] == 0xDEADBEEF
    assert scratch[-2] == scratch[-1] == 0xDEADBEEF
    return status, n.value, bytes(tiles), list(refs)[:n.value] if n.value <= capacity else []


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT/'scene_config.vh').write_text('\n'.join(f'localparam {k}={v};' for k,v in
        dict(WIDTH=WIDTH,HEIGHT=HEIGHT,STRIDE=STRIDE,TARGET=TARGET,
             TARGET_LIMIT=TARGET+HEIGHT*STRIDE,MEMORY_BYTES=MEMORY_BYTES).items())+'\n')
    fn = native_builder()
    assets = []
    address = 0x4000
    for k, (w, h, mode, alpha) in enumerate([(2*TILE+7, TILE+3, 2, 151), (17, 9, 1, 255), (9, 13, 3, 91), (5, 3, 0, 255)]):
        stride = (w * 2 + 15) & ~15
        assets.append(dict(address=address, stride=stride, width=w, height=h, mode=mode, alpha=alpha, key=0xf81f, version=1))
        address += (stride * h + 127) & ~127
    instances = [dict(x=-2, y=1, asset=0), dict(x=3, y=-2, asset=1), dict(x=15, y=7, asset=2),
                 dict(x=16, y=7, asset=2, alpha=213), dict(x=63, y=33, asset=3), dict(x=32, y=30, asset=1),
                 dict(x=31, y=0, asset=2, alpha=255), dict(x=-32768, y=0, asset=0),
                 dict(x=66, y=36, asset=3), dict(x=11, y=5, asset=2, alpha=0),
                 dict(x=32, y=32, asset=3), dict(x=32767, y=32767, asset=1)]
    status, nrefs, ch, cr = c_bins(fn, assets, instances)
    ph, pr = bins(assets, instances, WIDTH, HEIGHT)
    assert status == 0 and ch == b"".join(HEADER.pack(*h) for h in ph) and cr == pr
    assert sum(0 in cr[h[0]:h[0]+h[1]] for h in ph) == 6  # crosses more than four tiles
    assert c_bins(fn, assets, instances, 1)[:2] == (-4, 0)
    unordered = [dict(v) for v in instances]
    unordered[0]["draw_order"] = 100
    assert c_bins(fn, assets, unordered)[0] == -2
    assert c_bins(fn, assets, instances, scratch_short=1)[:2] == (-2, 0)
    # Budget area includes alpha-zero sprites and saturates rather than wrapping.
    transparent=[dict(assets[0],width=1280,height=720,stride=2560,mode=2,alpha=0)]
    assert c_bins(fn,transparent,[dict(x=0,y=0,asset=0) for _ in range(5000)],
                  capacity=0,width=1280,height=720)[:2]==(0,0)
    # Independent bucket-list oracle: clipping, equal-order stability, empty
    # scenes, zero alpha, dense overlap and native-resolution object counts.
    rng = random.Random(0x100060)
    progress_calls = []
    callback = ct.CFUNCTYPE(None, ct.c_void_p)(lambda context: progress_calls.append(1))
    randomized_cases = 0
    for w, h in [(1, 1), (31, 33), (67, 37), (1280, 720)]:
        for count in [0, 1, 31, 32, 33, 1000, 2048]:
            sample = [dict(x=rng.randint(-80, w+80), y=rng.randint(-40, h+40),
                           asset=rng.randrange(len(assets)), draw_order=k//3,
                           alpha=rng.choice([0, 1, 128, 255])) for k in range(count)]
            hh, rr = bins(assets, sample, w, h)
            expected = (0, len(rr), b''.join(HEADER.pack(*entry) for entry in hh), rr)
            assert c_bins(fn, assets, sample, len(rr), w, h) == expected
            assert c_bins(fn, assets, sample, len(rr), w, h, progress=callback) == expected
            randomized_cases += 1
    assert progress_calls
    configs = [("direct_disabled", 5, 4), ("direct_cold", 5, 5), ("direct_hot", 5, 1),
               ("tiled_cold", 6, 7), ("tiled_hot", 6, 3), ("new_version", 6, 3),
               ("new_format", 6, 3), ("empty_frame", 6, 3), ("overflow_direct", 5, 3), ("preserve_segment", 6, 3),
               ("preserve_empty", 6, 3)]
    cases = []
    for case, (name, op, cache) in enumerate(configs):
        aa = [dict(a) for a in assets]
        ii = [] if name in ("empty_frame", "preserve_empty") else instances
        if case >= 5:
            aa[0]["version"] = 2
        if case >= 6:
            aa[0]["mode"] = 3
        memory = bytearray([0xa5]) * MEMORY_BYTES
        for k, a in enumerate(aa):
            for y in range(a["height"]):
                for x in range(a["width"]):
                    value = 0xf81f if (x + y + k) % 5 == 0 or (a['mode'] & 1 and y % 3 == 0) else (((x*3+k+(9 if case>=5 and k==0 else 0))&31)<<11 | ((y*7+x)&63)<<5 | ((x+y*3)&31))
                    struct.pack_into("<H", memory, a["address"] + y*a["stride"] + x*2, value)
        status, n, hh, rr = c_bins(fn, aa, ii)
        assert status == 0
        memory[0x1000:0x1080] = b"".join(map(asset_bytes, aa))
        encoded_instances = b"".join(instance_bytes(v,k) for k,v in enumerate(ii))
        memory[0x1100:0x1100+len(encoded_instances)] = encoded_instances
        memory[0x1200:0x1200+len(hh)] = hh
        encoded_refs = b"".join(struct.pack("<I",v) for v in rr)
        memory[0x1300:0x1300+len(encoded_refs)] = encoded_refs
        if name.startswith("preserve_"):
            for y in range(HEIGHT):
                for x in range(WIDTH):
                    struct.pack_into("<H", memory, TARGET+y*STRIDE+x*2, ((x*3+y*5)&65535))
        expected = bytearray(memory)
        dst = Surface(expected, WIDTH, HEIGHT, STRIDE, TARGET)
        if not name.startswith("preserve_"):
            draw(dst, dict(op="fill", width=WIDTH, height=HEIGHT, color=0x0841))
        for i in ii:
            a = aa[i["asset"]]
            mode = a["mode"]
            draw(dst, dict(op=("copy", "key", "alpha", "alpha")[mode], x=i["x"], y=i["y"],
                           width=a["width"], height=a["height"], key=a["key"], use_key=mode==3,
                           alpha=i.get("alpha",a["alpha"])), Surface(expected,a["width"],a["height"],a["stride"],a["address"]))
        (OUT/f"initial_{case}.mem").write_text("\n".join(f"{v:02x}" for v in memory))
        (OUT/f"expected_{case}.mem").write_text("\n".join(f"{v:02x}" for v in expected))
        (OUT/f"frame_{case}.bin").write_bytes(expected[TARGET:TARGET+HEIGHT*STRIDE])
        write_ppm(dst, OUT/f"frame_{case}.ppm")
        cases.append(dict(name=name, op=op, cache=cache, count=len(ii), references=n, flags=int(name.startswith("preserve_"))))
    (OUT/"cases.txt").write_text("\n".join(f'{c["op"]:x} {c["cache"]:x} {c["count"]:x} {c["references"]:x} {c["flags"]:x}' for c in cases))
    (OUT/"manifest.json").write_text(json.dumps(dict(cases=cases, c_builder="PASS",
        randomized_builder_cases=randomized_cases, progress_calls=len(progress_calls),
        width=WIDTH,height=HEIGHT,stride=STRIDE),indent=2))
    print(f"C构表/溢出/顺序检查通过，已生成{len(cases)}个端到端场景")


if __name__ == "__main__":
    main()
