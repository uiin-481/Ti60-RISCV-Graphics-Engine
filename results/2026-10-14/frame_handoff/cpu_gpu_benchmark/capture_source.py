"""Capture the completed 720p CPU/FPGA benchmark and its image comparison."""
import argparse
import hashlib
import json
from pathlib import Path
import socket
import struct

p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--load',type=Path,required=True)
p.add_argument('--output',type=Path,required=True)
p.add_argument('--port',type=int,default=16666)
a=p.parse_args()
out=a.output.resolve();out.mkdir(parents=True,exist_ok=False)
(out/'capture_source.py').write_bytes(Path(__file__).read_bytes())
rb=json.loads((a.load/'readback.json').read_text())
assert rb['status']=='PASS'
assert json.loads((a.load/'package/manifest.json').read_text())['app']=='soc_render_benchmark'
dump=out/'report.bin'
command=f'poll off; halt; wait_halt 2000; dump_image {{{dump.as_posix()}}} 0xa00000 1072; '
command+='set f [read_memory 0xf8103000 32 3]; '
command+='if {[lindex $f 0] != 0x4652414d || [lindex $f 1] != 1 || [lindex $f 2] != 1} {error "Frame controller not idle and healthy"}; echo FRAME_CONTROLLER_IDLE'
with socket.create_connection(('127.0.0.1',a.port),timeout=10) as s:
    s.settimeout(120);s.sendall(('capture {'+command+'}\x1a').encode());reply=bytearray()
    while b'\x1a' not in reply:
        part=s.recv(65536)
        if not part:raise RuntimeError('Debug connection closed')
        reply.extend(part)
capture_log=reply.split(b'\x1a')[0].decode(errors='replace')
(out/'capture.log').write_text(capture_log)
assert 'FRAME_CONTROLLER_IDLE' in capture_log,capture_log
raw=dump.read_bytes()
header=dict(zip('magic version state error hz runs width height mismatches underflows read_errors screen_address'.split(),struct.unpack_from('<12I',raw)))
assert header['magic']==0x42454e32 and header['version']==1 and header['runs']==32,header
assert header['state']==2 and not any(header[k] for k in ('error','mismatches','underflows','read_errors')),header
ticks=struct.unpack_from('<64I',raw,48)
present_ticks=struct.unpack_from('<64I',raw,304)
shown=struct.unpack_from('<64Q',raw,560)
backends=[]
for b,name in enumerate(('CPU','FPGA')):
    t=ticks[b*32:(b+1)*32];stamps=shown[b*32:(b+1)*32]
    assert min(t)>0 and all(y>x for x,y in zip(stamps,stamps[1:]))
    render_fps=31*header['hz']/sum(t[1:])
    present_fps=31*74250000/(stamps[-1]-stamps[0])
    backends.append(dict(backend=name,render_fps=render_fps,present_fps=present_fps,
        screen_render_fps=int(render_fps*10)/10,screen_present_fps=int(present_fps*10)/10,
        render_ticks=t,present_ticks=present_ticks[b*32:(b+1)*32],shown=stamps))
result=dict(status='PASS',header=header,backends=backends,
    render_speedup=backends[1]['render_fps']/backends[0]['render_fps'],
    elf_sha256=rb['elf_sha256'],hardware=json.loads((a.load/'loaded_build.json').read_text()),
    source_hashes=json.loads((a.load/'source_hashes.json').read_text()),
    report_sha256=hashlib.sha256(raw).hexdigest(),
    scope='Same Sapphire CPU and 1280x720 scanout; 64 instances; four compositing modes, clipping and overlap; 32 frames per backend, first excluded from FPS; both publish through hardware frame dispatcher; render timing uses the same core counter, FPGA ends at hardware-observed final completion and includes tile building, cache publication and dispatch; last FPGA frame compared against all 921600 CPU reference pixels; result screen presentation acknowledged, physical HDMI observation separate')
(out/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({k:result[k] for k in ('status','header','render_speedup')},indent=2))
for b in backends:print(b['backend'],b['render_fps'],b['present_fps'])
