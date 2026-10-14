"""以明确指定的RISC-V编译器检查驱动；不链接或生成板级固件。"""
import argparse
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--cc", required=True)
    args = parser.parse_args()
    output = ROOT / "build/results"
    output.mkdir(parents=True, exist_ok=True)
    command = [args.cc, "-march=rv32im", "-mabi=ilp32", "-std=c11", "-Wall", "-Wextra",
               "-Werror", "-ffreestanding", "-I", "software/include", "-c", "software/drivers/engine.c",
               "-o", "build/results/engine_driver.o"]
    result = subprocess.run(command, cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
    version = subprocess.run([args.cc, "--version"], stdout=subprocess.PIPE, text=True, errors="replace").stdout
    (output / "driver_compile.log").write_text(version + "\n" + repr(command) + "\n" + result.stdout +
                                               f"\nEXIT_CODE={result.returncode}\n", encoding="utf-8")
    print(f"RV32IM驱动编译退出码：{result.returncode}")
    raise SystemExit(result.returncode)
