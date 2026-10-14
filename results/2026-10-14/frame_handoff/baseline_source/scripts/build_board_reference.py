"""在独立目录重建原厂SoC参考工程；只生成文件，不连接或烧录开发板。"""
import argparse
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
REFERENCE = (ROOT.parent / "Ti60F225_DemoBoard_v4/08_ti60f225_soc_demo/"
             "09_Ti60F225_hardjtag_demo")
PROJECT = Path("par/ddr_demo_ti60")


def file_hash(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def tool_environment(home):
    env = dict(os.environ)
    env.update(EFINITY_HOME=home.as_posix(),
               PYTHONUNBUFFERED="1",
               PYTHONHOME=(home / "python311").as_posix(),
               EFXPT_HOME=(home / "pt").as_posix(),
               EFXDBG_HOME=(home / "debugger").as_posix(),
               EFXPGM_HOME=(home / "pgm").as_posix(),
               EFINITY_USER_DIR_INI=(Path(os.environ["LOCALAPPDATA"]) /
                                     "efinity/user_dir.ini").as_posix())
    env["PATH"] = os.pathsep.join([str(home / "bin"), str(home / "scripts"), env["PATH"]])
    return env


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--efinity", type=Path, required=True)
    parser.add_argument("--reference", type=Path, default=REFERENCE)
    parser.add_argument("--flow", choices=["map", "compile"], default="compile")
    parser.add_argument("--timeout", type=int, default=1800)
    args = parser.parse_args()
    reference = args.reference.resolve()
    home = args.efinity.resolve()
    # 每次从源码新建工作副本，禁止使用原厂历史网表或位流判断本次成功。
    run_dir = ROOT / "build/board_reference" / datetime.now().strftime("%Y%m%d_%H%M%S_%f")
    source_dir = run_dir / "source"
    source_dir.mkdir(parents=True)
    files = list((reference / "rtl").rglob("*"))
    project = reference / PROJECT
    files += [p for p in project.iterdir()
              if p.is_file() and p.suffix in {".xml", ".json", ".v", ".vhd"}]
    for folder in ("src", "sdc", "ip", "embedded_sw"):
        files += list((project / folder).rglob("*"))
    hashes = {}
    for source in sorted(set(files)):
        if not source.is_file():
            continue
        relative = source.relative_to(reference)
        if any(part.startswith("work_") or part in {"build", "outflow", "Debug", "Release", "__pycache__"}
               for part in relative.parts):
            continue
        target = source_dir / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)
        hashes[relative.as_posix()] = file_hash(source)
        if file_hash(target) != hashes[relative.as_posix()]:
            raise RuntimeError(f"工作副本校验失败：{relative}")
    (run_dir / "source_manifest.json").write_text(json.dumps({
        "reference": str(reference), "source_sha256": hashes,
        "scope": "原厂生成的SoC RTL/BSP重建，未重新生成Sapphire IP，未上板"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    environment = tool_environment(home)
    # GUI的调试向导先生成RTL，efx_run随后综合它；命令行同样显式执行生成步骤。
    if args.flow == "compile":
        environment["PYTHONPATH"] = str(home / "debugger/bin")
        debug_command = [str(home / "python311/bin/python.exe"), "-m", "efx_dbg.DbgWizard",
                         "--device", "Ti60F225", "--family", "Titanium",
                         "--in_profile_name", "debug_profile.wizard.json",
                         "--out_dbg_vdb", "debug_top.post.vdb",
                         "--out_profile_name", "debug_profile.wizard.json",
                         "--out_dir", "work_dbg"]
        with (run_dir / "debug_generate.log").open("w", encoding="utf-8") as log:
            subprocess.run(debug_command, cwd=source_dir / PROJECT, env=environment,
                           stdout=log, stderr=subprocess.STDOUT, check=True)
    command = [str(home / "python311/bin/python.exe"), str(home / "scripts/efx_run.py"),
               "ddr_demo_ti60.xml", "--prj", "--flow", args.flow,
               "--timeout", str(args.timeout)]
    print(f"构建目录：{run_dir}", flush=True)
    print(f"复制并校验 {len(hashes)} 个参考文件；开始 {args.flow}", flush=True)
    started = time.monotonic()
    with (run_dir / "console.log").open("w", encoding="utf-8") as log:
        result = subprocess.run(command, cwd=source_dir / PROJECT,
                                env=environment, stdout=log, stderr=subprocess.STDOUT)
    changed = [name for name, digest in hashes.items() if file_hash(reference / name) != digest]
    summary = {
        "flow": args.flow, "exit_code": result.returncode,
        "elapsed_seconds": round(time.monotonic() - started, 2),
        "command": command, "reference_files_changed": changed,
        "hardware_tested": False,
    }
    (run_dir / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False), flush=True)
    if changed:
        raise RuntimeError("原厂参考文件发生变化，请检查记录")
    raise SystemExit(result.returncode)


if __name__ == "__main__":
    main()
