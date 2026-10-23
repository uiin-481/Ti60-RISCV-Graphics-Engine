"""检查两种视频时序，以及Engine、三路读仲裁和双缓冲扫描的联合行为。"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT / "build/display_simulation")
    output = parser.parse_args().output.resolve()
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
    sources = [ROOT / "Engine.v", *sorted((ROOT / "rtl/render").glob("*.v")),
               *sorted((ROOT / "rtl/display").glob("*.v")), ROOT / "rtl/bus/axi_ddr_shared.v",
               ROOT / "sim/axi128_memory.sv", ROOT / "sim/display_tb.sv", ROOT / "sim/video_modes_tb.sv",
               ROOT / "sim/scanout_ownership_tb.sv"]
    inputs = sources + [ROOT / "sim/axi_shared_bus.svh", ROOT / "rtl/include/engine_regs.vh", Path(__file__).resolve()]
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "sim"),
         "+incdir+" + str(ROOT / "rtl/include"), "-work", "work", *map(str, sources)], "compile.log")
    logs=[]
    for top,name in [('video_modes_tb','video_modes'),('display_tb','display'),('scanout_ownership_tb','ownership')]:
        (output/(name+'.do')).write_text('onerror {quit -code 1 -force}\n'
            f'vsim -voptargs=+acc -onfinish exit -wlf {name}.wlf work.{top}\nlog /{top}/*\nrun -all\n')
        run([binaries['vsim'],'-c','-modelsimini',str(ini),'-l',name+'.log','-do','do '+name+'.do'],name+'_console.log')
        logs.append((output/(name+'.log')).read_text(encoding='utf-8',errors='replace'))
    log='\n'.join(logs)
    (output/'simulation.log').write_text(log,encoding='utf-8')
    if (log.count("TIMING_PASS") != 2 or "DISPLAY_PASS " not in log or
            "SCANOUT_OWNERSHIP_PASS " not in log or "** Error:" in log or "** Fatal:" in log):
        raise RuntimeError(f"显示验证未通过：{output / 'simulation.log'}")
    for name, digest in hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    waveform = output / "display.wlf"
    results = [line.strip() for line in log.splitlines() if "_PASS " in line]
    (output / "summary.json").write_text(json.dumps({
        "status": "PASS", "results": results, "source_sha256": hashes,
        "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
        "scope": "720p/VGA时序计数；256x4图面经Engine及三路读仲裁的双缓冲联合仿真。单时钟域，无物理DDR、HDMI、CDC或60FPS带宽验收。"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print("\n".join(results))


if __name__ == "__main__":
    main()
