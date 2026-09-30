"""验证矩形复制、裁剪、重叠和AXI错误处理。"""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def main():
    output = ROOT / "build/copy_simulation"
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status":"RUNNING"}', encoding="utf-8")
    subprocess.run([sys.executable, "-X", "utf8", str(ROOT / "tools/generate_copy_fixtures.py")], check=True)
    case_count=json.loads((ROOT / "build/copy_fixtures/manifest.json").read_text(encoding="utf-8"))["cases"]
    binaries = {name: shutil.which(name) for name in ("vlib", "vmap", "vlog", "vsim")}
    if not all(binaries.values()):
        raise RuntimeError("请将ModelSim工具加入PATH")

    def run(command, filename):
        with (output / filename).open("w", encoding="utf-8") as stream:
            result = subprocess.run(command, cwd=output, stdout=stream, stderr=subprocess.STDOUT, timeout=120)
        if result.returncode:
            raise RuntimeError(f"命令失败：{output / filename}")

    ini = output / "modelsim.ini"
    if not ini.exists():
        run([binaries["vmap"], "-c"], "init.log")
    if not (output / "work").exists():
        run([binaries["vlib"], "work"], "library.log")
    run([binaries["vmap"], "-modelsimini", str(ini), "work", "work"], "map.log")
    sources = [ROOT / "rtl/bus/axi_ddr_shared.v", ROOT / "sim/axi128_memory.sv", ROOT / "sim/copy_tb.sv", ROOT / "sim/blend_rgb565_tb.sv", ROOT / "Engine.v", ROOT / "rtl/render/fill_axi128.v", ROOT / "rtl/render/copy_axi128.v", ROOT / "rtl/render/blend_rgb565.v", ROOT / "rtl/render/rect_engine.v"]
    inputs = sources + [ROOT / "sim/axi_shared_bus.svh", Path(__file__).resolve(), ROOT / "rtl/include/engine_regs.vh", ROOT / "tools/generate_copy_fixtures.py", ROOT / "tools/reference_renderer.py"]
    inputs += sorted((ROOT / "build/copy_fixtures").glob("*"))
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "sim"), "+incdir+" + str(ROOT / "rtl/include"),
         "-work", "work", *map(str, sources)], "compile.log")
    (output / "run.do").write_text(
        "onerror {quit -code 1 -force}\n"
        "vsim -voptargs=+acc -onfinish stop -wlf blend_math.wlf work.blend_rgb565_tb\nrun -all\n"
        "if {[examine -radix unsigned sim:/blend_rgb565_tb/done] != 1} {quit -code 1 -force}\nquit -sim\n"
        f"vsim -voptargs=+acc -onfinish stop -wlf copy.wlf work.copy_tb +CASES={case_count}\n"
        "log /copy_tb/engine/* /copy_tb/engine/u_rect/* /copy_tb/engine/u_rect/u_c/*\nrun -all\n"
        "if {[examine -radix unsigned sim:/copy_tb/done] != 1} {quit -code 1 -force}\n"
        "quit -code 0 -force\n", encoding="utf-8")
    run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", "simulation.log", "-do", "do run.do"], "console.log")
    log = (output / "simulation.log").read_text(encoding="utf-8", errors="replace")
    if "BLEND_MATH_PASS checks=1048576" not in log or "COPY_PASS " not in log or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"复制/裁剪仿真未通过：{output / 'simulation.log'}")
    for name, digest in hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    waveform = output / "copy.wlf"
    if not waveform.is_file() or not waveform.stat().st_size:
        raise RuntimeError("未生成复制/裁剪波形")
    result = next(line.strip() for line in log.splitlines() if "COPY_PASS " in line)
    (output / "summary.json").write_text(json.dumps({
        "status": "PASS", "result": result, "blend_arithmetic_cases": 1048576, "source_sha256": hashes,
        "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
        "scope": "CPU端空闲、Engine经共享AXI访问行为内存；未验证物理DDR或显示带宽"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(result)


if __name__ == "__main__":
    main()
