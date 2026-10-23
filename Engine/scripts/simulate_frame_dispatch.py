"""Bounded frame-controller test; no CPU instruction simulation."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
from board_clock import core_clock_hz

ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser();parser.add_argument('--system',action='store_true');parser.add_argument('--rect-list',action='store_true');args=parser.parse_args()
if args.rect_list and not args.system: parser.error('--rect-list requires --system')
top='frame_system_tb' if args.system else 'frame_dispatch_tb'
marker='FRAME_SYSTEM_PASS ' if args.system else 'FRAME_DISPATCH_PASS '
out=ROOT/'build'/('frame_rect_list_tb' if args.rect_list else top)
out.mkdir(parents=True,exist_ok=True)
sources=[ROOT/'rtl/bus/frame_dispatch.v',ROOT/'sim'/f'{top}.sv']
if args.system: sources += [ROOT/'Engine.v',*sorted((ROOT/'rtl/render').glob('*.v')),ROOT/'rtl/bus/axi_ddr_shared.v',ROOT/'rtl/bus/graphics_apb_decode.v',ROOT/'rtl/bus/display_apb_cdc.v',ROOT/'rtl/bus/display_read_cdc.v',ROOT/'rtl/display/display_apb.v',ROOT/'rtl/display/frame_scanout.v',ROOT/'rtl/display/video_timing.v',ROOT/'rtl/system/platform_apb.v',ROOT/'sim/axi128_memory.sv']
inputs=sources+[Path(__file__).resolve(),ROOT/'sim/axi_shared_bus.svh',*sorted((ROOT/'rtl/include').glob('*.vh'))]
if args.system: inputs += [ROOT/'scripts/board_clock.py',ROOT/'board/ti60f225/board.json']
hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
summary=out/'summary.json'
summary.write_text('{"status":"RUNNING"}')
def run(name,args,log):
    executable=shutil.which(name)
    if not executable: raise RuntimeError(f'Missing {name}')
    with (out/log).open('w') as stream:
        subprocess.run([executable,*args],cwd=out,stdout=stream,stderr=subprocess.STDOUT,check=True,timeout=60)
try:
    if not (out/'modelsim.ini').exists():run('vmap',['-c'],'init.log')
    if not (out/'work').exists():run('vlib',['work'],'library.log')
    run('vmap',['work','work'],'map.log')
    run('vlog',['-sv','+incdir+'+str(ROOT/'sim'),'+incdir+'+str(ROOT/'rtl/include'),*map(str,sources)],'compile.log')
    parameters=f' -gCORE_CLOCK_HZ={core_clock_hz()} -gPIXEL_CLOCK_HZ=74250000' if args.system else ''
    if args.rect_list: parameters+=' -gRECT_LIST_MODE=1'
    (out/'run.do').write_text('onerror {quit -code 1 -force}\nvsim -onfinish exit work.'+top+parameters+'\nrun -all\n')
    run('vsim',['-c','-l','simulation.log','-do','do run.do'],'console.log')
    log=(out/'simulation.log').read_text()
    assert marker in log and '** Fatal:' not in log and '** Error:' not in log
    assert all(hashlib.sha256(Path(p).read_bytes()).hexdigest()==h for p,h in hashes.items())
    result=next(line for line in log.splitlines() if marker in line)
    summary.write_text(json.dumps(dict(status='PASS',result=result,source_sha256=hashes,
        core_clock_hz=core_clock_hz() if args.system else None,
        pixel_clock_hz=74250000 if args.system else None),indent=2))
    print(result)
except Exception as error:
    summary.write_text(json.dumps(dict(status='FAILED',reason=str(error)),indent=2))
    raise
