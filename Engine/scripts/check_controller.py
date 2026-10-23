"""One bounded browser-encoder to firmware mode/setting parser check."""
from pathlib import Path
import hashlib
import json
import shutil
import subprocess
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/mode_switch_20261018/host'
OUT.mkdir(parents=True,exist_ok=True)
modules={name:(ROOT/f'web/controller/protocols/{name}.mjs').as_uri() for name in ('mode','game','demo')}
script='\n'.join([
    f'import {{encodeMode}} from {json.dumps(modules["mode"])};',
    f'import {{encodePacket,encodePopulation}} from {json.dumps(modules["game"])};',
    f'import {{encode,defaults,sceneDefaults}} from {json.dumps(modules["demo"])};',
    '''const bad=encodeMode('demo');bad[4]^=1;
const badDemo=encode({...defaults,count:17});badDemo[11]^=1;
const d={...defaults,count:17,size:2,mode:0};
const rows=[
 [encodeMode('game'),[1,32,0,18,0,0,0]],
 [encodePacket(2),[1,32,0,18,2,0,0]],
 [bad,[1,32,0,18,2,0,0]],
 [new Uint8Array([7,3,...encodeMode('demo')]),[0,32,0,18,0,0,0]],
 [encode(d),[0,17,0,20,0,0,0]],
 [encodeMode('game'),[1,17,0,20,0,0,0]],
 [encodePopulation(64),[1,17,0,20,0,64,0]],
 [encodePacket(8),[1,17,0,20,8,64,0]],
 [badDemo,[1,17,0,20,8,64,0]],
 [encode({...d,paused:1}),[0,17,0,84,0,0,0]],
 [encode(defaults,true),[0,32,0,18,0,0,0]],
 [encodeMode('game'),[1,32,0,18,0,0,0]]];
for(let scene=0;scene<5;scene++) {
 const c=sceneDefaults(scene),flags=c.mode|(c.size<<1)|(c.speed<<4);
 rows.push([encode(c),[0,c.count&255,c.count>>8,flags,0,0,0]]);
}
process.stdout.write(Buffer.concat(rows.map(([bytes,expected])=>Buffer.from([bytes.length,...expected,...bytes]))));'''])
node=shutil.which('node');cc=shutil.which('gcc')
assert node and cc,'Node and host GCC required'
fixture=OUT/'browser_modes.bin'
fixture.write_bytes(subprocess.run([node,'--input-type=module','-e',script],check=True,capture_output=True).stdout)
commands=[]
def run(command):
    result=subprocess.run(list(map(str,command)),capture_output=True,text=True,timeout=60)
    commands.append(dict(command=list(map(str,command)),exit_code=result.returncode,output=result.stdout+result.stderr))
    if result.returncode:raise RuntimeError(result.stdout+result.stderr)
    print(result.stdout,end='')
sources=[ROOT/p for p in ('software/drivers/controller.c','software/drivers/gamepad_serial.c',
    'software/bitblt_demo/demo.c','software/tests/controller_checks.c')]
exe=OUT/'controller_checks.exe'
run([cc,'-std=c11','-O2','-Wall','-Wextra','-Werror','-I',ROOT/'software/include',*sources,'-o',exe])
run([exe,fixture])
run([node,'--check',ROOT/'web/controller/app.mjs'])
inputs=sources+[Path(__file__).resolve(),ROOT/'software/include/controller.h',ROOT/'web/controller/app.mjs']
inputs += [ROOT/f'web/controller/protocols/{name}.mjs' for name in modules]
(OUT/'summary.json').write_text(json.dumps(dict(status='PASS',hardware_tested=False,commands=commands,
    source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}),indent=2)+'\n',encoding='utf-8')
