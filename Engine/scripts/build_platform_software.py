"""使用原厂启动代码、BSP和链接脚本构建RV32IM最小平台程序。"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import sys

from build_board_reference import REFERENCE
from board_clock import core_clock_hz, cpu_clock_hz

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--cc", type=Path, required=True)
    parser.add_argument("--reference", type=Path, default=REFERENCE)
    runtime_apps=("soc_game_live", "soc_game_stress", "soc_game_visual")
    parser.add_argument("--app", choices=["platform_probe", "soc_fill_smoke", "soc_display_smoke", "soc_scene_smoke", "soc_game_replay", "soc_render_benchmark", "soc_scene_throughput", "soc_scene_profile", "soc_controller", "software_board", *runtime_apps], default="platform_probe")
    parser.add_argument("--simulation", action="store_true", help="320x180 instrumentation build in a separate output directory")
    parser.add_argument("--visual-mode", choices=("interpolate", "predict"), default="interpolate")
    parser.add_argument("--render-path", choices=("tiled", "direct"), default="tiled")
    parser.add_argument("--stress-count", type=int, default=512)
    parser.add_argument("--particles", type=int, help="Fixed visible particle count; live default 4000, other apps 0 (natural emission)")
    parser.add_argument("--bullet-density", type=int, help="Emission density percent, 100..6400; live default 199, other apps 100")
    parser.add_argument("--god-mode", action=argparse.BooleanOptionalAction, default=None,
                        help="Keep collision calculations but prevent damage; enabled by default for soc_game_live")
    parser.add_argument("--prefetch-lines", type=int, default=64)
    parser.add_argument("--lock-cache", type=int, choices=(0,1), default=1)
    parser.add_argument("--schedule", type=int, choices=range(4), default=3)
    parser.add_argument("--inject", choices=("none", "cpu", "memory"), default="none")
    parser.add_argument("--inject-ticks", type=int, default=0)
    args = parser.parse_args()
    optimized_apps=(*runtime_apps,"soc_scene_profile","soc_controller","software_board")
    if args.app in ("soc_controller","software_board") and args.simulation:
        parser.error("This application uses its production dimensions; no reduced-resolution build")
    if args.bullet_density is None:
        args.bullet_density=199 if args.app=="soc_game_live" else 100
    if args.god_mode is None:
        args.god_mode=args.app=="soc_game_live"
    if not 100 <= args.bullet_density <= 6400:
        parser.error("bullet density must be 100..6400 percent")
    slot_bits=int(re.search(r'#define GAME_SLOT_BITS (\d+)u', (ROOT/'software/include/game.h').read_text()).group(1))
    capacity=1 << slot_bits
    if args.particles is None:
        args.particles=4000 if args.app=="soc_game_live" else 0
    if not 0 <= args.particles <= capacity:
        parser.error(f"particle count must be 0..{capacity}")
    if not 1 <= args.stress_count <= capacity or not 0 <= args.prefetch_lines <= 65535 or not 0 <= args.inject_ticks < 0x80000000:
        parser.error(f"实例数1..{capacity}、预取额度0..65535、注入延迟0..2^31-1")
    cc = args.cc.resolve()
    prefix = cc.name.removesuffix("gcc.exe")
    software = args.reference.resolve() / "par/ddr_demo_ti60/embedded_sw/soc"
    bsp = software / "bsp/efinix/EfxSapphireSoc"
    standalone = software / "software/standalone"
    output = ROOT / "build/platform_software" / (args.app+('_sim' if args.simulation else ''))
    if args.app=="software_board": output=ROOT.parent/"SoftwareBoard/build/software"
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status": "BUILDING", "hardware_tested": false}', encoding="utf-8")
    # bsp.h includes soc.h from its own directory. Copy the BSP headers into
    # this build and change its clock definition, leaving vendor examples intact.
    configured_bsp=output/'bsp_include'
    configured_bsp.mkdir(exist_ok=True)
    for header in (bsp/'include').glob('*.h'):
        text=header.read_text(encoding='utf-8')
        if header.name=='soc.h':
            text=(ROOT/'vendor/cpu/soc.h').read_text(encoding='utf-8')
        (configured_bsp/header.name).write_text(text,encoding='utf-8')
    source = ROOT / "software/apps" / args.app / "main.c"
    if args.app=="software_board": source=ROOT.parent/"SoftwareBoard/software/main.c"
    start = standalone / "common/start.S"
    linker = bsp / "linker/default.ld"
    vendor_linker=linker
    local_memory=None
    if args.app in optimized_apps:
        # Production runtime framebuffers start at 0x200000. The demo's
        # 124 KiB program region cannot hold the expanded game object pool.
        linker=output/'application.ld'
        text=vendor_linker.read_text(encoding='utf-8')
        if text.count('LENGTH = 124K')!=1: raise RuntimeError('Vendor memory layout changed')
        layout=json.loads((ROOT/'spec/platform.json').read_text(encoding='utf-8'))['layout']
        stack_bytes=int(re.search(r'#define PLATFORM_CPU_STACK_BYTES (\d+)u',
                                 (ROOT/'software/include/platform.h').read_text()).group(1))
        workspace_bytes=layout['SCRATCH_BYTES']-stack_bytes
        if workspace_bytes<=0 or stack_bytes%16:
            raise RuntimeError('CPU local stack/workspace partition is invalid')
        stack_address=layout['SCRATCH_ADDRESS']+workspace_bytes
        local_memory=dict(stack_address=stack_address,stack_bytes=stack_bytes,
                          workspace_address=layout['SCRATCH_ADDRESS'],workspace_bytes=workspace_bytes)
        text=text.replace('LENGTH = 124K','LENGTH = 2044K')
        # Starport 热路径函数集中放在 .text 开头，避免与其他代码争用 I-cache 组
        # （LTO 分区后它们默认按分区散落）。
        if text.count('    *(.text.Proc_1);')!=1: raise RuntimeError('Vendor text layout changed')
        text=text.replace('    *(.text.Proc_1);','    *(.text.sp_hot_move);\n    *(.text.sp_hot_think);\n    *(.text.sp_hot_render);\n    *(.text.Proc_1);')
        text=text.replace('LENGTH = 2044K',
                          f'LENGTH = 2044K\n  local_stack (wa) : ORIGIN = 0x{stack_address:x}, LENGTH = {stack_bytes}')
        text=text.replace('  ram PT_LOAD;','  ram PT_LOAD;\n  local_stack PT_LOAD;')
        stack_start=text.index('  .stack  : ALIGN(16)')
        text=text[:stack_start]+f'''  /* Private stack uses existing on-chip RAM, outside the scene workspace. */
  .stack (NOLOAD) : ALIGN(16)
  {{
    __stack_bottom = .;
    . += __stack_size;
    PROVIDE( _sp = . );
    __freertos_irq_stack_top = .;
  }} >local_stack :local_stack
  ASSERT(__stack_size <= LENGTH(local_stack), "CPU local stack capacity")
  PROVIDE(_heap_end = ORIGIN(ram) + LENGTH(ram));
}}
'''
        linker.write_text(text,encoding='utf-8')
    # 沿用BSP声明的RV32IM/ILP32。GNU ISA 2.2包含此启动代码使用的CSR指令。
    flags = ["-march=rv32im", "-mabi=ilp32", "-misa-spec=2.2", "-std=gnu11",
             "-O2" if args.app in optimized_apps else "-Os", "-g", "-ffreestanding", "-ffunction-sections", "-fdata-sections",
             "-DUSE_GP", "-DNO_LIBC_INIT_ARRAY", "-Wall", "-Wextra", "-Werror",
             "-isystem", str(configured_bsp), "-isystem", str(standalone / "driver"),
             "-I", str(ROOT / "software/include")]
    commands = []
    # Cross-file optimization specializes game_run for each app's fixed mode,
    # removing unused history/visual paths and exposing the scene hot loops.
    link_optimization=["-O2","-flto"] if args.app in optimized_apps else []
    if args.app in optimized_apps:
        flags += ["-flto","-fstack-usage"]
        link_optimization.append("-fstack-usage")
    if args.app=="soc_controller":
        flags += ["-I", str(ROOT/"software/Game-Starport/include")]
        # 板端不使用逐步状态哈希（仅主机确定性测试需要），关闭以省去每步全实体遍历。
        flags += ["-DSP_STATE_HASH_DISABLED=1"]
        # 碰撞网格热数组放进 CPU 片上工作区（游戏模式不用它构表，进入游戏时重新初始化）。
        flags += [f"-DSP_GRID_STORAGE_ADDRESS={local_memory['workspace_address']:#x}u",
                  f"-DSP_GRID_STORAGE_BYTES={local_memory['workspace_bytes']}u"]
    if args.simulation:
        flags += ['-DSIMULATION=1','-DRENDER_SCALE=4']
    if args.app in runtime_apps:
        defines={"VISUAL_KIND":1 if args.visual_mode=="interpolate" else 2,
                 "RENDER_TILED":int(args.render_path=="tiled"), "STRESS_COUNT":args.stress_count,
                 "GAME_BULLET_DENSITY":args.bullet_density,"GAME_GOD_MODE":int(args.god_mode),
                 "GAME_PARTICLE_COUNT":args.particles,
                 "PREFETCH_LINES":args.prefetch_lines, "LOCK_CACHE":args.lock_cache,
                 "SCHEDULE_CONTROL":args.schedule, "INJECT_KIND":("none","cpu","memory").index(args.inject),
                 "INJECT_TICKS":args.inject_ticks}
        flags += [f"-D{k}={v}" for k,v in defines.items()]
    with (output / "build.log").open("w", encoding="utf-8") as log:
        def run(command):
            commands.append(command)
            log.write("命令：" + json.dumps(command, ensure_ascii=False) + "\n")
            log.flush()
            completed = subprocess.run(command, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT)
            if completed.returncode:
                raise SystemExit(f"构建失败：{output / 'build.log'}")
        run([str(cc), "--version"])
        run([str(cc), *flags, "-c", str(source), "-o", str(output / "main.o")])
        run([str(cc), *flags, "-c", str(start), "-o", str(output / "start.o")])
        objects = [str(output / "start.o"), str(output / "main.o")]
        drivers = ["engine", "display", "scene", "scene_bins", "platform"] if args.app in optimized_apps else {"platform_probe": [], "soc_fill_smoke": ["engine"], "soc_display_smoke": ["engine", "display"], "soc_scene_smoke": ["engine", "display", "scene", "scene_bins"], "soc_game_replay": ["engine", "display", "scene", "scene_bins"], "soc_render_benchmark": ["engine","display","scene","scene_bins","software_render"], "soc_scene_throughput": ["engine","display","scene","scene_bins","software_render","platform"]}[args.app]
        if args.app in runtime_apps or args.app in ("soc_render_benchmark","soc_controller"): drivers.append("frame")
        if args.app=="software_board": drivers=["display","platform","software_render"]
        if args.app in runtime_apps or args.app=="soc_controller": drivers.append("gamepad_serial")
        if args.app=="soc_controller": drivers.append("controller")
        for name in drivers:
            driver = ROOT / f"software/drivers/{name}.c"
            run([str(cc), *flags, "-c", str(driver), "-o", str(output / f"{name}.o")])
            objects.append(str(output / f"{name}.o"))
        if args.app == 'soc_render_benchmark' and not args.simulation:
            screen=ROOT/'software/drivers/benchmark_screen.c'
            run([str(cc),*flags,'-c',str(screen),'-o',str(output/'benchmark_screen.o')])
            objects.append(str(output/'benchmark_screen.o'))
        game_sources = sorted((ROOT / "software/game").glob("*.c")) if args.app in ("soc_game_replay","soc_render_benchmark","soc_scene_throughput") or args.app in optimized_apps else []
        if args.app in runtime_apps:
            game_sources.append(ROOT / "software/apps/game_runtime.c")
        if args.app=="soc_controller":
            starport=ROOT/"software/Game-Starport"
            run([sys.executable,str(starport/"tools/build_asset_pack.py"),"--output",str(output/"starport.spak")])
            game_sources=sorted((ROOT/"software/bitblt_demo").glob("*.c"))
            game_sources += [starport/p for p in (
                "src/core/game.c","src/core/demo_console.c","src/view/game_view.c","src/view/camera.c",
                "src/view/assets_config.c","src/view/runtime.c","src/render/assets.c",
                "src/render/command_list.c","src/render/sw_renderer.c","platform/riscv/memory.c")]
            game_sources += [source.parent/'demo_mode.c',source.parent/'game_mode.c',ROOT/'software/drivers/starport_commands.c']
        if args.app=="software_board":
            game_sources=sorted((ROOT/"software/bitblt_demo").glob("*.c"))
        for game_source in game_sources:
            obj = output / (game_source.stem + ".o")
            # 裸机内存函数保留为独立运行库符号，供LTO后端新生成的调用链接。
            source_flags = [*flags, "-fno-lto", "-fno-builtin"] if game_source.name == "memory.c" else flags
            run([str(cc), *source_flags, "-c", str(game_source), "-o", str(obj)])
            objects.append(str(obj))
        elf = output / (args.app + ".elf")
        # 本程序没有C库或构造函数依赖，按BSP支持的freestanding启动方式链接。
        run([str(cc), "-march=rv32im", "-mabi=ilp32", "-nostdlib", *link_optimization,
             *objects,
             "-Wl,--gc-sections", "-Wl,--print-memory-usage", "-T", str(linker),
             "-Wl,-Map," + str(output / (args.app + ".map")),
             "-lgcc",
             "-o", str(elf)])
        run([str(cc.with_name(prefix + "size.exe")), str(elf)])
        for format_name, suffix in [("binary", "bin"), ("ihex", "hex")]:
            run([str(cc.with_name(prefix + "objcopy.exe")), "-O", format_name,
                 str(elf), str(output / (args.app + "." + suffix))])
    with (output / (args.app + ".asm")).open("w", encoding="utf-8") as assembly:
        subprocess.run([str(cc.with_name(prefix + "objdump.exe")), "-d", str(elf)],
                       stdout=assembly, stderr=subprocess.STDOUT, check=True)
    with (output / "elf_header.txt").open("w", encoding="utf-8") as header:
        subprocess.run([str(cc.with_name(prefix + "readelf.exe")), "-h", "-A", str(elf)],
                       stdout=header, stderr=subprocess.STDOUT, check=True)
    elf_data = elf.read_bytes()
    if elf_data[:7] != b"\x7fELF\x01\x01\x01" or struct.unpack_from("<H", elf_data, 18)[0] != 243:
        raise RuntimeError("产物不是小端ELF32 RISC-V可执行文件")
    if struct.unpack_from("<I", elf_data, 36)[0] != 0:
        raise RuntimeError("ELF包含当前RV32IM/ILP32配置不支持的ABI或压缩指令标志")
    attributes = (output / "elf_header.txt").read_text(encoding="utf-8")
    arch = re.search(r'Tag_RISCV_arch:\s*"([^"]+)"', attributes).group(1)
    if not re.fullmatch(r"rv32i\d+p\d+_m\d+p\d+(?:_zmmul\d+p\d+)?", arch):
        raise RuntimeError(f"链接产物的指令集不符合RV32IM：{arch}")
    inputs = [source, start, linker, vendor_linker, Path(__file__).resolve()]
    inputs += [ROOT/'board/ti60f225/board.json',ROOT/'scripts/board_clock.py']
    if args.app in optimized_apps:
        inputs += [ROOT/'spec/platform.json',ROOT/'software/include/platform.h']
    inputs += sorted(configured_bsp.glob('*.h'))
    if args.app == 'soc_render_benchmark' and not args.simulation:
        inputs += [ROOT/'software/drivers/benchmark_screen.c',ROOT/'software/include/benchmark_screen.h']
    inputs += game_sources
    if args.app in runtime_apps:
        inputs += [ROOT / "software/apps/game_runtime.h", ROOT / "software/include/frame_budget.h"]
    if args.app=="soc_controller":
        inputs += [ROOT/"software/include/starport_board.h",ROOT/"software/include/starport_commands.h",ROOT/"software/include/rect_list.h",ROOT/"software/include/bitblt_demo.h",ROOT/"software/include/controller.h"]
        inputs += sorted((ROOT/"software/Game-Starport/include").rglob("*.h"))
        inputs += sorted((ROOT/"software/Game-Starport/platform/pc").glob("*.h"))
        inputs += [ROOT/"software/Game-Starport/tools/build_asset_pack.py",output/"starport.spak"]
    elif args.app=="software_board":
        inputs += [ROOT/"software/include/bitblt_demo.h"]
    elif game_sources:
        inputs += sorted((ROOT / "software/include").glob("game*.h"))
    for name in drivers:
        inputs += [ROOT / f"software/drivers/{name}.c"]
        header_name = "scene" if name == "scene_bins" else name
        inputs += [ROOT / f"software/include/{header_name}.h"]
        registers = ROOT / f"software/include/{header_name}_regs.h"
        if registers.exists(): inputs.append(registers)
    inputs += sorted((bsp / "include").glob("*.h"))
    if args.app in ("soc_controller","software_board"):
        inputs += [ROOT/"software/include/video_link.h"]
        inputs += sorted((ROOT/"software/bitblt_demo").glob("*.h"))
    inputs += sorted((standalone / "driver").glob("*.h"))
    summary = {"status": "COMPILE_AND_LINK_PASS", "hardware_tested": False, "elf_arch": arch,
               "runtime_tested": False, "core_clock_hz":core_clock_hz(), "cpu_clock_hz":cpu_clock_hz(),
               "timer_clock_hz":core_clock_hz(), "commands": commands,
               "local_memory":local_memory,
               "source_sha256": {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs},
               "binary_sha256": hashlib.sha256((output / (args.app + ".bin")).read_bytes()).hexdigest(),
               "elf_sha256": hashlib.sha256(elf.read_bytes()).hexdigest()}
    (output / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"平台程序编译、BSP链接及导出通过：{elf}")


if __name__ == "__main__":
    main()
