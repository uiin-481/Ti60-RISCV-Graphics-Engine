"""Bounded checks for link/capture, integer scaling and display height control."""
from pathlib import Path
import argparse,hashlib,json,shutil,subprocess
ROOT=Path(__file__).resolve().parents[1]
ENGINE=ROOT.parent/'Engine'
OUT=ROOT/'build/checks/rtl'
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--xsim',type=Path,default=Path('E:/Xilinx/Vivado/2018.3/bin'))
    parser.add_argument('--modelsim',type=Path,default=Path('C:/modeltech64_2020.4/win64'))
    parser.add_argument('--simulator',choices=['modelsim','xsim'],default='xsim')
    parser.add_argument('--output',type=Path,default=OUT)
    args=parser.parse_args()
    output=args.output.resolve()
    output.mkdir(parents=True,exist_ok=True)
    def run(cmd,name):
        with (output/name).open('w',encoding='utf-8') as log:
            result=subprocess.run(list(map(str,cmd)),cwd=output,stdout=log,stderr=subprocess.STDOUT,timeout=120)
        if result.returncode:raise RuntimeError(str(output/name))
    sources=[ENGINE/'rtl/display/video_timing.v',ENGINE/'rtl/display/frame_scanout.v',ENGINE/'rtl/display/video_link_tx.v',
        ENGINE/'rtl/display/display_apb.v',ENGINE/'rtl/bus/graphics_apb_decode.v',ENGINE/'sim/display_apb_tb.sv',
        ENGINE/'sim/axi128_memory.sv',*sorted((ROOT/'rtl').glob('*.v')),
        ROOT/'sim/link_capture_tb.sv',ROOT/'sim/zoom_tb.sv']
    inputs=sources+[ENGINE/'rtl/include/display_regs.vh',Path(__file__).resolve()]
    hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    if args.simulator=='modelsim':
        if not (output/'modelsim.ini').exists():run([args.modelsim/'vmap.exe','-c'],'init.log')
        if not (output/'work').exists():run([args.modelsim/'vlib.exe','work'],'library.log')
        run([args.modelsim/'vlog.exe','-sv','+incdir+'+str(ENGINE/'rtl/include'),*sources],'compile.log')
    else:
        run([args.xsim/'xvlog.bat','-sv','-i',ENGINE/'rtl/include',*sources],'compile.log')
    results=[]
    for tb,marker in [('link_capture_tb','LINK_CAPTURE_PASS'),('zoom_tb','ZOOM_PASS'),('display_apb_tb','DISPLAY_APB_PASS')]:
        if args.simulator=='modelsim':
            run([args.modelsim/'vsim.exe','-c','-onfinish','exit','-l',tb+'.log','work.'+tb,
                 '-do','onerror {quit -code 1 -force}; run -all; quit -force'],tb+'_console.log')
        else:
            run([args.xsim/'xelab.bat','--timescale','1ns/1ps','-s',tb+'_snapshot','work.'+tb],tb+'_elaborate.log')
            run([args.xsim/'xsim.bat',tb+'_snapshot','-runall','-onfinish','quit','-log',tb+'.log'],tb+'_console.log')
        text=(output/(tb+'.log')).read_text(encoding='utf-8',errors='replace')
        if marker not in text or '** Error:' in text or '** Fatal:' in text:raise RuntimeError(text[-4000:])
        results += [line for line in text.splitlines() if marker in line]
    assert hashes=={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs},'Test inputs changed while running'
    (output/'summary.json').write_text(json.dumps({'status':'PASS','results':results,'physical_hdmi_tested':False,
        'simulator':args.simulator,
        'source_sha256':hashes},indent=2)+'\n')
    print('\n'.join(results))
if __name__=='__main__':main()
