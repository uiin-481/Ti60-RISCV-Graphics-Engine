"""检查素材量化、透明色碰撞及不支持格式的显式拒绝。"""
from pathlib import Path
import sys
import tempfile
import unittest
from PIL import Image

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from convert_asset import convert


class AssetTests(unittest.TestCase):
    def run_conversion(self, pixels):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory)
            image = Image.new("RGBA", (len(pixels), 1))
            image.putdata(pixels)
            image.save(path / "input.png")
            meta = convert(path / "input.png", path / "asset", "程序生成测试素材")
            return meta, (path / "asset.bin").read_bytes()

    def test_quantization_and_transparency(self):
        meta, data = self.run_conversion([(255, 0, 0, 255), (0, 255, 0, 255), (0, 0, 0, 0)])
        self.assertEqual(data, bytes.fromhex("00f8e0071ff8"))
        self.assertEqual(meta["transparent_pixels"], 1)

    def test_reject_fractional_alpha(self):
        with self.assertRaises(ValueError):
            self.run_conversion([(255, 0, 0, 128)])

    def test_reject_key_collision(self):
        with self.assertRaises(ValueError):
            self.run_conversion([(255, 0, 255, 255)])
