"""Check the DDR clock bridge and compare posted-write latency with the vendor reference."""
import hashlib,json,os,re,shutil,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/ddr_clock_bridge'
OUT.mkdir(parents=True,exist_ok=True)
fifo=ROOT/'vendor/soc_ddr/rtl/ddr3_controller/common/efx_fifo_v2.3/efx_fifo_wrapper.v'
front=ROOT/'vendor/soc_ddr/rtl/ddr3_controller/axi4_bus_ctl/axi4_bus_ctl.v'
old=ROOT/'vendor/soc_ddr/rtl/ddr3_controller/lb2_axi_clk.v'
new=ROOT/'rtl/bus/lb2_axi_clk.v'
inputs=[fifo,front,old,new,ROOT/'sim/ddr_clock_bridge_tb.sv',ROOT/'sim/ddr_posted_write_tb.sv',Path(__file__)]
hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
env=dict(os.environ)
def run_case(name,sources,top,marker):
    out=OUT/name;out.mkdir(exist_ok=True)
    def run(command,log):
        with (out/log).open('w',encoding='utf-8') as stream:
            subprocess.run(command,cwd=out,env=env,stdout=stream,stderr=subprocess.STDOUT,check=True,timeout=90)
    if not (out/'modelsim.ini').exists():run(['vmap','-c'],'init.log')
    if not (out/'work').exists():run(['vlib','work'],'library.log')
    run(['vlog','-sv',*map(str,sources)],'compile.log')
    (out/'run.do').write_text('onerror {quit -code 1 -force}\nvsim -voptargs=+acc -onfinish exit work.'+top+'\nrun -all\n')
    run(['vsim','-c','-l','simulation.log','-do','do run.do'],'console.log')
    log=(out/'simulation.log').read_text(encoding='utf-8',errors='replace')
    if marker not in log or '** Fatal:' in log or '** Error:' in log:raise RuntimeError('Simulation failed: '+str(out))
    return log
try:
    unit=run_case('integrity',[new,fifo,ROOT/'sim/ddr_clock_bridge_tb.sv'],'ddr_clock_bridge_tb','DDR_CLOCK_BRIDGE_PASS ')
    results={}
    for name,bridge in [('vendor_reference',old),('bounded_commands',new)]:
        log=run_case(name,[front,bridge,fifo,ROOT/'sim/ddr_posted_write_tb.sv'],'ddr_posted_write_tb','VENDOR_BRIDGE_DONE')
        rows=[dict(beats=int(a),backend_write_period_cycles=int(b),elapsed_backend_cycles=int(c),elapsed_us=int(c)/100)
              for a,b,c in re.findall(r'VENDOR_BRIDGE_READ beats=(\d+) period=(\d+) elapsed_cycles=(\d+)',log)]
        assert len(rows)==5,rows
        results[name]=rows
    a,b=results['vendor_reference'],results['bounded_commands']
    assert b[3]['elapsed_us']<a[3]['elapsed_us']/4 and b[4]['elapsed_us']<a[4]['elapsed_us']/4,results
    assert all(hashlib.sha256(Path(p).read_bytes()).hexdigest()==h for p,h in hashes.items()),'Inputs changed during simulation'
    result=dict(status='PASS',integrity=next(s.strip() for s in unit.splitlines() if 'DDR_CLOCK_BRIDGE_PASS ' in s),
                latency=results,source_sha256=hashes,
                scope='Real vendor AXI front end and actual FIFO RTL; 200/100MHz crossing with synthetic ordered backend accepting writes every 10/40/160ns and reads every 10ns. Not a physical DDR latency model. Independent-clock payload/order/full/backpressure/one-side-reset test.')
    (OUT/'summary.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(result['integrity'])
    for name,rows in results.items():print(name,[(r['backend_write_period_cycles'],r['elapsed_us']) for r in rows])
except Exception as error:
    (OUT/'summary.json').write_text(json.dumps(dict(status='FAIL',error=str(error)),indent=2))
    raise
