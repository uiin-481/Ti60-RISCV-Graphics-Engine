"""Compare gameplay and draw lists against saved source or a full-enemy projectile oracle."""
import argparse,hashlib,json,shutil,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();choice=p.add_mutually_exclusive_group(required=True)
choice.add_argument('--baseline',type=Path)
choice.add_argument('--shot-reference',action='store_true');a=p.parse_args()
out=ROOT/'build/survivor_equivalence';out.mkdir(exist_ok=True)
if a.shot_reference:
    # Replace projectile candidate enumeration with a full-enemy exact scan.
    source=(ROOT/'software/survivor/survivor.c').read_text(encoding='utf-8')
    start=source.index('static unsigned shot_contact(')
    end=source.index('/* Clip a segment',start)
    source=source[:start]+'''static unsigned shot_contact(const sv_game_t *g,const sv_shot_t *s,int32_t x,int32_t y,
                             uint32_t start,uint32_t end,uint32_t duration) {
    unsigned hit=SV_ENEMIES;int32_t earliest=INT32_MAX;
    for(unsigned j=0;j<g->target_enemies;j++) if(g->enemy[j].alive) {
        const sv_enemy_t *e=&g->enemy[j];
        int32_t x0=lerp(e->old_x,e->x,start,duration),y0=lerp(e->old_y,e->y,start,duration);
        int32_t x1=lerp(e->old_x,e->x,end,duration),y1=lerp(e->old_y,e->y,end,duration);
        if(sv_contact((x-x0)/SV_Q,(y-y0)/SV_Q,(s->x-x1)/SV_Q,(s->y-y1)/SV_Q,14)) {
            int32_t along=((x0-x)/SV_Q)*(s->vx/SV_Q)+((y0-y)/SV_Q)*(s->vy/SV_Q);
            if(along<earliest) { earliest=along;hit=j; }
        }
    }
    return hit;
}
'''+source[end:]
    reference=out/'spatial_reference.c';reference.write_text(source,encoding='utf-8')
outputs=[]
for label,source in [('before',ROOT if a.shot_reference else a.baseline.resolve()),('after',ROOT)]:
    exe=out/(label+'.exe')
    cmd=[shutil.which('gcc'),'-std=c11','-O2','-Wall','-Wextra','-Werror',
         '-I',str(source/'software/include'),'-I',str(ROOT/'software/include'),
         str(reference if a.shot_reference and label=='before' else source/'software/survivor/survivor.c'),str(source/'software/survivor/survivor_scene.c'),
         str(ROOT/'software/tests/survivor_equivalence.c'),'-o',str(exe)]
    subprocess.run(cmd,check=True,timeout=30)
    result=subprocess.run([str(exe)],check=True,capture_output=True,timeout=30).stdout
    (out/(label+'.txt')).write_bytes(result);outputs.append(result)
if outputs[0]!=outputs[1]:
    for i,(x,y) in enumerate(zip(outputs[0].splitlines(),outputs[1].splitlines())):
        if x!=y: raise RuntimeError(f'First difference at sample {i}: {x!r} != {y!r}')
    raise RuntimeError('Trace lengths differ')
summary=dict(status='PASS',samples=len(outputs[0].splitlines()),
    reference='full-enemy swept projectile scan with the same crowd-separation rules' if a.shot_reference else str(a.baseline),
    scope='64/128/256/512/4096 target enemies, fixed and variable Q8 durations, movement, attacks, pause, population changes; gameplay and draw lists',
    sha256=hashlib.sha256(outputs[1]).hexdigest())
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
print('SURVIVOR_EQUIVALENCE_PASS',summary['samples'],'samples',summary['sha256'])
