"""执行固定压力矩阵并保存逐帧原始数据；不估计实板帧率。"""
import argparse
import csv
import hashlib
import json
import math
from pathlib import Path
import re
import statistics
import subprocess
import sys
import time
from board_clock import core_clock_hz
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/render_stress'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    global OUT
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--profile',choices=('baseline','expanded','native'),default='baseline')
    parser.add_argument('--width',type=int)
    parser.add_argument('--height',type=int)
    parser.add_argument('--counts',type=int,nargs='+')
    parser.add_argument('--frames',type=int)
    parser.add_argument('--repeats',type=int)
    parser.add_argument('--output',type=Path)
    args=parser.parse_args()
    clock_hz=core_clock_hz()
    if args.profile!='baseline': OUT=ROOT/f'build/render_stress_{args.profile}'
    custom=any(v is not None for v in (args.width,args.height,args.counts,args.frames,args.repeats))
    if custom and args.output is None:
        parser.error('Custom matrices require a separate --output directory')
    if args.output is not None: OUT=args.output.resolve()
    OUT.mkdir(parents=True,exist_ok=True)
    summary=dict(status='RUNNING',hardware_tested=False)
    save=lambda: (OUT/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    save(); started=time.monotonic()
    def run(command,name,timeout=300):
        print(name,flush=True)
        with (OUT/name).open('w',encoding='utf-8') as log:
            subprocess.run(list(map(str,command)),cwd=OUT,stdout=log,stderr=subprocess.STDOUT,timeout=timeout,check=True)
    try:
        fixture_command=[sys.executable,'-X','utf8',ROOT/'tools/generate_render_stress.py',
                         '--profile',args.profile,'--output',OUT/'fixtures']
        for flag,value in (('--width',args.width),('--height',args.height),('--frames',args.frames),('--repeats',args.repeats)):
            if value is not None: fixture_command.extend((flag,str(value)))
        if args.counts is not None: fixture_command.extend(('--counts',*map(str,args.counts)))
        run(fixture_command,'fixtures.log',3600)
        manifest=json.loads((OUT/'fixtures/manifest.json').read_text(encoding='utf-8'))
        sources=[ROOT/'Engine.v',*sorted((ROOT/'rtl/render').glob('*.v')),ROOT/'rtl/bus/axi_ddr_shared.v',
            ROOT/'sim/axi128_memory.sv',ROOT/'sim/render_stress_tb.sv']
        inputs=sources+list((ROOT/'rtl/include').glob('*.vh'))+[ROOT/'sim/axi_shared_bus.svh',
            ROOT/'software/drivers/scene_bins.c',ROOT/'software/include/scene.h',ROOT/'software/include/engine.h',
            ROOT/'software/include/engine_regs.h',ROOT/'tools/generate_render_stress.py',
            ROOT/'tools/scene_format.py',ROOT/'tools/reference_renderer.py',Path(__file__).resolve(),ROOT/'scripts/board_clock.py',ROOT/'board/ti60f225/board.json']
        hashes={str(p):sha(p) for p in inputs}
        fixture_hashes={str(p):sha(p) for p in (OUT/'fixtures').iterdir() if p.suffix in ('.mem','.vh','.txt','.json')}
        run(['vmap','-c'],'init.log'); run(['vlib','work'],'library.log'); run(['vmap','work','work'],'map.log')
        run(['vlog','-sv','+incdir+'+str(ROOT/'rtl/include'),'+incdir+'+str(ROOT/'sim'),
            '+incdir+'+str(OUT/'fixtures'),*sources],'compile.log')
        (OUT/'run.do').write_text('onerror {quit -code 1 -force}\n'
            f'vsim -onfinish exit -wlf stress.wlf work.render_stress_tb -gCORE_CLOCK_HZ={clock_hz}\nrun -all\n')
        run(['vsim','-c','-l','simulation.log','-do','do run.do'],'console.log',7200)
        log=(OUT/'simulation.log').read_text(encoding='utf-8',errors='replace')
        assert f"STRESS_PASS frames={len(manifest['cases'])} " in log and '** Fatal:' not in log and '** Error:' not in log
        metrics=[]
        pattern=r'STRESS_METRIC case=(\d+) cycles=(\d+) reads=(\d+) writes=(\d+) texture_bytes=(\d+) hits=(\d+)'
        for m in re.finditer(pattern,log):
            index,cycles,reads,writes,texture,hits=map(int,m.groups())
            assert index==len(metrics)
            case=manifest['cases'][index]
            metrics.append(dict(case=index,config=case['config'],repeat=case['repeat'],frame=case['frame'],
                count=case['count'],profile=case['profile'],stalled=case['stalled'],cycles=cycles,
                render_ms=cycles*1000/clock_hz,read_beats=reads,write_beats=writes,texture_bytes=texture,hits=hits))
        assert len(metrics)==len(manifest['cases'])
        with (OUT/'frames.csv').open('w',newline='',encoding='utf-8') as f:
            writer=csv.DictWriter(f,fieldnames=list(metrics[0]));writer.writeheader();writer.writerows(metrics)
        results=[]
        for config in manifest['configurations']:
            rows=[r for r in metrics if r['config']==config['id'] and r['frame']!=0]
            values=sorted(r['render_ms'] for r in rows)
            quantile=lambda q:values[math.ceil(len(values)*q)-1]
            cold=[r['render_ms'] for r in metrics if r['config']==config['id'] and r['frame']==0]
            mean_ms=statistics.mean(values)
            results.append(dict(**config,samples=len(values),mean_ms=mean_ms,render_fps=1000/mean_ms,
                min_ms=min(values),median_ms=statistics.median(values),
                cold_mean_ms=statistics.mean(cold),cold_max_ms=max(cold),
                p95_ms=quantile(.95),p99_ms=quantile(.99),max_ms=max(values),
                mean_read_beats=statistics.mean(r['read_beats'] for r in rows),
                mean_write_beats=statistics.mean(r['write_beats'] for r in rows),
                all_render_intervals_below_16_6667ms=all(r['cycles']*60<=clock_hz for r in rows)))
        for name,h in {**hashes,**fixture_hashes}.items(): assert sha(Path(name))==h,'Input changed: '+name
        summary.update(status='PASS',core_clock_hz=clock_hz,frames=len(metrics),checked_pixels=len(metrics)*manifest['width']*manifest['height'],
            configurations=results,test_definition={k:v for k,v in manifest.items() if k!='cases'},
            source_sha256=hashes,input_artifact_sha256=fixture_hashes,
            output_sha256={str(OUT/n):sha(OUT/n) for n in ('frames.csv','simulation.log')},
            percentile_method=f'nearest rank; {manifest["repeats"]*(manifest["frames_per_repeat"]-1)} warm frames per config; empirical percentiles are not a long-run tail guarantee',
            scope=manifest['scope'],elapsed_seconds=round(time.monotonic()-started,2))
    except Exception as e:
        summary.update(status='FAIL',error=str(e),elapsed_seconds=round(time.monotonic()-started,2));save();raise
    save(); print(f"STRESS_PASS frames={summary['frames']} pixels={summary['checked_pixels']}",flush=True)

if __name__=='__main__': main()
