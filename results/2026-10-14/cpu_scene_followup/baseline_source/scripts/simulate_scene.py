"""新场景路径的一次集中验证：C构表、AXI停顿、队列、缓存、真实分块RAM。"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--tile-size',type=int,choices=(32,64))
    args=parser.parse_args()
    current=json.loads((ROOT/'spec/engine.json').read_text())['layout']['TILE_SIZE']
    if args.tile_size and args.tile_size!=current:
        variant=ROOT/f'build/scene_variant_{args.tile_size}'
        files=[ROOT/'Engine.v']
        for folder in ('rtl','sim','spec','software/include'):
            files.extend(p for p in (ROOT/folder).rglob('*') if p.is_file())
        files += [ROOT/p for p in ('software/drivers/scene_bins.c','tools/generate_scene_fixtures.py',
            'tools/reference_renderer.py','tools/scene_format.py','scripts/configure_tiles.py',
            'scripts/generate_interface.py','scripts/simulate_scene.py')]
        for src in files:
            dst=variant/src.relative_to(ROOT); dst.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(src,dst)
        subprocess.run([sys.executable,str(variant/'scripts/configure_tiles.py'),str(args.tile_size)],check=True)
        subprocess.run([sys.executable,'-X','utf8',str(variant/'scripts/simulate_scene.py')],check=True)
        print(f'隔离配置结果：{variant / "build/scene_simulation/summary.json"}')
        return
    out = ROOT / "build/scene_simulation"
    out.mkdir(parents=True, exist_ok=True)
    (out / "summary.json").write_text('{"status":"RUNNING"}')
    subprocess.run([sys.executable, "-X", "utf8", str(ROOT / "tools/generate_scene_fixtures.py")], check=True)
    binaries = {n: shutil.which(n) for n in ("vlib", "vmap", "vlog", "vsim")}
    if not all(binaries.values()):
        raise RuntimeError("请将ModelSim工具加入PATH")

    def run(args, name):
        with (out / name).open("w", encoding="utf-8") as log:
            r = subprocess.run(args, cwd=out, stdout=log, stderr=subprocess.STDOUT, timeout=180)
        if r.returncode:
            raise RuntimeError(f"检查失败：{out / name}")

    ini = out / "modelsim.ini"
    if not ini.exists(): run([binaries["vmap"], "-c"], "init.log")
    if not (out / "work").exists(): run([binaries["vlib"], "work"], "library.log")
    run([binaries["vmap"], "-modelsimini", str(ini), "work", "work"], "map.log")
    sources = [ROOT / "Engine.v", *sorted((ROOT / "rtl/render").glob("*.v")),
               ROOT / "rtl/bus/axi_ddr_shared.v", ROOT / "sim/axi128_memory.sv", ROOT / "sim/scene_tb.sv"]
    inputs = sources + [ROOT / "rtl/include/engine_regs.vh", ROOT / "sim/axi_shared_bus.svh",
                       ROOT / "build/scene_fixtures/scene_config.vh", ROOT / "software/include/engine_regs.h",
                       ROOT / "software/drivers/scene_bins.c", ROOT / "software/include/scene.h",
                       ROOT / "tools/generate_scene_fixtures.py", ROOT / "tools/scene_format.py",
                       ROOT / "tools/reference_renderer.py", Path(__file__).resolve()]
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    run([binaries["vlog"], "-modelsimini", str(ini), "-sv", "+incdir+" + str(ROOT / "rtl/include"),
         "+incdir+" + str(ROOT / "sim"), "+incdir+"+str(ROOT/'build/scene_fixtures'), "-work", "work", *map(str, sources)], "compile.log")
    (out / "run.do").write_text(
        "onerror {quit -code 1 -force}\n"
        "vsim -voptargs=+acc -onfinish exit -wlf scene.wlf work.scene_tb\n"
        "log /scene_tb/engine/count /scene_tb/engine/accepted /scene_tb/engine/completed\n"
        "log /scene_tb/engine/u_scene/state /scene_tb/engine/u_scene/tx /scene_tb/engine/u_scene/ty\n"
        "log /scene_tb/engine/u_scene/cache/fs /scene_tb/engine/u_scene/cache/ls\n"
        "run -all\n")
    run([binaries["vsim"], "-c", "-modelsimini", str(ini), "-l", "simulation.log", "-do", "do run.do"], "console.log")
    log = (out / "simulation.log").read_text(encoding="utf-8", errors="replace")
    if "SCENE_PASS " not in log or "** Error:" in log or "** Fatal:" in log:
        raise RuntimeError(f"场景未通过：{out / 'simulation.log'}")
    for name, digest in hashes.items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"运行期间源码改变：{name}")
    results = [line.strip() for line in log.splitlines() if any(tag in line for tag in
        ("SCENE_CASE ","SCENE_PASS ","PIPELINE_PASS ","METADATA_PASS ","TRANSPARENT_ROW_PASS "))]
    (out / "summary.json").write_text(json.dumps(dict(status="PASS", results=results, source_sha256=hashes,
        scope="C构表和Engine RTL经共享AXI访问行为DDR；像素及保护字节逐项比较；不代表实板时序或帧率"), ensure_ascii=False, indent=2), encoding="utf-8")
    print("\n".join(results))


if __name__ == "__main__":
    main()
