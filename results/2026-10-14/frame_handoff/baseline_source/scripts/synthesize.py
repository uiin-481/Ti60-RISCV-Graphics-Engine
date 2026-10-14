"""仅综合加速器模块；没有板级引脚约束，不执行布局布线或烧录。"""
import argparse
import os
from pathlib import Path
import subprocess
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--efinity", type=Path, required=True)
    parser.add_argument("--top", choices=["Engine", "axi_ddr_shared", "frame_scanout", "display_apb"], default="Engine")
    args = parser.parse_args()
    home = args.efinity.resolve()
    output = ROOT / "build" / {"Engine": "synthesis", "axi_ddr_shared": "shared_axi_synthesis", "frame_scanout": "display_synthesis", "display_apb": "display_apb_synthesis"}[args.top]
    output.mkdir(parents=True, exist_ok=True)
    project = ROOT / "Engine.xml"
    if args.top != "Engine":
        # 沿用同一器件与综合配置，只更换模块顶层和输入文件，生成物留在build内。
        namespace = "http://www.efinixinc.com/enf_proj"
        ET.register_namespace("efx", namespace)
        ET.register_namespace("xsi", "http://www.w3.org/2001/XMLSchema-instance")
        tree = ET.parse(project)
        root = tree.getroot()
        root.set("name", args.top)
        design = root.find(f"{{{namespace}}}design_info")
        design.find(f"{{{namespace}}}top_module").set("name", args.top)
        for node in list(design.findall(f"{{{namespace}}}design_file")):
            design.remove(node)
        sources = [ROOT / "rtl/bus/axi_ddr_shared.v"] if args.top == "axi_ddr_shared" else sorted((ROOT / "rtl/display").glob("*.v"))
        for source in sources:
            design.insert(1, ET.Element(f"{{{namespace}}}design_file", {
                "name": source.as_posix(), "version": "default", "library": "default"}))
        for node in root.findall(f".//{{{namespace}}}param[@name='include']"):
            node.set("value", (ROOT / "rtl/include").as_posix())
        root.find(f"{{{namespace}}}sim_info").clear()
        project = output / (args.top + ".xml")
        tree.write(project, encoding="utf-8", xml_declaration=True)
    env = dict(os.environ)
    env.update(EFINITY_HOME=home.as_posix(), PYTHONHOME=(home / "python311").as_posix(),
               EFXPT_HOME=(home / "pt").as_posix(),
               EFINITY_USER_DIR_INI=(Path(os.environ["LOCALAPPDATA"]) / "efinity/user_dir.ini").as_posix())
    env["PATH"] = str(home / "bin") + os.pathsep + str(home / "scripts") + os.pathsep + env["PATH"]
    command = [str(home / "python311/bin/python.exe"), str(home / "scripts/efx_run.py"),
               str(project), "--prj", "--flow", "map", "--output_dir", str(output),
               "--work_dir", str(output.with_name(output.name + "_work")), "--timeout", "300"]
    with (output / "console.log").open("w", encoding="utf-8") as stream:
        result = subprocess.run(command, cwd=ROOT, env=env, stdout=stream, stderr=subprocess.STDOUT)
    print(f"综合退出码：{result.returncode}；日志：{output / 'console.log'}")
    raise SystemExit(result.returncode)
