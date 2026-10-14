"""验证显示跨域的等待、背压、响应错误和联动复位。"""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    output = ROOT / "build/display_cdc"
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status":"RUNNING"}', encoding="utf-8")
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
    sources = [ROOT / "rtl/bus/display_apb_cdc.v", ROOT / "rtl/bus/display_read_cdc.v", ROOT / "sim/display_cdc_tb.sv"]
    inputs = sources + [Path(__file__).resolve()]
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "rtl/include"),
         "-work", "work", *map(str, sources)], "compile.log")
    (output / "run.do").write_text(
        "onerror {quit -code 1 -force}\n"
        "vsim -voptargs=+acc -onfinish exit -wlf display_cdc.wlf work.display_cdc_tb\n"
        "log /display_cdc_tb/control_bridge/* /display_cdc_tb/memory_bridge/*\nrun -all\n"
        , encoding="utf-8")
    run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", "simulation.log", "-do", "do run.do"], "console.log")
    log = (output / "simulation.log").read_text(encoding="utf-8", errors="replace")
    if "DISPLAY_CDC_PASS " not in log or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"显示CDC仿真未通过：{output / 'simulation.log'}")
    for name, digest in hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    waveform = output / "display_cdc.wlf"
    if not waveform.is_file() or not waveform.stat().st_size:
        raise RuntimeError("未生成显示CDC波形")
    result = next(line.strip() for line in log.splitlines() if "DISPLAY_CDC_PASS " in line)
    (output / "summary.json").write_text(json.dumps({
        "status": "PASS", "result": result, "source_sha256": hashes,
        "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
        "scope": "双时钟桥等待、背压、错误响应和在途复位；数字仿真不验证亚稳态或布局布线"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(result)


if __name__ == "__main__":
    main()
