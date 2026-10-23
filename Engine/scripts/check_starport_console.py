"""Run actual browser command bytes through the FPGA parser and Starport core."""
from pathlib import Path
import hashlib
import json
import shutil
import subprocess

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/starport_console/host'
OUT.mkdir(parents=True,exist_ok=True)
commands=[('help 2',1),('god on',0),('god on',1),('spawn chaser 12',1),
          ('spawn stealth 84',1),('spawn sprinter 1',0),('spawn chaser 97',0),
          ('demo on',1),('demo count 97',0),('demo off',1),('weapon bolt pierce',1),
          ('upgrade damage 2',1),('evolve reset',1),('evolve preset plasma',1),('boss spawn',1),
          ('boss phase 3',1),('boss status',1),('status',1),
          ('upgrade damage 999999999999999999999',0),('boss phase 4',0),
          ('god on trailing argument',0),('help '+('x'*80),0)]
module=(ROOT/'web/controller/protocols/game.mjs').as_uri()
js=f'import {{encodeCommand}} from {json.dumps(module)};\nconst cases={json.dumps(commands)};\n'
js+='process.stdout.write(Buffer.concat(cases.map(([line,ok],i)=>{const p=encodeCommand(line,i+1);return Buffer.from([p.length,ok,...p]);})));'
node=shutil.which('node');cc=shutil.which('gcc');assert node and cc
fixture=OUT/'browser_commands.bin'
fixture.write_bytes(subprocess.run([node,'--input-type=module','-e',js],capture_output=True,check=True).stdout)
sources=[ROOT/p for p in ['software/drivers/controller.c','software/drivers/gamepad_serial.c',
    'software/bitblt_demo/demo.c','software/Game-Starport/src/core/game.c',
    'software/Game-Starport/src/core/demo_console.c','software/tests/starport_console_checks.c']]
exe=OUT/'console_checks.exe'
subprocess.run([cc,'-std=c11','-O2','-Wall','-Wextra','-Werror','-I',str(ROOT/'software/include'),
    '-I',str(ROOT/'software/Game-Starport/include'),*map(str,sources),'-o',str(exe)],check=True)
run=subprocess.run([str(exe),str(fixture)],capture_output=True,text=True)
if run.returncode: raise RuntimeError(run.stdout+run.stderr)
print(run.stdout,end='')
inputs=sources+[Path(__file__).resolve(),ROOT/'software/include/controller.h',ROOT/'web/controller/protocols/game.mjs']
(OUT/'summary.json').write_text(json.dumps(dict(status='PASS',hardware_tested=False,
    output=run.stdout,source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}),indent=2)+'\n')
