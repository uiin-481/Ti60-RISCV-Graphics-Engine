"""RGB565软件参考；使用存储分量进行逐层整数混合。"""
from dataclasses import dataclass
from pathlib import Path


def blend565(src: int, dst: int, alpha: int) -> int:
    if not 0 <= alpha <= 255:
        raise ValueError("透明度必须在0到255之间")
    result = 0
    for shift, mask in ((11, 31), (5, 63), (0, 31)):
        s, d = (src >> shift) & mask, (dst >> shift) & mask
        result |= ((s * alpha + d * (255 - alpha) + 127) // 255) << shift
    return result


@dataclass
class Surface:
    memory: bytearray
    width: int
    height: int
    stride: int
    base: int = 0

    def __post_init__(self):
        if min(self.width, self.height, self.stride, self.base) < 0:
            raise ValueError("图面参数不能为负数")
        if (self.base | self.stride) & 1 or self.stride < self.width * 2:
            raise ValueError("RGB565地址及行跨度必须按2字节对齐，且行跨度足够")
        end = self.base
        if self.width and self.height:
            end += (self.height - 1) * self.stride + self.width * 2
        if end > len(self.memory):
            raise ValueError("图面超过已分配内存")

    def get(self, x: int, y: int) -> int:
        if not (0 <= x < self.width and 0 <= y < self.height):
            raise ValueError("像素坐标越界")
        a = self.base + y * self.stride + x * 2
        return self.memory[a] | (self.memory[a + 1] << 8)

    def set(self, x: int, y: int, value: int):
        if not 0 <= value <= 65535:
            raise ValueError("颜色必须是16位RGB565")
        if not (0 <= x < self.width and 0 <= y < self.height):
            raise ValueError("像素坐标越界")
        a = self.base + y * self.stride + x * 2
        self.memory[a:a + 2] = value.to_bytes(2, "little")


def draw(dst: Surface, command: dict, src: Surface | None = None):
    """矩形采用半开区间；源和目标同时裁剪，重叠复制使用源快照。"""
    op = command["op"]
    if op not in ("fill", "copy", "key", "alpha"):
        raise ValueError("未知绘制操作")
    w, h = command["width"], command["height"]
    if not (0 <= w <= 65535 and 0 <= h <= 65535):
        raise ValueError("宽高必须是16位无符号数")
    x, y = command.get("x", 0), command.get("y", 0)
    sx, sy = command.get("src_x", 0), command.get("src_y", 0)
    alpha = command.get("alpha", 255)
    color, key = command.get("color", 0), command.get("key", 0)
    if not 0 <= alpha <= 255 or not 0 <= color <= 65535 or not 0 <= key <= 65535:
        raise ValueError("颜色或透明度超出范围")
    if op != "fill" and src is None:
        raise ValueError("复制类操作需要源图面")
    left, top = max(0, -x), max(0, -y)
    right, bottom = min(w, dst.width - x), min(h, dst.height - y)
    if src is not None and op != "fill":
        left, top = max(left, -sx), max(top, -sy)
        right, bottom = min(right, src.width - sx), min(bottom, src.height - sy)
    pixels = []
    for j in range(top, bottom):
        for i in range(left, right):
            value = color if op == "fill" else src.get(sx + i, sy + j)
            pixels.append((x + i, y + j, value))
    for px, py, value in pixels:
        if (op == "key" or command.get("use_key", False)) and value == key:
            continue
        if op == "alpha":
            value = blend565(value, dst.get(px, py), alpha)
        dst.set(px, py, value)


def write_ppm(surface: Surface, path: Path):
    """输出无第三方依赖的可查看参考图像。"""
    data = bytearray()
    for y in range(surface.height):
        for x in range(surface.width):
            value = surface.get(x, y)
            data.extend((((value >> 11) & 31) * 255 // 31,
                         ((value >> 5) & 63) * 255 // 63,
                         (value & 31) * 255 // 31))
    path.write_bytes(f"P6\n{surface.width} {surface.height}\n255\n".encode() + data)
