"""Compare identical pixel fixtures; retain simulation and physical boundaries."""
import hashlib
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/throughput_optimization'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):
    value=json.loads(p.read_text(encoding='utf-8'))
    assert value['status']=='PASS',p
    return value
def fixtures(record):
    return {Path(p).name:h for p,h in record['input_artifact_sha256'].items() if Path(p).suffix=='.mem'}
def compare(before,after):
    assert fixtures(before)==fixtures(after),'Different initial/expected pixel fixtures'
    index=lambda c:(c['profile'],c['count'],c['stalled'])
    original={index(c):c for c in before['configurations']}
    rows=[]
    for current in after['configurations']:
        old=original[index(current)]
        assert old['samples']==current['samples']
        assert current['mean_write_beats']==old['mean_write_beats']
        rows.append(dict(profile=current['profile'],count=current['count'],stalled=current['stalled'],
            samples=current['samples'],before_mean_ms=old['mean_ms'],after_mean_ms=current['mean_ms'],
            before_max_ms=old['max_ms'],after_max_ms=current['max_ms'],
            render_speedup=old['mean_ms']/current['mean_ms'],
            time_reduction_percent=100*(1-current['mean_ms']/old['mean_ms']),
            before_read_beats=old['mean_read_beats'],after_read_beats=current['mean_read_beats']))
    return rows

def main():
    baseline=OUT/'before/build/render_stress/summary.json'
    current=ROOT/'build/render_stress/summary.json'
    native_before=OUT/'baseline_native/build/render_stress_native/summary.json'
    native_after=ROOT/'build/render_stress_native/summary.json'
    expanded=ROOT/'build/render_stress_expanded/summary.json'
    old,new,nb,na,ex=map(read,(baseline,current,native_before,native_after,expanded))
    old_engine=OUT/'before/rtl/render/scene_engine.v'
    assert sha(old_engine)==old['source_sha256'][str(ROOT/'rtl/render/scene_engine.v')]
    assert sha(old_engine)==nb['source_sha256'][str(OUT/'baseline_native/rtl/render/scene_engine.v')]
    assert sha(OUT/'before/build/render_stress/frames.csv')==old['output_sha256'][str(ROOT/'build/render_stress/frames.csv')]
    comparisons=compare(old,new); native=compare(nb,na)
    assert all(r['after_mean_ms']<r['before_mean_ms'] for r in comparisons+native)
    pnr=ROOT/'build/board/pnr_summary.json'; board=read(pnr)
    assert board['timing']['passed']
    inputs=[baseline,current,native_before,native_after,expanded,old_engine,pnr,
        OUT/'before/build/render_stress/frames.csv',ROOT/'rtl/render/scene_engine.v',
        ROOT/'software/include/game.h',Path(__file__).resolve()]
    result=dict(status='PASS',hardware_tested=False,game_capacity=2048,
        baseline_fixtures_identical=True,native_fixtures_identical=True,
        baseline_comparison=comparisons,native_comparison=native,
        expanded_configurations=ex['configurations'],timing=board['timing'],
        source_sha256={str(p):sha(p) for p in inputs},
        scope='Same ordered sprites, colors and initial/expected memory; Engine-only timing at 100MHz. '
              'Native profile has two warm samples per configuration. CPU scene preparation, display contention '
              'and presentation waits are excluded; no physical-board FPS or stable capacity claim.')
    (OUT/'summary.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print('THROUGHPUT_OPTIMIZATION_PASS identical fixtures; physical board not tested')

if __name__=='__main__': main()
