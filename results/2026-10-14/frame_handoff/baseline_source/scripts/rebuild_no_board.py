"""在全新目录重建整板、四份游戏/测速固件和2048压力固件，不复制构建缓存。"""
import argparse
from datetime import datetime
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import time
from build_board_reference import REFERENCE
from build_system import HDMI_REFERENCE
ROOT=Path(__file__).resolve().parents[1]

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--efinity',type=Path,required=True)
    parser.add_argument('--cc',type=Path,required=True)
    args=parser.parse_args()
    out=ROOT/'build/rebuild'/datetime.now().strftime('%Y%m%d_%H%M%S_%f')
    checkout=out/'workspace/Engine'; checkout.mkdir(parents=True)
    reference=out/'workspace'/REFERENCE.relative_to(ROOT.parent)
    hashes={}; steps=[]; started=time.monotonic()
    def copy(src,dst):
        dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
        hashes[str(src)]=sha(src)
        assert sha(dst)==hashes[str(src)]
    for src in ROOT.rglob('*'):
        relative=src.relative_to(ROOT)
        if any(p in ('build','results','.git','__pycache__','outflow','work') for p in relative.parts): continue
        if src.is_file(): copy(src,checkout/relative)
    relative_project=Path('par/ddr_demo_ti60')
    needed=[REFERENCE/relative_project/'embedded_sw/soc/bsp',
        REFERENCE/relative_project/'embedded_sw/soc/software/standalone/driver',
        REFERENCE/relative_project/'embedded_sw/soc/software/standalone/common/start.S',
        REFERENCE/relative_project/'embedded_sw/soc/cpu0.yaml',
        REFERENCE/relative_project/'ddr_demo_ti60.peri.xml',
        REFERENCE/relative_project/'ip/soc/source/hardware/netlist/source_modelsim']
    for item in needed:
        for src in ([item] if item.is_file() else item.rglob('*')):
            if src.is_file() and '__pycache__' not in src.parts:copy(src,reference/src.relative_to(REFERENCE))
    copy(HDMI_REFERENCE/'hdmi_tx.peri.xml',out/'workspace'/HDMI_REFERENCE.relative_to(ROOT.parent)/'hdmi_tx.peri.xml')
    for name in ('FPGA二维图形加速器_完整方案.md','FPGA二维图形加速器_任务清单.md'):
        copy(ROOT.parent/name,out/'workspace'/name)
    record=dict(status='RUNNING',hardware_tested=False,workspace=str(checkout),source_sha256=hashes,steps=steps)
    report=out/'summary.json'
    save=lambda:report.write_text(json.dumps(record,ensure_ascii=False,indent=2),encoding='utf-8')
    save();print(f'Clean rebuild: {out}',flush=True)
    def run(script,parameters=()):
        command=[sys.executable,'-X','utf8',str(checkout/'scripts'/script),*map(str,parameters)]
        index=len(steps);print(f'{index+1}: {script} {" ".join(map(str,parameters))}',flush=True)
        log=out/f'{index+1:02d}_{Path(script).stem}.log';t=time.monotonic()
        with log.open('w',encoding='utf-8') as f:
            result=subprocess.run(command,cwd=checkout,stdout=f,stderr=subprocess.STDOUT)
        steps.append(dict(command=command,exit_code=result.returncode,log=str(log),elapsed_seconds=round(time.monotonic()-t,2)))
        save()
        if result.returncode:raise RuntimeError(f'Clean rebuild failed: {log}')
    try:
        # The formal peripheral XML is a circuit source, not a cached build.
        # Regenerate it only when board.json changes, before freezing sources.
        for flow in ('interface','map'):
            run('build_board.py',('--efinity',args.efinity,'--flow',flow))
        run('prepare_board_constraints.py')
        for flow in ('pnr','pgm'):
            run('build_board.py',('--efinity',args.efinity,'--flow',flow))
        comparisons=[]
        for app in ('soc_game_live','soc_render_benchmark','soc_game_stress'):
            for simulation in ((False,) if app=='soc_game_stress' else (False,True)):
                parameters=['--cc',args.cc,'--app',app]+(['--simulation'] if simulation else [])
                if app=='soc_game_stress':parameters+=['--stress-count','2048']
                run('build_platform_software.py',parameters)
                folder=app+('_sim' if simulation else '')
                new=checkout/'build/platform_software'/folder/(app+'.bin')
                old=ROOT/'build/platform_software'/folder/(app+'.bin')
                comparisons.append(dict(app=folder,binary_sha256=sha(new),matches_current=sha(new)==sha(old)))
            run('package_firmware.py',('--app',app))
        if not all(c['matches_current'] for c in comparisons):raise RuntimeError('Clean firmware binary differs from current firmware')
        pnr=json.loads((checkout/'build/board/pnr_summary.json').read_text())
        assert pnr['status']=='PASS' and pnr['timing']['passed']
        outputs=[checkout/'build/board/ti60_board_top.hex',checkout/'build/board/pnr_summary.json',checkout/'build/board/pgm_summary.json']
        for app in ('soc_game_live','soc_render_benchmark','soc_game_stress'):
            outputs.extend(p for p in (checkout/'build/download'/app).iterdir() if p.is_file())
        record.update(status='PASS',firmware_comparisons=comparisons,
            original_bitstream_sha256=sha(ROOT/'build/board/ti60_board_top.hex'),
            rebuilt_bitstream_sha256=sha(checkout/'build/board/ti60_board_top.hex'),
            timing=pnr['timing'],output_sha256={str(p):sha(p) for p in outputs},
            scope='Clean source checkout, board interface/map/PNR/PGM and production/simulation firmware; no physical device')
    except Exception as e:
        record.update(status='FAIL',error=str(e));save();raise
    finally:
        record['elapsed_seconds']=round(time.monotonic()-started,2);save()
    (ROOT/'build/rebuild/latest.json').write_text(json.dumps(dict(summary=str(report)),indent=2))
    print('CLEAN_REBUILD_PASS',flush=True)

if __name__=='__main__':main()
