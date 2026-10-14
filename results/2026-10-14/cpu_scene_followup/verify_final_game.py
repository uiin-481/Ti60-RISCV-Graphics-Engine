"""Two brief state snapshots; this is not a performance or duration test."""
import hashlib
import json
from pathlib import Path
import re
import socket
import time

BASE=Path(__file__).resolve().parent;ROOT=BASE.parents[2]
OUT=BASE/'final_game_check';OUT.mkdir(exist_ok=False)
load=BASE/'final_game_load'
rb=json.loads((load/'readback.json').read_text())
assert rb['status']=='PASS'
assert hashlib.sha256((ROOT/'build/download/soc_game_live/soc_game_live.elf').read_bytes()).hexdigest()==rb['elf_sha256']
raw=ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl'
capture=BASE/'long_run_1800/capture.tcl'
def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=10) as s:
        s.settimeout(60);s.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            part=s.recv(65536)
            if not part:raise RuntimeError('OpenOCD closed')
            data.extend(part)
    text=data.split(b'\x1a')[0].decode(errors='replace')
    assert 'DENSITY_CAPTURE_PASS' in text,text
    return text
def values(text,label):
    return [int(x,0) for x in re.search(label+r' = ([^\r\n]+)',text)[1].split()]
rows=[]
for index in range(2):
    text=rpc(f'source {{{raw.as_posix()}}}; source {{{capture.as_posix()}}}; density_snapshot 0 0')
    (OUT/f'snapshot{index}.log').write_text(text)
    row={k:values(text,k) for k in ('SCHEDULE','GAME_STATE','DISPLAY_COUNTS','ENGINE_ERRORS','INPUT_STATE','FRAME_HEADER')}
    assert row['SCHEDULE']==[3,4,2,256]
    assert row['GAME_STATE'][16:18]==[0x303,65536+1000]
    assert row['GAME_STATE'][8:10]==[0,0]
    assert row['DISPLAY_COUNTS'][1:]==[0,0] and row['ENGINE_ERRORS']==[0,0]
    assert row['INPUT_STATE']==[0,0,0]
    rows.append(row)
    if index==0:time.sleep(2)
assert rows[1]['FRAME_HEADER'][3]>rows[0]['FRAME_HEADER'][3]
assert rows[1]['GAME_STATE'][3]>rows[0]['GAME_STATE'][3]
result=dict(status='PASS',elf_sha256=rb['elf_sha256'],snapshots=rows,
    scope='Two brief snapshots with GPR preservation and CPU resume; final 1000% density/god mode/default schedule, frames advancing and zero cumulative errors; no FPS, long-run, cold-start, physical-input or visual HDMI acceptance')
(OUT/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
print('FINAL_GAME_RUNNING_PASS',rows[0]['FRAME_HEADER'][3],rows[1]['FRAME_HEADER'][3])
