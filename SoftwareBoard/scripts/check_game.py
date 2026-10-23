"""Two state-preserving snapshots of the running 960x540 accelerator game."""
import argparse,json,re,socket,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--output',type=Path,default=ROOT/'SoftwareBoard/build/checks/board_game')
a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True)

def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as s:
        s.settimeout(40);s.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            part=s.recv(65536)
            if not part:raise RuntimeError('Debugger disconnected')
            data.extend(part)
    return data.split(b'\x1a',1)[0].decode(errors='replace')

raw=ROOT/'Engine/results/2026-10-12/board_bringup/raw_debug_probe.tcl'
command='source {'+raw.as_posix()+'};'+r'''
poll off
set saved {}
set rc [catch {
    engine_raw_debug_write 0x10b80000 0x00020000
    engine_raw_wait_halted
    halt
    wait_halt 2000
    for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
    echo "STATUS = [read_memory 0xa00000 32 32]"
    echo "SIZE = [read_memory 0xf810100c 32 2]"
    echo "CLOCK = [read_memory 0xf8101068 32 1]"
    echo "DISPLAY = [read_memory 0xf8101058 32 3]"
    echo "LINK = [read_memory 0xf8101100 32 8]"
} detail]
foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
engine_raw_debug_write 0x10b80000 0x02000000
poll off
if {$rc} {error $detail}
echo GAME_SNAPSHOT_PASS
'''
records=[]
for i in range(2):
    if i:time.sleep(1)
    output=rpc(command);(a.output/f'snapshot{i}.log').write_text(output,encoding='utf-8')
    if 'GAME_SNAPSHOT_PASS' not in output:raise RuntimeError(output)
    row={name:[int(x,0) for x in re.search(name+r' = ([^\r\n]+)',output)[1].split()]
         for name in ('STATUS','SIZE','CLOCK','DISPLAY','LINK')}
    s=row['STATUS']
    assert s[0]==0x53565231 and s[15]==0 and s[11:13]==[0,0],row
    assert row['SIZE']==[960,540] and row['CLOCK']==[148500000],row
    assert row['DISPLAY'][1:]==[0,0],row
    assert row['LINK'][0:2]==[0x53425705,1] and row['LINK'][7]==1,row
    records.append(row)
assert records[1]['STATUS'][1]>records[0]['STATUS'][1],records
assert records[1]['STATUS'][2]>records[0]['STATUS'][2],records
assert records[1]['LINK'][5]!=records[0]['LINK'][5],records
(a.output/'summary.json').write_text(json.dumps(dict(status='PASS',hardware_tested=True,records=records,
    scope='accelerator game progresses at 960x540; HDMI clock/config and zero scan errors; no two-board or screen appearance claim'),indent=2)+'\n')
print('GAME_PASS 960x540 mode=game pixel_clock=148500000 progress+zero_display_errors')
