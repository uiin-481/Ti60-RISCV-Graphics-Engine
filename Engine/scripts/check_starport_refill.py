"""Compare a saved Starport core with the current core under identical demo inputs."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import statistics
import subprocess

ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--before',type=Path,required=True)
p.add_argument('--output',type=Path,required=True)
p.add_argument('--cc',default=shutil.which('gcc'))
a=p.parse_args()
out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
current=ROOT/'software/Game-Starport/src/core/game.c'
harness=ROOT/'software/tests/starport_refill_checks.c'
sources=[]
for label,path in [('before',a.before.resolve()),('after',current)]:
    source=path.read_text(encoding='utf-8')
    signature='static void sp_refresh_hash(sp_game *game)\n{'
    if source.count(signature)!=1:
        raise RuntimeError('Expected exactly one state-hash function')
    counter=f'audit_{label}_hash_calls'
    source=source.replace(signature,f'unsigned long long {counter};\n{signature}\n    ++{counter};')
    if label=='before':
        public=re.findall(r'^(?:sp_game_status|sp_game_phase|size_t|uint16_t|void)\s+(sp_game_\w+)\(',source,re.M)
        source=''.join(f'#define {name} before_{name}\n' for name in public)+source
    dest=out/f'{label}.c';dest.write_text(source,encoding='utf-8');sources.append(dest)
command=[a.cc,'-std=c11','-O2','-Wall','-Wextra','-Werror','-I',str(ROOT/'software/Game-Starport/include'),
         *map(str,sources),str(harness),'-o',str(out/'checks.exe')]
build=subprocess.run(command,capture_output=True,text=True,timeout=90)
(out/'build.log').write_text(build.stdout+build.stderr,encoding='utf-8')
build.check_returncode()
run=subprocess.run([str(out/'checks.exe')],capture_output=True,text=True,timeout=90)
(out/'run.log').write_text(run.stdout+run.stderr,encoding='utf-8')
run.check_returncode()
cases={}
for line in run.stdout.splitlines():
    if line.startswith('REFILL_PASS'):continue
    name,sample,before,after,bc,ac,ticks=line.split()
    cases.setdefault(name,[]).append(dict(sample=int(sample),before_ms=float(before),after_ms=float(after),
        before_hash_calls=int(bc),after_hash_calls=int(ac),compared_ticks=int(ticks)))
results={}
for name,values in cases.items():
    before=statistics.median(v['before_ms'] for v in values)
    after=statistics.median(v['after_ms'] for v in values)
    results[name]=dict(before_median_ms=before,after_median_ms=after,reduction_percent=(before-after)*100/before,samples=values)
inputs=[a.before.resolve(),current,harness,Path(__file__).resolve(),ROOT/'software/Game-Starport/include/sp/game.h',
        ROOT/'software/Game-Starport/include/sp/armored_ray.h',ROOT/'software/Game-Starport/include/sp/aligned_storage.h']
summary=dict(status='PASS',hardware_tested=False,scope='Host GCC O2; complete game storage compared byte-for-byte after every tick; alternating call order; median of seven samples. Not board FPS.',
    command=command,source_sha256={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in inputs},results=results)
(out/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='PASS',results={name:{k:v for k,v in case.items() if k!='samples'} for name,case in results.items()}),indent=2))
