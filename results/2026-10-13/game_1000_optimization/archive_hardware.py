"""Archive a completed, timing-clean build and verify its inputs and outputs."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil

root=Path(__file__).resolve().parents[3]
parser=argparse.ArgumentParser()
parser.add_argument('output',type=Path)
args=parser.parse_args()
out=args.output.resolve()
build=root/'build/board'
pnr=json.loads((build/'pnr_summary.json').read_text())
pgm=json.loads((build/'pgm_summary.json').read_text())
assert pnr['status']=='PASS' and pnr['timing']['passed']
assert pgm['status']=='PASS' and pgm['source_sha256']==pnr['source_sha256']
assert (build/'ti60_board_top.bit').stat().st_mtime>=pgm['started_unix']
for record in (pnr,pgm):
    for field in ('source_sha256','output_sha256'):
        for name,digest in record[field].items():
            assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest,name
saved=out/'verified_build'
saved.mkdir(parents=True,exist_ok=False)
for name in pnr['source_sha256']:
    source=Path(name); dest=saved/'source'/source.relative_to(root)
    dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(source,dest)
for name in ('map_summary.json','pnr_summary.json','pgm_summary.json','map.log','pnr.log','pgm.log',
             'ti60_board_top.bit','ti60_board_top.hex','ti60_board_top.map.rpt',
             'ti60_board_top.place.rpt','ti60_board_top.route.rpt','ti60_board_top.timing.rpt',
             'ti60_board_top.hier_util.rpt'):
    shutil.copy2(build/name,saved/name)
hashes={p.relative_to(out).as_posix():hashlib.sha256(p.read_bytes()).hexdigest()
        for p in sorted(saved.rglob('*')) if p.is_file()}
(out/'sha256_manifest.json').write_text(json.dumps(hashes,indent=2)+'\n')
print('HARDWARE_ARCHIVE_PASS',out, 'files=',len(hashes))
print('setup_min_ns=',min(x['slack_ns'] for x in pnr['timing']['setup']),
      'hold_min_ns=',min(x['slack_ns'] for x in pnr['timing']['hold']))
