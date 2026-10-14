"""将PNG转换为当前主路径的RGB565和颜色键；拒绝隐式丢弃半透明。"""
import argparse
import hashlib
import json
from pathlib import Path
from PIL import Image


def convert(input_path: Path, output_prefix: Path, source: str, key=0xf81f):
    if not 0 <= key <= 65535:
        raise ValueError("颜色键必须是16位值")
    with Image.open(input_path) as image:
        rgba = image.convert("RGBA")
        width, height = rgba.size
        data = bytearray()
        if not 1 <= width <= 65535 or not 1 <= height <= 65535:
            raise ValueError("素材尺寸必须在1..65535范围内")
        stride = (width * 2 + 15) & ~15
        index = 0
        transparent = 0
        for r, g, b, a in rgba.getdata():
            if a not in (0, 255):
                raise ValueError("素材含每像素半透明；当前颜色键格式无法无损表达")
            value = ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)
            if a == 0:
                value = key
                transparent += 1
            elif value == key:
                raise ValueError("不透明像素量化后与颜色键冲突，请明确选择其他颜色键")
            data.extend(value.to_bytes(2, "little"))
            index += 1
            if index % width == 0:
                data.extend(bytes(stride - width * 2))
        data.extend(bytes((-len(data)) % 128))
    metadata = dict(version=2, width=width, height=height, stride=stride,
                    address_alignment=128, allocation_bytes=len(data),
                    format="RGB565_LE_COLOR_KEY", color_key=key,
                    transparent_pixels=transparent, source=source,
                    sha256=hashlib.sha256(data).hexdigest())
    output_prefix.parent.mkdir(parents=True, exist_ok=True)
    output_prefix.with_suffix(".bin").write_bytes(data)
    output_prefix.with_suffix(".json").write_text(json.dumps(metadata, ensure_ascii=False, indent=2), encoding="utf-8")
    return metadata


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("input", type=Path)
    parser.add_argument("output_prefix", type=Path)
    parser.add_argument("--source", required=True, help="原创或授权来源说明")
    parser.add_argument("--key", type=lambda v: int(v, 0), default=0xf81f)
    args = parser.parse_args()
    metadata = convert(args.input, args.output_prefix, args.source, args.key)
    print(json.dumps(metadata, ensure_ascii=False))
