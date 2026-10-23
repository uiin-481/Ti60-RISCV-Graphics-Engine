"""Bounded checks of spawning and movement at the current game resolution."""
import argparse,hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--cc',type=Path,default=Path('C:/msys64/ucrt64/bin/gcc.exe'))
p.add_argument('--output',type=Path,default=ROOT/'build/survivor_arena_checks')
a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
sources=[ROOT/'software/survivor/survivor.c',ROOT/'software/survivor/survivor_scene.c',
    ROOT/'software/tests/survivor_arena_checks.c']
command=[str(a.cc),'-std=c11','-O2','-Wall','-Wextra','-Werror','-I',str(ROOT/'software/include'),
    *map(str,sources),'-o',str(out/'checks.exe')]
subprocess.run(command,check=True,timeout=30)
result=subprocess.run([str(out/'checks.exe')],capture_output=True,text=True,timeout=10)
(out/'summary.json').write_text(json.dumps(dict(status='PASS' if result.returncode==0 else 'FAIL',
    exit_code=result.returncode,output=result.stdout+result.stderr,command=command,
    source_sha256={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in sources+[ROOT/'software/include/survivor.h']}),indent=2)+'\n')
print(result.stdout+result.stderr,end='')
raise SystemExit(result.returncode)
