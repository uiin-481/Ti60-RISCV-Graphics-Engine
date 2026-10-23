"""Compare both alternating HUD digit rows at the same refresh epoch on the board."""
import argparse,hashlib,json,re,socket,struct,subprocess,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
a.output.mkdir(parents=True,exist_ok=True)
build=ROOT/'build/platform_software/soc_controller'
manifest=json.loads((build/'summary.json').read_text())
assert manifest['status']=='COMPILE_AND_LINK_PASS'
for source,digest in manifest['source_sha256'].items():
    assert hashlib.sha256(Path(source).read_bytes()).hexdigest()==digest,source
cc=Path(manifest['commands'][0][0])
nm=cc.with_name(cc.name.replace('gcc','nm'))
symbols=subprocess.run([str(nm),'-n',str(build/'soc_controller.elf')],capture_output=True,text=True,check=True).stdout
address=int(re.search(r'^([0-9a-fA-F]+) \w hud_epoch$',symbols,re.M)[1],16)
raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as s:
        s.settimeout(90);s.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            chunk=s.recv(65536)
            if not chunk:raise RuntimeError('Debugger disconnected')
            data.extend(chunk)
    return data.split(b'\x1a',1)[0].decode(errors='replace')
command='source {'+raw+'};'+r'''
poll off
set saved {}
set rc [catch {
    engine_raw_debug_write 0x10b80000 0x00020000
    engine_raw_wait_halted
    halt
    wait_halt 2000
    for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
    set status [read_memory 0xa00000 32 20]
    if {[lindex $status 0]!=0x424c5431 || !([lindex $status 4]&1)} {error "Alternating HUD check requires sprite Demo mode"}
    set epochs [read_memory @EPOCH_ADDRESS@ 32 2]
    echo "HUD_EPOCHS $epochs"
    if {[lindex $epochs 0]==[lindex $epochs 1]} {
        dump_image {@FILE0@} 0xe21c00 53760
        dump_image {@FILE1@} 0xea1c00 53760
        echo HUD_CAPTURE_PASS
    }
} detail]
foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
engine_raw_debug_write 0x10b80000 0x02000000
poll off
if {$rc} {error $detail}
'''
files=[a.output/'hud0-row.rgb565',a.output/'hud1-row.rgb565']
command=command.replace('@EPOCH_ADDRESS@',hex(address))
for i,f in enumerate(files):command=command.replace(f'@FILE{i}@',f.resolve().as_posix())
for attempt in range(3):
    log=rpc(command);(a.output/f'hud-{attempt}.log').write_text(log)
    if 'HUD_CAPTURE_PASS' in log:break
    time.sleep(.15)
else:raise AssertionError('No stable matching HUD epoch captured')
b0,b1=[f.read_bytes() for f in files]
assert len(b0)==53760 and b0==b1,'Alternating HUD digit rows differ'
assert len(set(struct.unpack('<26880H',b0)))>1,'HUD row is blank'
(a.output/'hud.json').write_text(json.dumps(dict(status='PASS',hardware_tested=True,
    scope='same-epoch FPS, draw time and error digits (rows 72..99) are byte-identical in both source buffers',
    compared_bytes=len(b0),sha256=hashlib.sha256(b0).hexdigest(),elf_sha256=hashlib.sha256((build/'soc_controller.elf').read_bytes()).hexdigest()),indent=2))
print('BITBLT_HUD_PASS: both alternating digit rows are byte-identical (53760 bytes)')
