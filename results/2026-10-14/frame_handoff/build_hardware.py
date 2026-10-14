"""Build an immutable snapshot of the frame handoff hardware in an isolated tree."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'scripts'))
from build_board import source_hashes

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--revision',required=True);args=parser.parse_args()
    work=ROOT/'build'/('frame_handoff_'+args.revision)
    out=Path(__file__).parent/('hardware_'+args.revision)
    work.mkdir(parents=True,exist_ok=False);out.mkdir(parents=True,exist_ok=False)
    copied={}
    for name,digest in source_hashes().items():
        source=Path(name);relative=source.relative_to(ROOT)
        target=work/relative;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(source,target)
        assert hashlib.sha256(target.read_bytes()).hexdigest()==digest
        copied[relative.as_posix()]=digest
    helpers=['scripts/build_board.py','scripts/build_board_reference.py','scripts/prepare_board_constraints.py',
        'scripts/board_clock.py','board/ti60f225/board.json','results/2026-10-13/game_1000_optimization/archive_hardware.py']
    for name in helpers:
        target=work/name;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(ROOT/name,target)
    (out/'inputs.json').write_text(json.dumps(dict(workspace=str(work),hardware_source_sha256=copied),indent=2))
    for step in ('interface','map','constraints','pnr','pgm','archive'):
        (out/'status.json').write_text(json.dumps(dict(status='BUILDING',step=step)))
        if step=='constraints':command=[sys.executable,'-X','utf8',str(work/'scripts/prepare_board_constraints.py')]
        elif step=='archive':command=[sys.executable,'-X','utf8',str(work/helpers[-1]),str(out/'hardware')]
        else:command=[sys.executable,'-X','utf8',str(work/'scripts/build_board.py'),'--efinity','E:/Efinity/2026.1','--flow',step]
        print('START',step,flush=True)
        result=subprocess.run(command,cwd=work)
        if result.returncode:
            (out/'status.json').write_text(json.dumps(dict(status='FAIL',step=step,exit_code=result.returncode)))
            raise SystemExit(result.returncode)
    (out/'status.json').write_text(json.dumps(dict(status='BUILT_NOT_BOARD_TESTED')))

if __name__=='__main__':main()
