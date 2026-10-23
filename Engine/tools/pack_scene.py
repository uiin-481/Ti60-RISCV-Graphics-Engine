"""把场景JSON和convert_asset输出装成可直接加载到DDR的场景包。"""
import argparse
import hashlib
import json
from pathlib import Path
import struct

from scene_format import SPEC, asset_bytes, instance_bytes, bins, HEADER


def number(value):
    return int(value, 0) if isinstance(value, str) else int(value)


def pack(scene_path, output, layout="input"):
    document = json.loads(scene_path.read_text(encoding="utf-8"))
    target = {k: number(v) for k, v in document["target"].items()}
    w, h = target["width"], target["height"]
    if not 1 <= w <= 65535 or not 1 <= h <= 65535:
        raise ValueError("目标宽高必须在1..65535范围内")
    if (target["address"] | target["stride"]) & 15 or target["stride"] < w * 2:
        raise ValueError("目标地址/stride须16字节对齐，stride须容纳一行")
    source_base = number(document["source_base"])
    if source_base < 0 or source_base & 127:
        raise ValueError("source_base须非负且128字节对齐")
    assets, payloads = [], []
    modes = {"copy": 0, "key": 1, "alpha": 2, "key_alpha": 3}
    for entry in document["assets"]:
        path = (scene_path.parent / entry["metadata"]).resolve()
        meta = json.loads(path.read_text(encoding="utf-8"))
        data = path.with_suffix(".bin").read_bytes()
        expected_bytes = (meta["stride"] * meta["height"] + 127) & ~127
        if meta["version"] != 2 or meta["format"] != "RGB565_LE_COLOR_KEY" or \
           meta["stride"] & 15 or meta["stride"] < meta["width"] * 2 or len(data) != expected_bytes or \
           hashlib.sha256(data).hexdigest() != meta["sha256"]:
            raise ValueError(f"素材格式/布局/校验不符：{path}")
        a = dict(address=0, width=meta["width"], height=meta["height"], stride=meta["stride"],
                 key=meta["color_key"], mode=modes[entry.get("mode", "key")],
                 alpha=number(entry.get("alpha", 255)), version=number(entry.get("version", 1)))
        assets.append(a)
        payloads.append(data)
    if len(assets) > 65536:
        raise ValueError("素材ID是16位")
    instances = [{k: number(v) for k, v in i.items()} for i in document["instances"]]
    for i in instances:
        if not 0 <= i["asset"] < len(assets):
            raise ValueError("非法素材ID")
    headers, references = bins(assets, instances, w, h)
    image = bytearray()

    def allocate(data, alignment=16):
        image.extend(bytes((-len(image)) % alignment))
        address = source_base + len(image)
        image.extend(data)
        return address

    asset_table = allocate(bytes(len(assets) * 32))
    instance_table = allocate(b"".join(instance_bytes(i, index) for index, i in enumerate(instances)))
    header_table = allocate(b"".join(HEADER.pack(*header) for header in headers))
    ref_table = allocate(b"".join(struct.pack("<I", index) for index in references))
    uses = [0] * len(assets)
    for instance in instances:
        uses[instance["asset"]] += 1
    order = list(range(len(assets)))
    if layout == "hot-first":
        order.sort(key=lambda index: (-uses[index], index))
    elif layout != "input":
        raise ValueError("布局须为input或hot-first")
    hot_base = hot_limit = 0
    hot_open = layout == "hot-first"
    for index in order:
        a, data = assets[index], payloads[index]
        a["address"] = allocate(data, 128)
        if hot_open:
            if not hot_base:
                hot_base = a["address"]
                hot_limit = hot_base
            if uses[index] and a["address"]+len(data)-hot_base <= 32768:
                hot_limit = a["address"]+len(data)
            else:
                hot_open = False
    image.extend(bytes((-len(image)) % 128))
    image[:len(assets) * 32] = b"".join(map(asset_bytes, assets))
    source_limit = source_base + len(image)
    target_limit = target["address"] + (h - 1) * target["stride"] + ((w * 2 + 15) & ~15)
    if source_limit > 0x10000000 or target["address"] < 0 or target_limit > 0x10000000 or \
       (source_limit > target["address"] and source_base < target_limit):
        raise ValueError("场景包与目标重叠或超出DDR地址空间")
    background = number(document.get("background", 0))
    if not 0 <= background <= 65535:
        raise ValueError("背景色必须是RGB565")
    manifest = dict(engine_version=SPEC["version"], source_base=source_base, source_limit=source_limit,
                    tile_size=SPEC["layout"]["TILE_SIZE"], layout=layout,
                    hot_range=[hot_base,hot_limit] if hot_limit>hot_base else [0,0],
                    target_limit=target_limit, allocation_bytes=len(image), sha256=hashlib.sha256(image).hexdigest(),
                    scene=dict(target=target, assets=asset_table, asset_count=len(assets),
                               instances=instance_table, instance_count=len(instances),
                               tile_headers=header_table, tile_refs=ref_table, ref_count=len(references),
                               background=background, tiled=1, preserve=0))
    output.parent.mkdir(parents=True, exist_ok=True)
    output.with_suffix(".bin").write_bytes(image)
    output.with_suffix(".json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    return manifest


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("scene", type=Path)
    parser.add_argument("output_prefix", type=Path)
    parser.add_argument("--layout", choices=("input", "hot-first"), default="input")
    args = parser.parse_args()
    print(json.dumps(pack(args.scene, args.output_prefix, args.layout), ensure_ascii=False))
