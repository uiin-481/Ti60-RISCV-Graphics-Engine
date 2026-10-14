"""选择32/64块构建格式并生成共同常量；不运行编译、仿真或综合。"""
import argparse
import json
from generate_interface import ROOT, generate

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("size", type=int, choices=(32, 64))
    args = parser.parse_args()
    path = ROOT / "spec/engine.json"
    spec = json.loads(path.read_text(encoding="utf-8"))
    spec["layout"]["TILE_SIZE"] = args.size
    path.write_text(json.dumps(spec, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
    for target, content in generate().items():
        target.write_text(content, encoding="utf-8")
    print(f"块尺寸已设为{args.size}；固件、素材包和RTL须使用同一配置重新构建。未运行构建。")
