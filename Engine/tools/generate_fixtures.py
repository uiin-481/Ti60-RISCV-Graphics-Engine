"""固定种子场景与RTL期望内存；不把仿真内存地址用作板级分配。"""
import hashlib
import json
import random
from pathlib import Path
from reference_renderer import Surface, draw, write_ppm

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/fixtures"


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    rng = random.Random(20260920)
    # 顺序：操作、目的地址、宽、高、行跨度、颜色、窗口起点、窗口终点、期望结果。
    cases = [
        (1, 0x100, 1, 1, 2, 0xf800, 0x100, 0xe000, 0),
        (1, 0x10e, 17, 3, 42, 0x07e0, 0x100, 0xe000, 0),
        (1, 0xffe, 270, 2, 550, 0x001f, 0x100, 0xe000, 0),
        (1, 0x1000, 3000, 1, 6000, 0xabcd, 0x100, 0xe000, 0),
        (1, 0x102, 3, 1, 6, 0x1234, 0x102, 0x108, 0),
        # Contiguous rows join across word, burst and 4 KiB boundaries.
        (1, 0xffe, 17, 11, 34, 0x69ac, 0x100, 0xe000, 0),
        (1, 0x102, 3, 7, 6, 0x1234, 0x102, 0x12c, 0),
        (1, 0xffffffff, 0, 4, 1, 1, 0, 0, 0),
        (1, 0xffffffff, 4, 0, 1, 1, 0, 0, 0),
        (99, 0x100, 3, 1, 6, 1, 0x100, 0xe000, 1),
        (1, 0x101, 3, 1, 6, 1, 0x100, 0xe000, 2),
        (1, 0x100, 4, 1, 6, 1, 0x100, 0xe000, 2),
        (1, 0x100, 4, 1, 9, 1, 0x100, 0xe000, 2),
        (1, 0xfe, 2, 1, 4, 1, 0x100, 0xe000, 2),
        (1, 0xdffe, 2, 1, 4, 1, 0x100, 0xe000, 2),
        (1, 0x100, 2, 1, 4, 1, 0, 0, 2),
        (1, 0x100, 65536, 1, 0x20000, 1, 0x100, 0xe000, 2),
        (1, 0x100, 1, 65536, 2, 1, 0x100, 0xe000, 2),
        (1, 0x100, 1, 65535, 0xfffffffe, 1, 0, 0x10000000, 2),
        (1, 0x100, 1, 1, 2, 1, 0, 0x10000001, 2),
        (1, 0x100, 65536, 0, 2, 1, 0x100, 0xe000, 2),
        (1, 0x100, 0, 65536, 2, 1, 0x100, 0xe000, 2),
        (99, 0x100, 0, 0, 2, 1, 0x100, 0xe000, 1),
    ]
    for _ in range(64):
        w, h = rng.randint(1, 700), rng.randint(1, 5)
        stride = 2 * (w + rng.randint(0, 17))
        cases.append((1, 0x100 + 2 * rng.randrange(10000), w, h, stride,
                      rng.randrange(65536), 0x100, 0xe000, 0))
    with (OUT / "cases.txt").open("w", encoding="ascii") as vector_file:
        for index, case in enumerate(cases):
            vector_file.write(" ".join(f"{x:08x}" for x in case) + "\n")
            op, dst, w, h, stride, color, base, limit, result = case
            memory = bytearray([0xa5] * 65536)
            sparse = ["@0000\na5\n"]
            if result == 0 and w and h:
                surface = Surface(memory, w, h, stride, dst)
                draw(surface, dict(op="fill", width=w, height=h, color=color))
                for row in range(h):
                    a = dst + row * stride
                    sparse.append(f"@{a:04x}\n" + " ".join(f"{b:02x}" for b in memory[a:a+w*2]) + "\n")
            (OUT / f"expected_{index}.mem").write_text("".join(sparse), encoding="ascii")
    scene = Surface(bytearray(160 * 96 * 2), 160, 96, 320)
    commands = [dict(op="fill", width=160, height=96, color=0x1082)]
    for _ in range(80):
        commands.append(dict(op="fill", x=rng.randint(-8, 155), y=rng.randint(-8, 90),
                             width=rng.randint(2, 16), height=rng.randint(2, 16),
                             color=rng.randrange(65536)))
    for command in commands:
        draw(scene, command)
    write_ppm(scene, OUT / "reference_scene.ppm")
    (OUT / "reference_scene.json").write_text(json.dumps(commands, indent=2), encoding="utf-8")
    manifest = {"seed": 20260920, "cases": len(cases),
                "scene_sha256": hashlib.sha256(scene.memory).hexdigest()}
    (OUT / "manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    print(f"已生成{len(cases)}个确定性向量和参考图像")


if __name__ == "__main__":
    main()
