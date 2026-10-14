"""执行软件检查和ModelSim总线仿真；全部生成物隔离在build目录。"""
import argparse
import hashlib
import json
import os
import re
from pathlib import Path
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]


def run(command, log, cwd=ROOT, env=None):
    temporary=ROOT/'build/test_temp'
    temporary.mkdir(parents=True,exist_ok=True)
    environment=dict(os.environ,TEMP=str(temporary),TMP=str(temporary))
    if env is not None:environment.update(env)
    result = subprocess.run(command, cwd=cwd, env=environment, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True, errors="replace",timeout=300)
    log.write_text(result.stdout, encoding="utf-8")
    if result.returncode:
        print(result.stdout)
        raise SystemExit(f"命令失败，退出码{result.returncode}：{log}")
    return result.stdout


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--seed", type=int, default=20260920)
    args = parser.parse_args()
    output = ROOT / "build/results"
    model_dir = ROOT / "build/modelsim"
    output.mkdir(parents=True, exist_ok=True)
    model_dir.mkdir(parents=True, exist_ok=True)
    run([sys.executable, "-X", "utf8", "scripts/generate_interface.py", "--check"], output / "interface.log")
    test_output = run([sys.executable, "-X", "utf8", "-m", "unittest", "discover", "-s", "tests", "-v"], output / "reference.log")
    reference_count = int(re.search(r"Ran (\d+) tests?", test_output).group(1))
    run([sys.executable, "-X", "utf8", "tools/generate_fixtures.py"], output / "fixtures.log")
    case_count = json.loads((ROOT / "build/fixtures/manifest.json").read_text(encoding="utf-8"))["cases"]
    binaries = {}
    for name in ("vlib", "vmap", "vlog", "vsim"):
        path = shutil.which(name)
        if path is None:
            raise SystemExit(f"缺少ModelSim工具：{name}；请加入PATH后重试")
        binaries[name] = path
    ini = model_dir / "modelsim.ini"
    if not ini.exists():
        run([binaries["vmap"], "-c"], output / "vmap_init.log", cwd=model_dir)
    library = model_dir / "work"
    if not library.exists():
        run([binaries["vlib"], str(library)], output / "vlib.log")
    run([binaries["vmap"], "-modelsimini", str(ini), "work", str(library)], output / "vmap.log")
    # 与IDE共用工程清单，避免IDE与脚本使用不同版本的源码集合。
    ns = {"efx": "http://www.efinixinc.com/enf_proj"}
    project = ET.parse(ROOT / "Engine.xml")
    design_files = [node.attrib["name"] for node in project.findall("efx:design_info/efx:design_file", ns)]
    sim_files = [node.attrib["name"] for node in project.findall("efx:sim_info/efx:sim_file", ns)]
    include = project.find("efx:synthesis/efx:param[@name='include']", ns).attrib["value"]
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + include, "-work", "work",
         *design_files, *sim_files], output / "compile.log")
    environment = dict(os.environ, ENGINE_SIM_SEED=str(args.seed), ENGINE_CASE_COUNT=str(case_count))
    simulator_log = output / f"simulation_seed_{args.seed}.log"
    run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", str(simulator_log),
         "-do", "do scripts/simulate.do"],
        output / f"console_seed_{args.seed}.log", env=environment)
    text = simulator_log.read_text(encoding="utf-8", errors="replace")
    if f"PASS cases={case_count} " not in text or "** Fatal:" in text or "** Error:" in text:
        raise SystemExit(f"仿真未通过：{simulator_log}")
    waveform = output / "engine.wlf"
    if not waveform.is_file() or waveform.stat().st_size == 0:
        raise SystemExit(f"仿真未生成预定波形文件：{waveform}")
    pass_line = next(line.strip() for line in text.splitlines() if "PASS cases=" in line)
    sources = [ROOT / "Engine.v", ROOT / "Engine.xml"]
    for folder in ("rtl", "software", "tools", "scripts", "spec", "tests", "sim"):
        sources.extend(p for p in (ROOT / folder).rglob("*") if p.is_file() and "__pycache__" not in p.parts)
    hashes = {p.relative_to(ROOT).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(sources)}
    (output / f"summary_seed_{args.seed}.json").write_text(json.dumps({
        "seed": args.seed, "reference_tests": reference_count, "rtl_cases": case_count,
        "status": "PASS", "simulator": binaries["vsim"], "rtl_summary": pass_line,
        "source_sha256": hashes,
        "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
        "scope": "软件参考与APB/AXI模型仿真，未验证真实CPU、DDR、HDMI或板级时序"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(pass_line)
    print(f"软件参考及RTL检查通过，日志：{output}")


if __name__ == "__main__":
    main()
