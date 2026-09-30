"""从唯一寄存器定义生成RTL和C常量；--check用于检查是否同步。"""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def generate():
    spec = json.loads((ROOT / "spec/engine.json").read_text(encoding="utf-8"))
    constants = {"ENGINE_ID_VALUE": spec["device_id"], "ENGINE_VERSION_VALUE": spec["version"]}
    for group, prefix in (("registers", "REG"), ("ops", "OP"), ("results", "RESULT")):
        constants.update({f"ENGINE_{prefix}_{k}": v for k, v in spec[group].items()})
    sv = ["// 由scripts/generate_interface.py生成，请修改spec/engine.json。", "`ifndef ENGINE_REGS_VH", "`define ENGINE_REGS_VH"]
    c = ["/* 由scripts/generate_interface.py生成，请修改spec/engine.json。 */", "#ifndef ENGINE_REGS_H", "#define ENGINE_REGS_H"]
    for name, value in constants.items():
        sv.append(f"`define {name} 32'h{value:08x}")
        c.append(f"#define {name} 0x{value:08x}u")
    return {ROOT / "rtl/include/engine_regs.vh": "\n".join(sv + ["`endif", ""]),
            ROOT / "software/include/engine_regs.h": "\n".join(c + ["#endif", ""])}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for path, text in generate().items():
        if args.check:
            if not path.exists() or path.read_text(encoding="utf-8") != text:
                raise SystemExit(f"接口文件未同步：{path}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
    print("接口常量检查通过" if args.check else "接口常量已生成")
