"""Read two live states without taking the serial port; check the reported collision symptom."""
import argparse,json,math,re,socket,struct,subprocess,time
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
a.output=a.output.resolve();a.output.mkdir(parents=True,exist_ok=True)
build=ROOT/'build/platform_software/soc_controller'
record=json.loads((build/'summary.json').read_text(encoding='utf-8'))
cc=Path(record['commands'][0][0]);nm=cc.with_name(cc.name.replace('gcc','nm'))
symbols=subprocess.check_output([str(nm),'-S',str(build/'soc_controller.elf')],text=True)
symbol=re.search(r'^([0-9a-f]+)\s+([0-9a-f]+)\s+[bB]\s+survivor$',symbols,re.M)
address,size=(int(v,16) for v in symbol.groups())
capacity=int(re.search(r'#define SV_ENEMIES (\d+)u',(ROOT/'software/include/survivor.h').read_text())[1])
assert size==80+capacity*40+48*20,(size,capacity)

def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as client:
        client.settimeout(40);client.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            chunk=client.recv(65536)
            if not chunk: raise RuntimeError('Debugger disconnected')
            data.extend(chunk)
    return data.split(b'\x1a',1)[0].decode(errors='replace')

raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
setup='source {'+raw+'};'+r'''
proc survivor_collision_state {path address size} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        halt
        wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        dump_image $path $address $size
        echo "STATUS = [read_memory 0xa00000 32 32]"
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        engine_raw_debug_write 0x10b80000 0x02000000
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo COLLISION_STATE_PASS
}
'''
rpc(setup)

def snapshot(label):
    path=a.output/(label+'.bin')
    log=rpc('survivor_collision_state {'+path.as_posix()+'} '+hex(address)+' '+str(size))
    (a.output/(label+'.log')).write_text(log,encoding='utf-8')
    assert 'COLLISION_STATE_PASS' in log,log
    status=[int(v,0) for v in re.search(r'STATUS = ([^\r\n]+)',log)[1].split()]
    assert status[0]==0x53565231 and status[15]==0 and status[11:13]==[0,0],status
    data=path.read_bytes();assert len(data)==size
    target=struct.unpack_from('<H',data,68)[0];assert target<=capacity
    bodies={i:struct.unpack_from('<ii',data,80+i*40) for i in range(target) if data[80+i*40+34]}
    overlaps=[];nearest={i:float('inf') for i in bodies}
    for i,(x,y) in bodies.items():
        for j,(u,v) in bodies.items():
            if j>=i: continue
            distance=(x-u)**2+(y-v)**2
            nearest[i]=min(nearest[i],distance);nearest[j]=min(nearest[j],distance)
            if distance<(22*256)**2: overlaps.append([i,j])
    assert not overlaps,overlaps[:16]
    return dict(tick=struct.unpack_from('<I',data)[0],player=struct.unpack_from('<ii',data,28),
                bodies=bodies,nearest=nearest,status=status,
                minimum_distance_px=math.sqrt(min(nearest.values()))/256 if len(bodies)>1 else None)

first=snapshot('first');time.sleep(1);second=snapshot('second')
assert second['tick']>first['tick'] and not second['status'][16],second['status']
isolated_still=[]
for i,(x,y) in second['bodies'].items():
    if i not in first['bodies']: continue
    u,v=first['bodies'][i];px,py=second['player']
    if ((x-px)**2+(y-py)**2>(100*256)**2 and (x-u)**2+(y-v)**2<256**2
            and second['nearest'][i]>(26*256)**2 and first['nearest'][i]>(26*256)**2):
        isolated_still.append(i)
assert not isolated_still,isolated_still
s=second['status']
summary=dict(status='PASS',population=len(second['bodies']),target=s[28],
    tick_window=second['tick']-first['tick'],overlap_pairs=0,isolated_stationary_enemies=isolated_still,
    minimum_center_distance_px=second['minimum_distance_px'],fps=s[24]/10,
    cpu_ms=s[25]/1000,bin_ms=s[26]/1000,draw_ms=s[27]/1000,
    hp=s[3],god_mode=s[29],display_errors=s[11:13],fatal=s[15],step_ms=s[31]/1000,
    scope='two live state snapshots; pairwise 22px circles and isolated stationary enemies; not a long stability test')
(a.output/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
print('SURVIVOR_COLLISION_BOARD_PASS',json.dumps(summary))
