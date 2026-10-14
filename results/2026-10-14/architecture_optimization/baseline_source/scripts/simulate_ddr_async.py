"""Validate the vendor's actual AXI-to-DDR clock crossing at the board clocks."""
import hashlib
import json
from pathlib import Path
import subprocess
from board_clock import core_clock_hz

ROOT=Path(__file__).resolve().parents[1]

def main():
    out=ROOT/'build/ddr_async'; out.mkdir(parents=True,exist_ok=True)
    sources=[ROOT/'vendor/soc_ddr/rtl/ddr3_controller/lb2_axi_clk.v',
        ROOT/'vendor/soc_ddr/rtl/ddr3_controller/common/efx_fifo_v2.3/efx_fifo_wrapper.v',ROOT/'sim/ddr_async_tb.sv']
    inputs=sources+[Path(__file__),ROOT/'scripts/board_clock.py',ROOT/'board/ti60f225/board.json']
    hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    (out/'summary.json').write_text('{"status":"RUNNING"}')
    def run(command,name):
        with (out/name).open('w') as stream:
            subprocess.run(command,cwd=out,stdout=stream,stderr=subprocess.STDOUT,check=True,timeout=120)
    run(['vmap','-c'],'init.log')
    if not (out/'work').exists(): run(['vlib','work'],'library.log')
    run(['vmap','work','work'],'map.log')
    run(['vlog','-sv',*map(str,sources)],'compile.log')
    (out/'run.do').write_text('onerror {quit -code 1 -force}\n'
        f'vsim -onfinish exit work.ddr_async_tb -gCORE_CLOCK_HZ={core_clock_hz()}\nrun -all\n')
    run(['vsim','-c','-l','simulation.log','-do','do run.do'],'console.log')
    log=(out/'simulation.log').read_text(errors='replace')
    assert 'DDR_ASYNC_PASS ' in log and '** Fatal:' not in log and '** Error:' not in log
    assert all(hashlib.sha256(Path(p).read_bytes()).hexdigest()==h for p,h in hashes.items())
    result=next(line for line in log.splitlines() if 'DDR_ASYNC_PASS ' in line)
    (out/'summary.json').write_text(json.dumps(dict(status='PASS',result=result,source_sha256=hashes,
        scope='Vendor clock crossing with 100 MHz local bus, unrelated clock phase, stalls and reset; excludes DDR PHY and physical memory'),indent=2))
    print(result)

if __name__=='__main__': main()
