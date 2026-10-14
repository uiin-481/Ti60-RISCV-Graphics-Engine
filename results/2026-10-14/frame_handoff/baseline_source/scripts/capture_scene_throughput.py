"""Capture a completed native fixed-scene benchmark; leaves its CPU halted."""
import argparse
import hashlib
import json
from pathlib import Path
import socket
import struct

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--load',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--port',type=int,default=16666)
    args=parser.parse_args()
    out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
    load=args.load.resolve()
    readback=json.loads((load/'readback.json').read_text())
    assert readback['status']=='PASS'
    manifest=json.loads((load/'package/manifest.json').read_text())
    assert manifest['app']=='soc_scene_throughput'
    dump=out/'report.bin'
    cmd=f'poll off; halt; wait_halt 2000; dump_image {dump.as_posix()} 0xa00000 1836'
    with socket.create_connection(('127.0.0.1',args.port),timeout=10) as connection:
        connection.settimeout(120)
        connection.sendall(('capture {if {[catch {'+cmd+'} e]} {echo ERROR:$e}}\x1a').encode())
        response=bytearray()
        while b'\x1a' not in response:
            part=connection.recv(65536)
            if not part:raise RuntimeError('OpenOCD disconnected')
            response.extend(part)
    log=response.split(b'\x1a')[0].decode(errors='replace')
    (out/'capture.log').write_text(log)
    assert 'ERROR:' not in log,log
    data=dump.read_bytes();words=struct.unpack('<459I',data)
    header=dict(zip(('magic','version','state','error','clock_hz','runs','completed','width','height'),words[:9]))
    records=[]
    for c in range(6):
        w=words[9+c*75:9+(c+1)*75]
        row=dict(zip(('count','overlap','build_ticks','ref_count','cold_ticks','total_ticks','min_ticks','max_ticks',
                      'mismatch_pixels','underflows','read_errors'),w[:11]))
        row['perf']=list(w[11:43]);row['frame_ticks']=list(w[43:])
        if row['total_ticks']:
            row['continuous_fps']=header['clock_hz']*header['runs']/row['total_ticks']
            row['engine_busy_ms_per_frame']=row['perf'][1]/header['runs']/header['clock_hz']*1000
        records.append(row)
    passed=(header['magic']==0x54505246 and header['version']==1 and header['state']==2
            and header['error']==0 and header['completed']==6 and header['runs']==32
            and all(r['mismatch_pixels']==r['underflows']==r['read_errors']==0
                    and r['perf'][26]==r['perf'][27]==0 and r['perf'][30]==r['perf'][31]==32 for r in records))
    summary=dict(status='PASS' if passed else 'FAIL',header=header,cases=records,
        report_sha256=hashlib.sha256(data).hexdigest(),elf_sha256=readback['elf_sha256'],
        hardware=json.loads((load/'loaded_build.json').read_text()),
        scope='720p real DDR, fixed scenes, scanout active, 32 consecutive warm renders per case; full pixels checked before and after timing; no frame publication in timed loop')
    (out/'summary.json').write_text(json.dumps(summary,indent=2))
    print(json.dumps(dict(status=summary['status'],header=header,cases=[{k:r[k] for k in ('count','overlap','continuous_fps','mismatch_pixels') if k in r} for r in records]),indent=2))
    raise SystemExit(0 if passed else 1)

if __name__=='__main__':main()
