"""共用模板/实例字节编码，块尺寸来自当前spec；运行时构表使用C驱动。"""
import json
import struct
from pathlib import Path

SPEC = json.loads((Path(__file__).resolve().parents[1] / "spec/engine.json").read_text())
ASSET = struct.Struct("<IIHHHBBIIII")
INSTANCE = struct.Struct("<hhHBBII")
HEADER = struct.Struct("<II")
assert (ASSET.size, INSTANCE.size, HEADER.size) == tuple(
    SPEC["layout"][name] for name in ("ASSET_BYTES", "INSTANCE_BYTES", "TILE_HEADER_BYTES"))


def asset_bytes(a):
    return ASSET.pack(a["address"], a["stride"], a["width"], a["height"],
                      a.get("key", 0), a.get("mode", 0), a.get("alpha", 255),
                      a.get("version", 1), 0, 0, 0)


def instance_bytes(i, index):
    return INSTANCE.pack(i["x"], i["y"], i["asset"], i.get("alpha", 255),
                         int("alpha" in i), i.get("draw_order", index), i.get("object_handle", index))


def bins(assets, instances, width, height):
    """离线稳定分桶，不重排Alpha图层。返回(offset,count)和实例索引。"""
    tile = SPEC["layout"]["TILE_SIZE"]
    columns, rows = (width + tile - 1) // tile, (height + tile - 1) // tile
    buckets = [[] for _ in range(columns * rows)]
    previous = -1
    for index, instance in enumerate(instances):
        order = instance.get("draw_order", index)
        if order < previous:
            raise ValueError("实例必须已经按draw_order非递减排列")
        previous = order
        a = assets[instance["asset"]]
        x, y = instance["x"], instance["y"]
        left, top = max(0, x), max(0, y)
        right, bottom = min(width, x + a["width"]), min(height, y + a["height"])
        if right <= left or bottom <= top or (a.get("mode", 0) & 2 and not instance.get("alpha", a.get("alpha", 255))):
            continue
        for ty in range(top // tile, (bottom - 1) // tile + 1):
            for tx in range(left // tile, (right - 1) // tile + 1):
                buckets[ty * columns + tx].append(index)
    headers, references = [], []
    for bucket in buckets:
        headers.append((len(references), len(bucket)))
        references.extend(bucket)
    return headers, references
