"""验证共享AXI互连的仲裁、地址/ID、背压、错误响应和复位。"""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def main():
    output = ROOT / "build/shared_axi"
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
    sources = [ROOT / "rtl/bus/axi_ddr_shared.v", ROOT / "sim/axi128_memory.sv", ROOT / "sim/axi_ddr_shared_tb.sv", ROOT / "sim/axi_outstanding_tb.sv"]
    sources.append(ROOT / "sim/axi_priority_tb.sv")
    sources.append(ROOT / "sim/axi_urgent_direction_tb.sv")
    sources.append(ROOT / "sim/axi_request_valid_tb.sv")
    sources.append(ROOT / "sim/axi_dependency_tb.sv")
    inputs = sources + [ROOT / "sim/axi_shared_bus.svh", Path(__file__).resolve()]
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "sim"),
         "-work", "work", *map(str, sources)], "compile.log")
    logs=[]
    for top,name in [('axi_ddr_shared_tb','shared_axi'),('axi_outstanding_tb','outstanding'),('axi_priority_tb','priority'),
                     ('axi_request_valid_tb','request_valid'), ('axi_urgent_direction_tb','urgent_direction'),
                     ('axi_dependency_tb','dependency')]:
        (output/(name+'.do')).write_text('onerror {quit -code 1 -force}\n'
            f'vsim -voptargs=+acc -onfinish exit -wlf {name}.wlf work.{top}\nlog /{top}/shared_ddr/*\nrun -all\n')
        run([binaries['vsim'],'-c','-modelsimini',str(ini),'-l',name+'.log','-do','do '+name+'.do'],name+'_console.log')
        logs.append((output/(name+'.log')).read_text(encoding='utf-8',errors='replace'))
    log='\n'.join(logs)
    (output/'simulation.log').write_text(log,encoding='utf-8')
    if any(marker not in log for marker in ("SHARED_AXI_PASS ", "OUTSTANDING_PASS ", "PRIORITY_PASS ", "REQUEST_VALID_PASS ", "URGENT_DIRECTION_PASS ", "DEPENDENCY_PASS ")) or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"共享AXI仿真未通过：{output / 'simulation.log'}")
    for name, digest in hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"仿真期间输入发生变化：{name}")
    waveform = output / "shared_axi.wlf"
    if not waveform.is_file() or not waveform.stat().st_size:
        raise RuntimeError("未生成共享AXI波形")
    result = next(line.strip() for line in log.splitlines() if "SHARED_AXI_PASS " in line)
    (output / "summary.json").write_text(json.dumps({
        "status": "PASS", "result": result, "source_sha256": hashes,
        "waveform_sha256": hashlib.sha256(waveform.read_bytes()).hexdigest(),
        "scope": "两写、两/三读、持续显示优先公平性、紧急读跨写方向且保留背压AW、地址校验与原算法等价性；单AXI行为从端，未验证物理DDR、板级时序或显示带宽"
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(result)


if __name__ == "__main__":
    main()
