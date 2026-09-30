"""运行真实Sapphire CPU、C驱动、Engine和行为内存的联合仿真。"""
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess

from build_board_reference import REFERENCE

ROOT = Path(__file__).resolve().parents[1]


def main():
    output = ROOT / "build/soc_simulation"
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status": "RUNNING"}', encoding="utf-8")
    firmware = ROOT / "build/platform_software/soc_fill_smoke"
    elf = firmware / "soc_fill_smoke.elf"
    compiled = json.loads((firmware / "summary.json").read_text(encoding="utf-8"))
    if compiled["status"] != "COMPILE_AND_LINK_PASS" or hashlib.sha256(elf.read_bytes()).hexdigest() != compiled["elf_sha256"]:
        raise RuntimeError("请先构建soc_fill_smoke程序")
    for name, digest in compiled["source_sha256"].items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"固件输入已改变，请重新构建：{name}")
    program = (firmware / "soc_fill_smoke.bin").read_bytes()
    if hashlib.sha256(program).hexdigest() != compiled["binary_sha256"]:
        raise RuntimeError("加载的BIN文件与编译记录不一致")
    if len(program) + 0x1000 >= 0x8000:
        raise RuntimeError("仿真程序与像素测试区重叠")
    memory = bytearray(65536)
    memory[0x1000:0x1000 + len(program)] = program
    (output / "memory.hex").write_text("\n".join(f"{value:02x}" for value in memory) + "\n", encoding="ascii")
    # 仿真专用引导：复位后从片内RAM跳到已加载的DDR程序，不模拟SPI下载。
    boot = struct.pack("<II", 0x000012b7, 0x00028067) + struct.pack("<I", 0x0000006f) * 1022
    for lane in range(4):
        (output / f"EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol{lane}.bin").write_text(
            "\n".join(f"{value:08b}" for value in boot[lane::4]) + "\n", encoding="ascii")
    binaries = {name: shutil.which(name) for name in ("vmap", "vlib", "vlog", "vsim")}
    if not all(binaries.values()):
        raise RuntimeError("请将ModelSim工具加入PATH")

    def run(command, name, timeout=300):
        with (output / name).open("w", encoding="utf-8") as log:
            result = subprocess.run(command, cwd=output, stdout=log, stderr=subprocess.STDOUT, timeout=timeout)
        if result.returncode:
            raise RuntimeError(f"命令失败：{output / name}")

    ini = output / "modelsim.ini"
    if not ini.exists():
        run([binaries["vmap"], "-c"], "init.log")
    if not (output / "work").exists():
        run([binaries["vlib"], "work"], "library.log")
    run([binaries["vmap"], "-modelsimini", str(ini), "work", "work"], "map.log")
    # 使用同一IP随附的ModelSim导出模型；soc.v是供综合工具使用的加密封装。
    soc = REFERENCE / "par/ddr_demo_ti60/ip/soc/source/hardware/netlist/source_modelsim/EfxSapphireSoc.v"
    sources = [soc, ROOT / "rtl/render/fill_axi128.v", ROOT / "rtl/render/copy_axi128.v", ROOT / "rtl/render/blend_rgb565.v", ROOT / "rtl/render/rect_engine.v", ROOT / "Engine.v",
               ROOT / "rtl/bus/axi_ddr_shared.v", ROOT / "sim/axi128_memory.sv", ROOT / "sim/soc_fill_tb.sv"]
    recorded_sources = sources + [Path(__file__).resolve(), ROOT / "rtl/include/engine_regs.vh",
                                  ROOT / "sim/axi_shared_bus.svh"]
    source_hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in recorded_sources}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "rtl/include"),
         "+incdir+" + str(ROOT / "sim"),
         "-work", "work", *map(str, sources)], "compile.log")
    (output / "run.do").write_text(
        "onerror {quit -code 1 -force}\n"
        "vsim -voptargs=+acc -onfinish stop -wlf soc_fill.wlf work.soc_fill_tb\n"
        "log /soc_fill_tb/clk /soc_fill_tb/cpu_reset /soc_fill_tb/uart_tx\n"
        "log /soc_fill_tb/psel /soc_fill_tb/penable /soc_fill_tb/paddr /soc_fill_tb/pwdata /soc_fill_tb/prdata\n"
        "log /soc_fill_tb/engine/* /soc_fill_tb/shared_ddr/*\nrun -all\n"
        "if {[examine -radix unsigned sim:/soc_fill_tb/done] != 1} {quit -code 1 -force}\nquit -code 0 -force\n",
        encoding="utf-8")
    print("开始Sapphire CPU联合仿真", flush=True)
    run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", "simulation.log",
         "-do", "do run.do"], "console.log")
    log = (output / "simulation.log").read_text(encoding="utf-8", errors="replace")
    if "SOC_PASS " not in log or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"联合仿真失败：{output / 'simulation.log'}")
    waveform = output / "soc_fill.wlf"
    if not waveform.is_file() or waveform.stat().st_size == 0:
        raise RuntimeError("联合仿真没有生成预定波形文件")
    pass_line = next(line.strip() for line in log.splitlines() if "SOC_PASS " in line)
    for name, digest in source_hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    summary = {"status": "PASS", "result": pass_line, "firmware_sha256": compiled["elf_sha256"],
               "source_sha256": source_hashes,
               "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
               "scope": "真实Sapphire RTL执行C驱动；CPU和Engine经共享互连访问单AXI行为内存；无物理DDR、HDMI或上板验证"}
    (output / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(pass_line)


if __name__ == "__main__":
    main()
