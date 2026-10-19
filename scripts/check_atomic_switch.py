"""One focused pixel test: delayed completed frames, geometry and HDMI metadata."""
from pathlib import Path
import hashlib,json,shutil,subprocess
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/atomic_switch_20261018/rtl'
OUT.mkdir(parents=True,exist_ok=True)
commands=[]
def run(command,name):
    result=subprocess.run(list(map(str,command)),cwd=OUT,capture_output=True,text=True,timeout=120)
    (OUT/name).write_text(result.stdout+result.stderr,encoding='utf-8')
    commands.append(dict(command=list(map(str,command)),exit_code=result.returncode))
    if result.returncode:raise RuntimeError(str(OUT/name))
bins={name:shutil.which(name) for name in ('vlib','vmap','vlog','vsim')}
assert all(bins.values()),'ModelSim required'
if not (OUT/'modelsim.ini').exists():run([bins['vmap'],'-c'],'init.log')
if not (OUT/'work').exists():run([bins['vlib'],'work'],'library.log')
run([bins['vmap'],'-modelsimini',OUT/'modelsim.ini','work','work'],'map.log')
sources=[ROOT/'rtl/display'/name for name in ('video_timing.v','frame_scanout.v','display_apb.v','video_link_tx.v')]
sources += [ROOT/'sim/atomic_switch_tb.sv']
run([bins['vlog'],'-modelsimini',OUT/'modelsim.ini','-sv','+incdir+'+str(ROOT/'rtl/include'),'-work','work',*sources],'compile.log')
(OUT/'run.do').write_text('onerror {quit -code 1 -force}\nvsim -voptargs=+acc -onfinish exit -wlf atomic_switch.wlf work.atomic_switch_tb\nrun -all\n',encoding='utf-8')
run([bins['vsim'],'-c','-modelsimini',OUT/'modelsim.ini','-l','simulation.log','-do','do run.do'],'console.log')
log=(OUT/'simulation.log').read_text(encoding='utf-8',errors='replace')
assert 'ATOMIC_SWITCH_PASS ' in log and '** Error:' not in log and '** Fatal:' not in log,log[-3000:]
inputs=sources+[ROOT/'rtl/include/display_regs.vh',Path(__file__).resolve()]
summary=dict(status='PASS',scope='Active pixels and metadata across delayed Demo/Game surface swaps; no performance sweep',
    result=next(line.strip() for line in log.splitlines() if 'ATOMIC_SWITCH_PASS ' in line),commands=commands,
    source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs})
(OUT/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
print(summary['result'])
