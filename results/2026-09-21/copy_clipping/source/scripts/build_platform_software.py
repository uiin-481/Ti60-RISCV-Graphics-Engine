"""使用原厂启动代码、BSP和链接脚本构建RV32IM最小平台程序。"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess

from build_board_reference import REFERENCE

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--cc", type=Path, required=True)
    parser.add_argument("--reference", type=Path, default=REFERENCE)
    parser.add_argument("--app", choices=["platform_probe", "soc_fill_smoke"], default="platform_probe")
    args = parser.parse_args()
    cc = args.cc.resolve()
    prefix = cc.name.removesuffix("gcc.exe")
    software = args.reference.resolve() / "par/ddr_demo_ti60/embedded_sw/soc"
    bsp = software / "bsp/efinix/EfxSapphireSoc"
    standalone = software / "software/standalone"
    output = ROOT / "build/platform_software" / args.app
    output.mkdir(parents=True, exist_ok=True)
    (output / "summary.json").write_text('{"status": "BUILDING", "hardware_tested": false}', encoding="utf-8")
    source = ROOT / "software/apps" / args.app / "main.c"
    start = standalone / "common/start.S"
    linker = bsp / "linker/default.ld"
    # 沿用BSP声明的RV32IM/ILP32。GNU ISA 2.2包含此启动代码使用的CSR指令。
    flags = ["-march=rv32im", "-mabi=ilp32", "-misa-spec=2.2", "-std=gnu11",
             "-Os", "-g", "-ffreestanding", "-ffunction-sections", "-fdata-sections",
             "-DUSE_GP", "-DNO_LIBC_INIT_ARRAY", "-Wall", "-Wextra", "-Werror",
             "-isystem", str(bsp / "include"), "-isystem", str(standalone / "driver"),
             "-I", str(ROOT / "software/include")]
    commands = []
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
        if args.app == "soc_fill_smoke":
            driver = ROOT / "software/drivers/engine.c"
            run([str(cc), *flags, "-c", str(driver), "-o", str(output / "engine.o")])
            objects.append(str(output / "engine.o"))
        elf = output / (args.app + ".elf")
        # 本程序没有C库或构造函数依赖，按BSP支持的freestanding启动方式链接。
        run([str(cc), "-march=rv32im", "-mabi=ilp32", "-nostdlib",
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
    inputs = [source, start, linker, Path(__file__).resolve()]
    if args.app == "soc_fill_smoke":
        inputs += [driver, ROOT / "software/include/engine.h", ROOT / "software/include/engine_regs.h"]
    inputs += sorted((bsp / "include").glob("*.h"))
    inputs += sorted((standalone / "driver").glob("*.h"))
    summary = {"status": "COMPILE_AND_LINK_PASS", "hardware_tested": False, "elf_arch": arch,
               "runtime_tested": False, "commands": commands,
               "source_sha256": {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs},
               "binary_sha256": hashlib.sha256((output / (args.app + ".bin")).read_bytes()).hexdigest(),
               "elf_sha256": hashlib.sha256(elf.read_bytes()).hexdigest()}
    (output / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"平台程序编译、BSP链接及导出通过：{elf}")


if __name__ == "__main__":
    main()
