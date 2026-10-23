"""Focused RTL test of v4 configuration commit and HDMI transport, using ModelSim."""
from pathlib import Path
import hashlib,json,shutil,subprocess
ROOT=Path(__file__).resolve().parents[1]
SOFTWARE=ROOT.parent/'SoftwareBoard'
OUT=ROOT/'build/demo_controls_20261020/rtl'
OUT.mkdir(parents=True,exist_ok=True)
commands=[]
def run(command,name):
    r=subprocess.run(list(map(str,command)),cwd=OUT,capture_output=True,text=True,timeout=120)
    (OUT/name).write_text(r.stdout+r.stderr,encoding='utf-8')
    commands.append(dict(command=list(map(str,command)),exit_code=r.returncode))
    if r.returncode:raise RuntimeError(str(OUT/name))
bins={n:shutil.which(n) for n in ('vlib','vmap','vlog','vsim')}
assert all(bins.values()),'ModelSim required'
if not (OUT/'modelsim.ini').exists():run([bins['vmap'],'-c'],'init.log')
if not (OUT/'work').exists():run([bins['vlib'],'work'],'library.log')
sources=[ROOT/'rtl/display/video_link_tx.v',SOFTWARE/'rtl/video_link_rx.v',SOFTWARE/'rtl/hdmi_capture.v',
    ROOT/'sim/axi128_memory.sv',SOFTWARE/'sim/link_capture_tb.sv']
run([bins['vlog'],'-modelsimini','modelsim.ini','-sv','-work','work',*sources],'compile.log')
run([bins['vsim'],'-c','-modelsimini','modelsim.ini','-onfinish','exit','-l','simulation.log',
    'work.link_capture_tb','-do','onerror {quit -code 1 -force}; run -all; quit -force'],'console.log')
log=(OUT/'simulation.log').read_text(encoding='utf-8',errors='replace')
assert 'LINK_CAPTURE_PASS' in log and '** Error:' not in log and '** Fatal:' not in log,log[-3000:]
result=next(line.strip() for line in log.splitlines() if 'LINK_CAPTURE_PASS' in line)
(OUT/'summary.json').write_text(json.dumps(dict(status='PASS',hardware_tested=False,result=result,commands=commands,
    source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources}),indent=2)+'\n',encoding='utf-8')
print(result)
