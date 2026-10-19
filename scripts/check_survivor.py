"""Small prototype behavior check; no RTL regression or performance sweep."""
from pathlib import Path
import json
import shutil
import subprocess

ROOT=Path(__file__).resolve().parents[1]
out=ROOT/'build/survivor_checks'
out.mkdir(parents=True,exist_ok=True)
exe=out/'survivor_checks.exe'
command=[shutil.which('gcc'),'-std=c11','-O2','-Wall','-Wextra','-Werror',
         '-I',str(ROOT/'software/include'),str(ROOT/'software/survivor/survivor.c'),
         str(ROOT/'software/survivor/survivor_scene.c'),str(ROOT/'software/drivers/gamepad_serial.c'),
         str(ROOT/'software/tests/survivor_checks.c'),'-o',str(exe)]
subprocess.run(command,check=True,timeout=30)
run=subprocess.run([str(exe)],check=True,capture_output=True,text=True,timeout=10)
(out/'summary.json').write_text(json.dumps(dict(status='PASS',scope='short prototype behavior check',
    hardware_tested=False,output=run.stdout),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(run.stdout.strip())
