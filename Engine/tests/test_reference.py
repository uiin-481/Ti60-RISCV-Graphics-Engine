"""检查像素语义、裁剪、重叠与内存保护；不需要开发板。"""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from reference_renderer import Surface, blend565, draw


class ReferenceTests(unittest.TestCase):
    def test_alpha_endpoints_and_known_values(self):
        for s in (0, 0xffff, 0xf800, 0x7e0, 0x1f, 0x1234):
            for d in (0, 0xffff, 0xa55a):
                self.assertEqual(blend565(s, d, 0), d)
                self.assertEqual(blend565(s, d, 255), s)
        self.assertEqual(blend565(0xf800, 0x001f, 128), 0x800f)
        self.assertEqual(blend565(0xffff, 0, 128), 0x8410)

    def test_fill_clipping_and_padding(self):
        m = bytearray([0xa5] * 40)
        dst = Surface(m, 4, 3, 12, 2)
        draw(dst, dict(op="fill", x=-2, y=1, width=5, height=4, color=0x1234))
        expected = bytearray([0xa5] * 40)
        for y in (1, 2):
            expected[2 + y * 12:2 + y * 12 + 6] = b"\x34\x12" * 3
        self.assertEqual(m, expected)

    def test_copy_joint_clipping(self):
        source = Surface(bytearray(12), 3, 2, 6)
        for y in range(2):
            for x in range(3):
                source.set(x, y, 1 + x + 3 * y)
        target = Surface(bytearray(12), 3, 2, 6)
        draw(target, dict(op="copy", x=-1, y=0, width=3, height=2), source)
        self.assertEqual([target.get(x, y) for y in range(2) for x in range(3)],
                         [2, 3, 0, 5, 6, 0])

    def test_overlap_uses_snapshot(self):
        target = Surface(bytearray(b"\x01\x00\x02\x00\x03\x00\x04\x00"), 4, 1, 8)
        draw(target, dict(op="copy", x=1, width=3, height=1), target)
        self.assertEqual([target.get(x, 0) for x in range(4)], [1, 1, 2, 3])

    def test_color_key_precedes_alpha(self):
        target = Surface(bytearray(b"\x00\xf8\x00\xf8"), 2, 1, 4)
        source = Surface(bytearray(b"\x1f\xf8\x1f\x00"), 2, 1, 4)
        draw(target, dict(op="alpha", width=2, height=1, alpha=128,
                          use_key=True, key=0xf81f), source)
        self.assertEqual(target.get(0, 0), 0xf800)
        self.assertEqual(target.get(1, 0), 0x7810)

    def test_layer_order_is_observable(self):
        def compose(colors):
            dst = Surface(bytearray(2), 1, 1, 2)
            for c in colors:
                source = Surface(bytearray(c.to_bytes(2, "little")), 1, 1, 2)
                draw(dst, dict(op="alpha", width=1, height=1, alpha=128), source)
            return dst.get(0, 0)
        self.assertNotEqual(compose([0xf800, 0x001f]), compose([0x001f, 0xf800]))

    def test_invalid_and_empty(self):
        dst = Surface(bytearray(8), 2, 2, 4)
        for w, h in ((0, 2), (2, 0)):
            draw(dst, dict(op="fill", width=w, height=h, color=65535))
        self.assertEqual(dst.memory, bytearray(8))
        with self.assertRaises(ValueError):
            draw(dst, dict(op="fill", width=-1, height=2))
        with self.assertRaises(ValueError):
            Surface(bytearray(8), 2, 2, 3)


if __name__ == "__main__":
    unittest.main(verbosity=2)
