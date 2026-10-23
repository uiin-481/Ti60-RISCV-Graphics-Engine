"""综合正式SoC/DDR连接；不生成接口层、布局布线或可烧录位流。"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import time
import xml.etree.ElementTree as ET

from build_board_reference import REFERENCE, PROJECT, tool_environment

ROOT = Path(__file__).resolve().parents[1]
NS = "http://www.efinixinc.com/enf_proj"
HDMI_REFERENCE = ROOT.parent / "Ti60F225_DemoBoard_v4/03_hdmi_tx_demo/hdmi_tx_demo_v2"
HDMI_SOURCES = [HDMI_REFERENCE / "rtl/hdmi_src/dvi_tx" / name for name in ("encode.v", "dvi_encoder.v")]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--efinity", type=Path)
    parser.add_argument("--prepare-only", action="store_true", help="仅生成独立系统源工程，不启动综合")
    args = parser.parse_args()
    if not args.prepare_only and args.efinity is None:
        parser.error("综合需要 --efinity；只整理工程请使用 --prepare-only")
    home = args.efinity.resolve() if args.efinity else None
    output = ROOT / ("build/system_source" if args.prepare_only else "build/system_synthesis")
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status":"RUNNING"}', encoding="utf-8")
    # 使用同一Sapphire IP的综合网表和原厂引导ROM；CPU仿真选择其ModelSim网表。
    cpu_dir = ROOT / "vendor/cpu"
    vendor = [cpu_dir / "EfxSapphireSoc.v", *sorted((cpu_dir/"source_efinity").glob("*.v"))]
    reference_tree = ET.parse(REFERENCE / PROJECT / "ddr_demo_ti60.xml")
    for node in reference_tree.findall(f".//{{{NS}}}design_file"):
        path = (REFERENCE / PROJECT / node.get("name")).resolve()
        if path.name == "lb2_axi_clk.v":
            continue  # The current implementation is selected from rtl/bus.
        if path.is_relative_to(REFERENCE / "rtl/ddr3_controller") or path == REFERENCE / "rtl/common/simple_dual_port_ram.v":
            vendor.append(path)
    vendor += HDMI_SOURCES
    own = [ROOT / "Engine.v", *sorted((ROOT / "rtl").rglob("*.v"))]
    headers = sorted((ROOT / "rtl/include").glob("*.vh"))
    boot = sorted(ROOT.glob("EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol*.bin"))
    if len(boot) != 4:
        raise RuntimeError("缺少Sapphire原厂引导ROM")
    inputs = own + headers + vendor + boot + [Path(__file__).resolve(), ROOT / "scripts/build_board_reference.py",
                                               ROOT / "Engine.xml", REFERENCE / PROJECT / "ddr_demo_ti60.xml"]
    hashes = {str(path): digest(path) for path in inputs}
    copied = {}
    for path in own + headers + vendor:
        if path in own + headers:
            relative = Path("engine") / path.relative_to(ROOT)
        elif path in HDMI_SOURCES:
            relative = Path("vendor/hdmi") / path.relative_to(HDMI_REFERENCE)
        else:
            relative = Path("vendor/soc_ddr") / path.relative_to(REFERENCE)
        target = output / "source" / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, target)
        copied[path] = target
    for path in boot:
        shutil.copyfile(path, output / path.name)
    ET.register_namespace("efx", NS)
    ET.register_namespace("xsi", "http://www.w3.org/2001/XMLSchema-instance")
    tree = ET.parse(ROOT / "Engine.xml")
    root = tree.getroot()
    root.set("name", "ti60_graphics_top")
    design = root.find(f"{{{NS}}}design_info")
    design.find(f"{{{NS}}}top_module").set("name", "ti60_graphics_top")
    for node in list(design.findall(f"{{{NS}}}design_file")):
        design.remove(node)
    for index, path in enumerate(own + vendor, start=1):
        design.insert(index, ET.Element(f"{{{NS}}}design_file", {
            "name": copied[path].as_posix(), "version": "default", "library": "default"}))
    root.find(f"{{{NS}}}sim_info").clear()
    for node in root.findall(f".//{{{NS}}}param[@name='include']"):
        node.set("value", (output / "source/engine/rtl/include").as_posix())
    project = output / "ti60_graphics_top.xml"
    tree.write(project, encoding="utf-8", xml_declaration=True)
    if args.prepare_only:
        (output / "summary.json").write_text(json.dumps({
            "status": "SOURCE_PREPARED", "source_sha256": hashes,
            "project": project.name, "synthesized": False,
            "scope": "当前完整逻辑系统源工程；不含板级接口约束，未启动综合或仿真"
        }, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"已生成系统源工程：{project}；未启动综合或仿真。")
        return
    command = [str(home / "python311/bin/python.exe"), str(home / "scripts/efx_run.py"),
               str(project), "--prj", "--flow", "map", "--output_dir", str(output),
               "--work_dir", str(output / "work_syn"), "--timeout", "600"]
    print("开始综合Sapphire + Engine + 显示 + 原厂DDR控制器", flush=True)
    started = time.monotonic()
    with (output / "console.log").open("w", encoding="utf-8") as log:
        result = subprocess.run(command, cwd=output, env=tool_environment(home), stdout=log, stderr=subprocess.STDOUT)
    changed = [name for name, value in hashes.items() if digest(Path(name)) != value]
    summary = {"status": "MAP_PASS" if result.returncode == 0 and not changed else "FAIL",
               "exit_code": result.returncode, "elapsed_seconds": round(time.monotonic() - started, 2),
               "source_sha256": hashes, "sources_changed_during_run": changed,
               "scope": "集成RTL、跨时钟握手/读缓冲、TMDS编码及真实DDR控制器综合；无高速IO接口层、布局布线或实板验收"}
    (output / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"{summary['status']}：{output / 'console.log'}", flush=True)
    if changed:
        raise RuntimeError("构建期间源码发生变化")
    raise SystemExit(result.returncode)


if __name__ == "__main__":
    main()
