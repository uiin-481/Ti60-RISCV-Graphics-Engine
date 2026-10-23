"""Small prototype behavior check; no RTL regression or performance sweep."""
from pathlib import Path
import json
import hashlib
import shutil
import subprocess

ROOT=Path(__file__).resolve().parents[1]
out=ROOT/'build/survivor_checks'
out.mkdir(parents=True,exist_ok=True)
exe=out/'survivor_checks.exe'
sources=[ROOT/'software/survivor/survivor.c',ROOT/'software/survivor/survivor_scene.c',
         ROOT/'software/tests/survivor_checks.c']
inputs=sources+[ROOT/'software/include'/name for name in ('survivor.h','scene.h','engine.h','engine_regs.h')]+[Path(__file__).resolve()]
command=[shutil.which('gcc'),'-std=c11','-O2','-Wall','-Wextra','-Werror',
         '-I',str(ROOT/'software/include'),*map(str,sources),'-o',str(exe)]
summary=dict(status='RUNNING',scope='retained survivor prototype behavior; production serial checked separately',
    hardware_tested=False,command=command,source_sha256={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in inputs})
def save():
    (out/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
save()
try:
    build=subprocess.run(command,capture_output=True,text=True,timeout=30)
    summary['build_output']=build.stdout+build.stderr
    build.check_returncode()
    run=subprocess.run([str(exe)],capture_output=True,text=True,timeout=10)
    summary['output']=run.stdout+run.stderr
    run.check_returncode()
    for path,digest in summary['source_sha256'].items():
        if hashlib.sha256(Path(path).read_bytes()).hexdigest()!=digest:
            raise RuntimeError(f'Source changed during verification: {path}')
    summary['status']='PASS'
    print(run.stdout.strip())
except Exception as error:
    summary['status']='FAIL';summary['error']=str(error)
    raise
finally:
    save()
