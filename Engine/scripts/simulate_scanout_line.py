"""Check full-line burst boundaries and reproduce the old round-trip deadline loss."""
import argparse,hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--output',type=Path,default=ROOT/'build/scanout_line_dma')
OUT=parser.parse_args().output.resolve()
OUT.mkdir(parents=True,exist_ok=True)
source=ROOT/'rtl/display/frame_scanout.v'
text=source.read_text(encoding='utf-8')
new='wire [31:0] planned=line_left<page_left ? line_left : page_left;'
assert text.count(new)==1
reference=text.replace('module frame_scanout #','module frame_scanout_16beat_reference #').replace(new,
 'wire [31:0] part=line_left<16 ? line_left : 16;\n    wire [31:0] planned=part<page_left ? part : page_left;')
(OUT/'reference.v').write_text(reference,encoding='utf-8')
def run(command,name):
 with (OUT/name).open('w') as log:
  subprocess.run(list(map(str,command)),cwd=OUT,stdout=log,stderr=subprocess.STDOUT,check=True,timeout=180)
run(['vmap','-c'],'init.log');run(['vlib','work'],'library.log')
inputs=[source,ROOT/'rtl/display/video_timing.v',ROOT/'rtl/bus/display_read_cdc.v',ROOT/'sim/scanout_line_dma_tb.sv',Path(__file__).resolve()]
hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
run(['vlog','-sv',*inputs[:-1],OUT/'reference.v'],'compile.log')
run(['vsim','-c','-onfinish','exit','-l','simulation.log','work.scanout_line_dma_tb','-do','run -all'],'console.log')
log=(OUT/'simulation.log').read_text(errors='replace')
assert 'SCANOUT_LINE_DMA_PASS' in log and '** Fatal' not in log and '** Error' not in log,log[-2000:]
assert hashes=={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs},'Test inputs changed while running'
result=dict(status='PASS',results=[s.strip() for s in log.splitlines() if '_PASS' in s],
 source_sha256=hashes,
 scope='Production scanout through production dual-clock read bridge at 148.5/200 MHz; actual line RAM data and 4 KiB splits, 256-beat encoding; synthetic per-transaction latency old/new regression, not board timing')
(OUT/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
print('\n'.join(result['results']))
