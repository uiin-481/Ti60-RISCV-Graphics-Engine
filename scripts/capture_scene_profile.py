"""Read a completed paired scene-production experiment from the board."""
import argparse
import hashlib
import json
from pathlib import Path
import socket
import statistics
import struct

p=argparse.ArgumentParser();p.add_argument('--load',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
p.add_argument('--port',type=int,default=16666);a=p.parse_args()
out=a.output.resolve();out.mkdir(parents=True,exist_ok=False)
rb=json.loads((a.load/'readback.json').read_text());assert rb['status']=='PASS'
assert json.loads((a.load/'package/manifest.json').read_text())['app']=='soc_scene_profile'
dump=out/'report.bin'
command=f'poll off; halt; wait_halt 2000; dump_image {{{dump.as_posix()}}} 0xa00000 10784'
with socket.create_connection(('127.0.0.1',a.port),timeout=10) as s:
    s.settimeout(120);s.sendall(('capture {'+command+'}\x1a').encode());reply=bytearray()
    while b'\x1a' not in reply:
        part=s.recv(65536)
        if not part:raise RuntimeError('Debug connection closed')
        reply.extend(part)
(out/'capture.log').write_text(reply.split(b'\x1a')[0].decode(errors='replace'))
words=struct.unpack('<2696I',dump.read_bytes())
header=dict(zip(('magic','version','state','error','hz','repeats','completed','count'),words[:8]))
names='objects mode repeat state_hash instances refs export_ticks bin_ticks total_ticks busy_ticks cpu_ar_wait cpu_aw_wait output_hash errors'.split()
records=[dict(zip(names,words[8+i*14:8+(i+1)*14])) for i in range(header["count"])]
passed=(header['magic']==0x50524631 and header['state']==2 and header['error']==0 and header['completed']==header['count'])
expected_hz=json.loads((a.load/'package/manifest.json').read_text())['firmware_source']['core_clock_hz']
passed=passed and header['hz']==expected_hz
groups=[]
if passed:
    for count in (64,1000,1800,2048):
        same=[r for r in records if r['objects']==count]
        assert len({(r['state_hash'],r['output_hash'],r['instances'],r['refs']) for r in same})==1
        for mode in range(4):
            rows=[r for r in same if r['mode']==mode]
            assert len(rows)==header["repeats"] and not any(r['errors'] for r in rows)
            row=dict(objects=count,mode=mode,concurrent=bool(mode&1),scratch='DDR' if mode&2 else ('LOCAL' if header['version']==2 else 'APB'))
            for name in ('export_ticks','bin_ticks','total_ticks','busy_ticks','cpu_aw_wait'):
                row[name.replace('_ticks','').replace('_wait','_wait')+'_ms_mean']=statistics.mean(r[name] for r in rows)*1000/header['hz']
            groups.append(row)
result=dict(status='PASS' if passed else 'FAIL',header=header,records=records,groups=groups,
    elf_sha256=rb['elf_sha256'],hardware=json.loads((a.load/'loaded_build.json').read_text()),
    source_hashes=json.loads((a.load/'source_hashes.json').read_text()),report_sha256=hashlib.sha256(dump.read_bytes()).hexdigest(),
    scope='Frozen synthetic game states; identical tables and cache invalidation; scanout active; alternating idle/one concurrent render and CPU workspace/DDR scratch; callback service excluded')
(out/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(dict(status=result['status'],header=header,groups=groups),indent=2))
raise SystemExit(0 if passed else 1)
