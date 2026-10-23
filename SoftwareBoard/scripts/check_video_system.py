"""Full 1080p compositor/capture check with production shared AXI and CDC paths."""
import argparse,hashlib,json,subprocess,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
ENGINE=ROOT.parent/'Engine'

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--modelsim',type=Path,default=Path('C:/modeltech64_2020.4/win64'))
    p.add_argument('--simulator',choices=['modelsim','xsim'],default='xsim')
    p.add_argument('--xsim',type=Path,default=Path('E:/Xilinx/Vivado/2018.3/bin'))
    p.add_argument('--output',type=Path,default=ROOT/'build/review_20261018/video_baseline')
    a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
    def run(args,log,timeout=300):
        with (out/log).open('w',encoding='utf-8') as f:
            r=subprocess.run(list(map(str,args)),cwd=out,stdout=f,stderr=subprocess.STDOUT,timeout=timeout)
        if r.returncode:raise RuntimeError(str(out/log))
    sources=[ENGINE/'rtl/display/video_timing.v',ENGINE/'rtl/display/frame_scanout.v',ENGINE/'rtl/display/video_link_tx.v',
        ENGINE/'rtl/bus/display_read_cdc.v',ENGINE/'rtl/bus/axi_ddr_shared.v',ENGINE/'sim/axi128_memory.sv',
        *sorted((ROOT/'rtl').glob('*.v')),ROOT/'sim/video_system_tb.sv']
    inputs=sources+[ENGINE/'sim/axi_shared_bus.svh',Path(__file__)]
    hashes={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in inputs}
    started=time.monotonic()
    if a.simulator=='modelsim':
        if not (out/'modelsim.ini').exists():run([a.modelsim/'vmap.exe','-c'],'init.log')
        if not (out/'work').exists():run([a.modelsim/'vlib.exe','work'],'library.log')
        run([a.modelsim/'vlog.exe','-sv','+incdir+'+str(ENGINE/'sim'),*sources],'compile.log')
        run([a.modelsim/'vsim.exe','-c','-onfinish','exit','-l','simulation.log','work.video_system_tb',
             '-do','onerror {quit -code 1 -force}; run -all; quit -force'],'console.log',900)
    else:
        run([a.xsim/'xvlog.bat','-sv','-i',ENGINE/'sim',*sources],'compile.log')
        run([a.xsim/'xelab.bat','--timescale','1ns/1ps','-s','video_snapshot','work.video_system_tb'],'elaborate.log')
        run([a.xsim/'xsim.bat','video_snapshot','-runall','-onfinish','quit','-log','simulation.log'],'console.log',900)
    log=(out/'simulation.log').read_text(encoding='utf-8',errors='replace')
    passed='VIDEO_SYSTEM_PASS' in log and '** Error:' not in log and '** Fatal:' not in log
    if hashes!={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in inputs}:
        raise RuntimeError('Test inputs changed while running')
    (out/'summary.json').write_text(json.dumps(dict(status='PASS' if passed else 'FAIL',
        elapsed_seconds=time.monotonic()-started,physical_hdmi_tested=False,simulator=a.simulator,
        results=[line for line in log.splitlines() if 'VIDEO_' in line],
        source_sha256=hashes),indent=2)+'\n')
    if not passed:raise RuntimeError(str(out/'simulation.log'))
    print('\n'.join(line for line in log.splitlines() if 'VIDEO_' in line))

if __name__=='__main__':main()
