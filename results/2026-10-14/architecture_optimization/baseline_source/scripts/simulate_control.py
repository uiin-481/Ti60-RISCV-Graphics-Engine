"""Run one targeted cache-policy or platform-control RTL testbench."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT=Path(__file__).resolve().parents[1]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('suite',choices=('cache','platform'))
    args=parser.parse_args()
    top={'cache':'cache_policy_tb','platform':'platform_tb'}[args.suite]
    rtl={'cache':'render/texture_cache.v','platform':'system/platform_apb.v'}[args.suite]
    out=ROOT/'build'/top; out.mkdir(parents=True,exist_ok=True)
    summary=out/'summary.json'; summary.write_text('{"status":"RUNNING"}')
    sources=[ROOT/'rtl'/rtl,ROOT/'sim'/f'{top}.sv']
    if args.suite=='platform': sources.insert(1,ROOT/'rtl/bus/graphics_apb_decode.v')
    inputs=sources+[Path(__file__).resolve(),ROOT/'rtl/include/platform_regs.vh']
    hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    def run(name,arguments,log):
        executable=shutil.which(name)
        if not executable: raise RuntimeError(f'Missing {name}')
        with (out/log).open('w',encoding='utf-8') as f:
            subprocess.run([executable,*arguments],cwd=out,stdout=f,stderr=subprocess.STDOUT,check=True,timeout=120)
    try:
        if not (out/'modelsim.ini').exists(): run('vmap',['-c'],'init.log')
        if not (out/'work').exists(): run('vlib',['work'],'library.log')
        run('vmap',['work','work'],'map.log')
        run('vlog',['-sv','+incdir+'+str(ROOT/'rtl/include'),*map(str,sources)],'compile.log')
        wave=out/'run.wlf'
        wave.unlink(missing_ok=True)
        (out/'run.do').write_text(f'onerror {{quit -code 1 -force}}\nvsim -voptargs=+acc -onfinish exit -wlf run.wlf work.{top}\nlog /{top}/*\nrun -all\n')
        run('vsim',['-c','-l','simulation.log','-do','do run.do'],'console.log')
        log=(out/'simulation.log').read_text(errors='replace')
        marker=args.suite.upper()+'_PASS '
        assert marker in log and '** Fatal:' not in log and '** Error:' not in log
        assert all(hashlib.sha256(Path(p).read_bytes()).hexdigest()==h for p,h in hashes.items())
        result=next(line for line in log.splitlines() if marker in line)
        summary.write_text(json.dumps(dict(status='PASS',result=result,source_sha256=hashes,
            waveform_sha256=hashlib.sha256(wave.read_bytes()).hexdigest()),indent=2))
        print(result)
    except Exception as e:
        summary.write_text(json.dumps(dict(status='FAILED',reason=str(e))))
        raise

if __name__=='__main__': main()
