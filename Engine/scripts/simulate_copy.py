"""验证矩形复制、裁剪、重叠和AXI错误处理。"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--skip-math", action="store_true", help="混合算术未修改时跳过其独立穷举")
    parser.add_argument("--rect-list", action="store_true")
    parser.add_argument("--continuous-read", action="store_true", help="连续供数并检查背景流水满速接收")
    parser.add_argument("--late-read-error", action="store_true", help="长读突发在末拍报错，检查在途混合结果的隔离")
    parser.add_argument("--perf", action="store_true", help="内存模型加入固定读延迟与流水写响应，输出访存重叠周期数")
    parser.add_argument("--read-queue", type=int, default=0, help="内存模型最多同时接受的读请求数（0为一次一笔）")
    args = parser.parse_args()
    output = ROOT / ("build/rect_list_simulation" if args.rect_list else "build/copy_simulation")
    if args.continuous_read or args.late_read_error or args.perf or args.read_queue:
        output=output.with_name(output.name+('_stream' if args.continuous_read else '')+('_late_error' if args.late_read_error else '')+('_perf' if args.perf else '')+(f'_rq{args.read_queue}' if args.read_queue else ''))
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
    sources = [ROOT / "rtl/bus/axi_ddr_shared.v", ROOT / "sim/axi128_memory.sv", ROOT / "sim/copy_tb.sv", ROOT / "sim/blend_rgb565_tb.sv", ROOT / "Engine.v", *sorted((ROOT / "rtl/render").glob("*.v"))]
    inputs = sources + [ROOT / "sim/axi_shared_bus.svh", Path(__file__).resolve(), ROOT / "rtl/include/engine_regs.vh", ROOT / "tools/generate_copy_fixtures.py", ROOT / "tools/reference_renderer.py"]
    inputs += sorted((ROOT / "build/copy_fixtures").glob("*"))
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+define+COPY_PREFETCH_CHECK", "+incdir+" + str(ROOT / "sim"), "+incdir+" + str(ROOT / "rtl/include"),
         "-work", "work", *map(str, sources)], "compile.log")
    log_parts=[]
    tests=[] if args.skip_math else [('blend_rgb565_tb','blend_math','')]
    tests.append(('copy_tb','copy',f'+CASES={case_count}'+(' -gRECT_LIST_MODE=1' if args.rect_list else '')+
                  (' -gCONTINUOUS_READ=1' if args.continuous_read else '')+(' -gLATE_READ_ERROR=1' if args.late_read_error else '')+(' -gPERF_MODEL=1' if args.perf else '')+(f' -gREAD_QUEUE={args.read_queue}' if args.read_queue else '')))
    for top,name,parameters in tests:
        (output / (name+'.do')).write_text(
            "onerror {quit -code 1 -force}\n"
            f"vsim -voptargs=+acc -onfinish exit -wlf {name}.wlf work.{top} {parameters}\n"
            f"log /{top}/*\nrun -all\n",encoding='utf-8')
        run([binaries['vsim'],'-c','-modelsimini',str(ini),'-l',name+'.log','-do','do '+name+'.do'],name+'_console.log')
        log_parts.append((output/(name+'.log')).read_text(encoding='utf-8',errors='replace'))
    log='\n'.join(log_parts)
    (output/'simulation.log').write_text(log,encoding='utf-8')
    if (not args.skip_math and "BLEND_MATH_PASS checks=1048576" not in log) or "COPY_PASS " not in log or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"复制/裁剪仿真未通过：{output / 'simulation.log'}")
    for name, digest in hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    waveform = output / "copy.wlf"
    if not waveform.is_file() or not waveform.stat().st_size:
        raise RuntimeError("未生成复制/裁剪波形")
    result = next(line.strip() for line in log.splitlines() if "COPY_PASS " in line)
    perf = next((line.strip("# ").strip() for line in log.splitlines() if "COPY_PERF " in line), "")
    (output / "summary.json").write_text(json.dumps({
        "status": "PASS", "result": result, "perf": perf, "blend_arithmetic_cases": 0 if args.skip_math else 1048576, "source_sha256": hashes,
        "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
        "scope": "CPU端空闲、Engine经共享AXI访问行为内存；未验证物理DDR或显示带宽"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(result)


if __name__ == "__main__":
    main()
