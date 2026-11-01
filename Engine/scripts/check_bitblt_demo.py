"""One bounded host check: actual browser bytes and max-load scene safety."""
import hashlib,json,shutil,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
out=ROOT/'build/bitblt_checks';out.mkdir(parents=True,exist_ok=True)
node=shutil.which('node');cc=shutil.which('gcc')
if not node or not cc:raise RuntimeError('Node and host GCC required')
module=(ROOT/'web/controller/protocols/demo.mjs').as_uri()
fixture=out/'packets.bin'
js=f'''import {{encode,defaults,parseTelemetry}} from {json.dumps(module)};
const packets=[encode(defaults),encode({{...defaults,count:0}}),encode(defaults,true),encode({{...defaults,count:17,size:2}}),encode({{...defaults,count:4096,mode:1,size:3,concentrated:1,speed:2,paused:1,width:768,height:640,test:3,picture:1,color:0xf800,alpha:77}})];
const corrupt=encode(defaults);corrupt[11]^=1;
if(parseTelemetry('BLT 4096 111 600 1 2 3 4 5 0 6 0 0').size!==32||parseTelemetry('BLT 4096 111 600 1 2 3 4 5 0 6 3145728 0').size!==24)throw Error('telemetry');
process.stdout.write(Buffer.concat([Buffer.from([3,170,12]),corrupt,...packets]));'''
fixture.write_bytes(subprocess.run([node,'--input-type=module','-e',js],capture_output=True,check=True).stdout)
commands=[]
def run(cmd):
    r=subprocess.run(list(map(str,cmd)),capture_output=True,text=True,timeout=60)
    commands.append(dict(command=list(map(str,cmd)),exit_code=r.returncode,output=r.stdout+r.stderr))
    if r.returncode:raise RuntimeError(r.stdout+r.stderr)
    print(r.stdout,end='')
run([node,'--check',ROOT/'web/controller/app.mjs'])
exe=out/'checks.exe'
sources=[*sorted((ROOT/'software/bitblt_demo').glob('*.c')),ROOT/'software/drivers/scene_bins.c',ROOT/'software/tests/bitblt_demo_checks.c']
run([cc,'-std=c11','-O2','-Wall','-Wextra','-Werror','-I',ROOT/'software/include',*sources,'-o',exe])
run([exe,fixture])
(out/'summary.json').write_text(json.dumps(dict(status='PASS',hardware_tested=False,commands=commands,
    source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources}),indent=2)+'\n')
