"""从唯一寄存器定义生成RTL和C常量；--check用于检查是否同步。"""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def generate_spec(module):
    name = module.upper()
    spec = json.loads((ROOT / f"spec/{module}.json").read_text(encoding="utf-8"))
    constants = {f"{name}_ID_VALUE": spec["device_id"], f"{name}_VERSION_VALUE": spec["version"]}
    if "apb_offset" in spec:
        constants[f"{name}_APB_OFFSET"] = spec["apb_offset"]
    for group, prefix in (("registers", "REG"), ("ops", "OP"), ("results", "RESULT"), ("status", "STATUS"), ("layout", "LAYOUT"), ("asset_modes", "ASSET_MODE"), ("caps", "CAP")):
        constants.update({f"{name}_{prefix}_{k}": v for k, v in spec.get(group, {}).items()})
    sv = [f"// 由scripts/generate_interface.py生成，请修改spec/{module}.json。", f"`ifndef {name}_REGS_VH", f"`define {name}_REGS_VH"]
    c = [f"/* 由scripts/generate_interface.py生成，请修改spec/{module}.json。 */", f"#ifndef {name}_REGS_H", f"#define {name}_REGS_H"]
    for name, value in constants.items():
        sv.append(f"`define {name} 32'h{value:08x}")
        c.append(f"#define {name} 0x{value:08x}u")
    return {ROOT / f"rtl/include/{module}_regs.vh": "\n".join(sv + ["`endif", ""]),
            ROOT / f"software/include/{module}_regs.h": "\n".join(c + ["#endif", ""])}


def generate():
    return {path: text for module in ("engine", "display", "platform") for path, text in generate_spec(module).items()}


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
