"""运行真实Sapphire CPU、C驱动、Engine和行为内存的联合仿真。"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess

from build_board_reference import REFERENCE
from build_system import HDMI_SOURCES
from board_clock import core_clock_hz, cpu_clock_hz

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--app", choices=["soc_fill_smoke", "soc_display_smoke", "soc_scene_smoke", "soc_game_replay"], default="soc_fill_smoke")
    args = parser.parse_args()
    clock_hz = core_clock_hz()
    scene = args.app == "soc_scene_smoke"
    game = args.app == "soc_game_replay"
    display = args.app in ("soc_display_smoke", "soc_scene_smoke", "soc_game_replay")
    top = "soc_display_tb" if display else "soc_fill_tb"
    marker = "SOC_GAME_PASS " if game else "SOC_DISPLAY_PASS " if display else "SOC_PASS "
    wave_name = "soc_display.wlf" if display else "soc_fill.wlf"
    output = ROOT / ("build/soc_game_simulation" if game else "build/soc_scene_simulation" if scene else "build/soc_display_simulation" if display else "build/soc_simulation")
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status": "RUNNING"}', encoding="utf-8")
    firmware = ROOT / "build/platform_software" / args.app
    elf = firmware / (args.app + ".elf")
    compiled = json.loads((firmware / "summary.json").read_text(encoding="utf-8"))
    if compiled['core_clock_hz'] != clock_hz:
        raise RuntimeError('Firmware and hardware clocks differ; rebuild firmware')
    if compiled["status"] != "COMPILE_AND_LINK_PASS" or hashlib.sha256(elf.read_bytes()).hexdigest() != compiled["elf_sha256"]:
        raise RuntimeError(f"请先构建{args.app}程序")
    for name, digest in compiled["source_sha256"].items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"固件输入已改变，请重新构建：{name}")
    program = (firmware / (args.app + ".bin")).read_bytes()
    if hashlib.sha256(program).hexdigest() != compiled["binary_sha256"]:
        raise RuntimeError("加载的BIN文件与编译记录不一致")
    if len(program) + 0x1000 >= (0x10000 if game else 0x8000):
        raise RuntimeError("仿真程序与像素测试区重叠")
    memory = bytearray(65536)
    memory[0x1000:0x1000 + len(program)] = program
    (output / "memory.hex").write_text("\n".join(f"{value:02x}" for value in memory) + "\n", encoding="ascii")
    game_reference = None
    if game:
        game_out = ROOT / "build/game_replay"
        game_reference = json.loads((game_out / "summary.json").read_text(encoding="utf-8"))
        if game_reference["status"] != "PASS":
            raise RuntimeError("请先运行check_game.py")
        for name, digest in game_reference["source_sha256"].items():
            if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
                raise RuntimeError(f"游戏参考输入已改变，请重新运行check_game.py：{name}")
        for name, digest in game_reference["expected_sha256"].items():
            if hashlib.sha256((game_out / name).read_bytes()).hexdigest() != digest:
                raise RuntimeError(f"游戏参考产物已改变：{name}")
            shutil.copyfile(game_out / name, output / name)
    # 仿真专用引导：复位后从片内RAM跳到已加载的DDR程序，不模拟SPI下载。
    ram_words=len((ROOT/'EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol0.bin').read_text().splitlines())
    boot = struct.pack("<II", 0x000012b7, 0x00028067) + struct.pack("<I", 0x0000006f) * (ram_words-2)
    for lane in range(4):
        (output / f"EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol{lane}.bin").write_text(
            "\n".join(f"{value:08b}" for value in boot[lane::4]) + "\n", encoding="ascii")
    binaries = {name: shutil.which(name) for name in ("vmap", "vlib", "vlog", "vsim")}
    if not all(binaries.values()):
        raise RuntimeError("请将ModelSim工具加入PATH")

    def run(command, name, timeout=300):
        with (output / name).open("w", encoding="utf-8") as log:
            try:
                result = subprocess.run(command, cwd=output, stdout=log, stderr=subprocess.STDOUT, timeout=timeout)
            except subprocess.TimeoutExpired:
                (output / "summary.json").write_text(json.dumps(dict(status="FAILED", stage=name,
                    reason="wall-clock timeout", timeout_seconds=timeout)), encoding="utf-8")
                raise
        if result.returncode:
            (output / "summary.json").write_text(json.dumps(dict(status="FAILED", stage=name,
                returncode=result.returncode)), encoding="utf-8")
            raise RuntimeError(f"命令失败：{output / name}")

    ini = output / "modelsim.ini"
    if not ini.exists():
        run([binaries["vmap"], "-c"], "init.log")
    if not (output / "work").exists():
        run([binaries["vlib"], "work"], "library.log")
    run([binaries["vmap"], "-modelsimini", str(ini), "work", "work"], "map.log")
    # 使用同一IP随附的ModelSim导出模型；soc.v是供综合工具使用的加密封装。
    soc = ROOT / "vendor/cpu/EfxSapphireSoc.v"
    sources = [soc, *sorted((ROOT/'vendor/cpu/source_modelsim').glob('*.v')), *sorted((ROOT / "rtl/render").glob("*.v")), ROOT / "Engine.v",
               ROOT / "rtl/bus/axi_ddr_shared.v", ROOT / "sim/axi128_memory.sv", ROOT / "sim" / (top + ".sv")]
    if display:
        sources += [ROOT / "rtl/bus/frame_dispatch.v", ROOT / "rtl/bus/graphics_apb_decode.v", *sorted((ROOT / "rtl/display").glob("*.v")),
                    ROOT / "rtl/bus/display_apb_cdc.v", ROOT / "rtl/bus/display_read_cdc.v",
                    *HDMI_SOURCES, ROOT / "sim/tmds_checker.sv",
                    ROOT / "rtl/system/graphics_soc.v", ROOT / "rtl/system/platform_apb.v", ROOT / "rtl/system/system_reset.v",
                    ROOT / "sim/system_reset_tb.sv"]
    recorded_sources = sources + [Path(__file__).resolve(), ROOT / "rtl/include/engine_regs.vh",
                                  ROOT / "sim/axi_shared_bus.svh", ROOT / 'scripts/board_clock.py',
                                  ROOT / 'board/ti60f225/board.json']
    if display:
        recorded_sources += [ROOT / "rtl/include/display_regs.vh", ROOT / "rtl/include/platform_regs.vh", ROOT / "scripts/build_system.py"]
    source_hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in recorded_sources}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "rtl/include"),
         "+incdir+" + str(ROOT / "sim"),
         "-work", "work", *map(str, sources)], "compile.log")
    reset_result = None
    if display and not scene and not game:
        (output / "reset.do").write_text(
            "onerror {quit -code 1 -force}\n"
            "vsim -voptargs=+acc -onfinish stop -wlf reset.wlf work.system_reset_tb\nrun -all\n"
            "if {[examine -radix unsigned sim:/system_reset_tb/done] != 1} {quit -code 1 -force}\n"
            "quit -code 0 -force\n", encoding="utf-8")
        run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", "reset.log",
             "-do", "do reset.do"], "reset_console.log")
        reset_log = (output / "reset.log").read_text(encoding="utf-8", errors="replace")
        if "SYSTEM_RESET_PASS " not in reset_log or "** Error:" in reset_log or "** Fatal:" in reset_log:
            raise RuntimeError(f"启动/联动复位检查失败：{output / 'reset.log'}")
        reset_result = next(line.strip() for line in reset_log.splitlines() if "SYSTEM_RESET_PASS " in line)
        print(reset_result, flush=True)
    hierarchy = f"/{top}/dut" if display else f"/{top}"
    (output/wave_name).unlink(missing_ok=True)
    (output / "run.do").write_text(
        "onerror {quit -code 1 -force}\n"
        f"vsim -voptargs=+acc -onfinish stop -wlf {wave_name} work.{top} -gCORE_CLOCK_HZ={clock_hz} -gCPU_CLOCK_HZ={cpu_clock_hz()} {'-gGAME=1' if game else '-gSCENE=1' if scene else ''}\n"
        f"log /{top}/clk /{top}/cpu_reset /{top}/uart_tx\n"
        f"log {hierarchy}/psel {hierarchy}/penable {hierarchy}/paddr {hierarchy}/pwdata {hierarchy}/prdata\n"
        + (f"log {hierarchy}/engine/accepted {hierarchy}/engine/completed {hierarchy}/display/presented_token /{top}/pixel_clk\n" if game else
           f"log {hierarchy}/engine/* {hierarchy}/shared_ddr/*\n"
           + (f"log {hierarchy}/display/* {hierarchy}/display_control/* {hierarchy}/display_memory/* /{top}/startup/* /{top}/pixel_clk\n" if display else "")) + "run -all\n"
        f"if {{[examine -radix unsigned sim:/{top}/done] != 1}} {{quit -code 1 -force}}\nquit -code 0 -force\n",
        encoding="utf-8")
    print("开始Sapphire CPU联合仿真", flush=True)
    run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", "simulation.log",
         "-do", "do run.do"], "console.log", timeout=900 if game else 300)
    log = (output / "simulation.log").read_text(encoding="utf-8", errors="replace")
    if marker not in log or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"联合仿真失败：{output / 'simulation.log'}")
    waveform = output / wave_name
    if not waveform.is_file() or waveform.stat().st_size == 0:
        raise RuntimeError("联合仿真没有生成预定波形文件")
    pass_line = next(line.strip() for line in log.splitlines() if marker in line)
    for name, digest in source_hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    summary = {"status": "PASS", "app": args.app,
               "cpu_metrics": [line.strip() for line in log.splitlines() if "SCENE_METRICS" in line or "GAME_METRICS" in line], "result": pass_line, "firmware_sha256": compiled["elf_sha256"],
               "reset_result": reset_result,
               "source_sha256": source_hashes,
               "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
               "core_clock_hz": clock_hz,
               "scope": f"真实Sapphire RTL执行C驱动；核心{clock_hz}Hz，显示用例使用独立74.25MHz、正式CDC连接、逐像素及TMDS字解码检查；存储体仍为AXI行为模型，无物理DDR、高速IO串行器或上板验证"}
    if game:
        summary["game_reference"] = game_reference
        summary["hardware_tested"] = False
        summary["actual_frame_sha256"] = {}
        for tick in range(1, 5):
            words = (output / f"frame_{tick}.hex").read_text().split()
            data = b"".join(struct.pack("<H", int(w, 16)) for w in words)
            digest = hashlib.sha256(data).hexdigest()
            if digest != game_reference["frames"][tick - 1]["sha256"]:
                raise RuntimeError(f"实际DDR游戏帧不一致：{tick}")
            (output / f"frame_{tick}.bin").write_bytes(data)
            summary["actual_frame_sha256"][str(tick)] = digest
    (output / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(pass_line)


if __name__ == "__main__":
    main()
