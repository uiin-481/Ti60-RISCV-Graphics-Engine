"""Reproduce address-priority starvation and verify display response service."""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/display_service';OUT.mkdir(exist_ok=True)
rtl=ROOT/'rtl/bus/axi_ddr_shared.v';text=rtl.read_text()
start=text.index('    wire display_in_service=')
end=text.index('    wire allow_ar=',start)
reference=text[:start]+'    wire allow_aw=aw_held || !batch_enable || !prefer_read || !pending_ar;\n'+text[end:]
inputs=[rtl,ROOT/'sim/axi128_memory.sv',ROOT/'sim/axi_display_service_tb.sv',ROOT/'sim/axi_shared_bus.svh',Path(__file__).resolve()]
results=[]
for old in (False,True):
    folder=OUT/('reference' if old else 'current');folder.mkdir(exist_ok=True)
    source=folder/'axi_ddr_shared.v';source.write_text(reference if old else text)
    commands=[['vmap','-c'],['vlib','work'],['vlog','-sv','+incdir+'+str(ROOT/'sim'),str(source),str(inputs[1]),str(inputs[2])]]
    for i,c in enumerate(commands):
        with (folder/f'command{i}.log').open('w') as log:subprocess.run(c,cwd=folder,stdout=log,stderr=subprocess.STDOUT,check=True,timeout=120)
    for older in (0,1):
        with (folder/f'console{older}.log').open('w') as stream:
            subprocess.run(['vsim','-c','-onfinish','exit','-l',f'simulation{older}.log','work.axi_display_service_tb','-gEXPECT_STARVATION='+str(int(old)),'-gOLDER_CPU='+str(older),'-do','run -all'],cwd=folder,stdout=stream,stderr=subprocess.STDOUT,check=True,timeout=120)
        log=(folder/f'simulation{older}.log').read_text(errors='replace')
        marker='DISPLAY_STARVATION_REPRODUCED' if old else 'DISPLAY_SERVICE_PASS'
        assert marker in log and '** Fatal' not in log and '** Error' not in log,log[-3000:]
        result=next(s.strip() for s in log.splitlines() if marker in s);results.append(result);print(result)
(OUT/'summary.json').write_text(json.dumps(dict(status='PASS',results=results,
    source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs},
    scope='Production arbiter, legal write-draining memory response schedule and continuous CPU writes; old AW admission predicate reproduces starvation; current completes all 120 display beats and resumes writes. Not physical DDR timing.'),indent=2)+'\n')
