"""Two brief liveness snapshots after restoring the final game; no FPS claim."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import socket
import time

ROOT=Path(__file__).resolve().parents[3]
p=argparse.ArgumentParser()
p.add_argument('--load',type=Path,required=True)
p.add_argument('--capture',type=Path,required=True)
p.add_argument('--output',type=Path,required=True)
a=p.parse_args()
out=a.output.resolve();out.mkdir(parents=True,exist_ok=False)
rb=json.loads((a.load/'readback.json').read_text())
assert rb['status']=='PASS'
assert hashlib.sha256((ROOT/'build/download/soc_game_live/soc_game_live.elf').read_bytes()).hexdigest()==rb['elf_sha256']
raw=ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl'
snapshots=[]
for i in range(2):
    if i:time.sleep(2)
    command=f'source {{{raw.as_posix()}}}; source {{{a.capture.resolve().as_posix()}}}; density_snapshot 0 0'
    with socket.create_connection(('127.0.0.1',16666),timeout=10) as s:
        s.settimeout(60);s.sendall(('capture {'+command+'}\x1a').encode());reply=bytearray()
        while b'\x1a' not in reply:
            data=s.recv(65536)
            if not data:raise RuntimeError('Debug connection closed')
            reply.extend(data)
    log=reply.split(b'\x1a')[0].decode(errors='replace')
    (out/f'snapshot{i}.log').write_text(log)
    assert 'DENSITY_CAPTURE_PASS' in log,log
    labels=('GAME_STATE','DISPLAY_COUNTS','ENGINE_ERRORS','FRAME_CONTROL','FRAME_HEADER','SCHEDULE')
    snap={key:[int(v,0) for v in re.search(key+r' = ([^\r\n]+)',log).group(1).split()] for key in labels}
    assert snap['GAME_STATE'][16:18]==[0x303,0x103e8],snap
    assert snap['DISPLAY_COUNTS'][1:]==[0,0] and snap['ENGINE_ERRORS']==[0,0],snap
    assert snap['FRAME_CONTROL'][:2]==[0x4652414d,1] and not snap['FRAME_CONTROL'][2]&4,snap
    assert snap['SCHEDULE']==[3,4,2,256],snap
    snapshots.append(snap)
assert snapshots[1]['GAME_STATE'][3]>snapshots[0]['GAME_STATE'][3]
assert snapshots[1]['FRAME_HEADER'][3]>snapshots[0]['FRAME_HEADER'][3]
result=dict(status='PASS',elf_sha256=rb['elf_sha256'],snapshots=snapshots,
    scope='Restored 1000 percent god-mode Alpha+KEY game; two brief snapshots show advancing logic and frames with zero error counters. Not a performance or physical HDMI acceptance test.')
(out/'summary.json').write_text(json.dumps(result,indent=2))
print('RESTORED_GAME_PASS',snapshots[0]['FRAME_HEADER'][3],snapshots[1]['FRAME_HEADER'][3])
