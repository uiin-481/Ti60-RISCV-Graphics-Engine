"""Bounded measurements of the unchanged software-board ELF on one Ti60.

First load with load_board.py --app software_board --single-board-cpu.
This measures real CPU/DDR rendering and one scanout, without HDMI RX traffic.
No debugger access occurs during the measured interval. CPU registers are
preserved around endpoint reads. The renderer and firmware are not rebuilt.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import socket
import struct
import time

ROOT=Path(__file__).resolve().parents[2]
demo_header=(ROOT/'Engine/software/include/bitblt_demo.h').read_text()
WIDTH=int(re.search(r'#define DEMO_WIDTH (\d+)u',demo_header)[1])
HEIGHT=int(re.search(r'#define DEMO_HEIGHT (\d+)u',demo_header)[1])
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--load',type=Path,required=True)
p.add_argument('--output',type=Path,required=True)
p.add_argument('--case',choices=['basic','particles1024','particles4096'],required=True)
p.add_argument('--seconds',type=float,default=20)
p.add_argument('--capture',action='store_true')
a=p.parse_args()
if not 5<=a.seconds<=60:p.error('--seconds must be 5..60')
a.output=a.output.resolve();a.output.mkdir(parents=True,exist_ok=False)
shutil.copy2(__file__,a.output/'runner.py')
load=json.loads((a.load/'summary.json').read_text())
assert load['status']=='LOAD_AND_READBACK_PASS' and load['single_board_cpu_measurement']
elf=a.load/'package/software_board.elf'
data=elf.read_bytes()
assert hashlib.sha256(data).hexdigest()==load['elf_sha256']
manifest=json.loads((a.load/'package/manifest.json').read_text())
for name,expected in manifest['firmware_source']['source_sha256'].items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==expected,name
# Resolve instrumentation variables from the exact ELF; do not hard-code
# addresses or alter the program to obtain measurements.
h=struct.unpack_from('<16sHHIIIIIHHHHHH',data)
sections=[struct.unpack_from('<10I',data,h[6]+i*h[11]) for i in range(h[12])]
symbols={}
for section in sections:
    if section[1]!=2:continue
    strings=sections[section[6]]
    names=data[strings[4]:strings[4]+strings[5]]
    for offset in range(section[4],section[4]+section[5],section[9]):
        name,value,size,info,other,index=struct.unpack_from('<IIIBBH',data,offset)
        symbols[names[name:].split(b'\0',1)[0].decode()]=value
for name in ('samples','render_sum','first_present','metrics'):assert name in symbols,name

def rpc(command):
    checked='if {[catch {'+command+'} detail]} {echo "HOST_COMMAND_ERROR: $detail"}'
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as connection:
        connection.settimeout(600)
        connection.sendall(('capture {'+checked+'}\x1a').encode())
        response=bytearray()
        while b'\x1a' not in response:
            chunk=connection.recv(65536)
            if not chunk:raise RuntimeError('Debugger disconnected')
            response.extend(chunk)
    text=response.split(b'\x1a',1)[0].decode(errors='replace')
    if 'HOST_COMMAND_ERROR' in text:raise RuntimeError(text)
    return text

raw=ROOT/'Engine/results/2026-10-12/board_bringup/raw_debug_probe.tcl'
setup='source {'+raw.as_posix()+'};\n'+r'''
proc cpu_measure_io {count flags capture} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        halt
        wait_halt 2000
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        if {$count>=0} {
            set epoch [expr {([lindex [read_memory 0xf810110c 32 1] 0]+1)&0xffffff}]
            set config [expr {$count|($flags<<16)}]
            write_memory 0xf8101104 32 [list 0 $config $epoch]
            sleep 40
            if {[lindex [read_memory 0xf810110c 32 1] 0]!=$epoch ||
                [lindex [read_memory 0xf8101118 32 1] 0]!=0} {error "Test state not committed"}
        }
        set status [read_memory 0xa00000 32 32]
        echo "STATUS = $status"
        echo "SIZE = [read_memory 0xf810100c 32 2]"
        echo "CLOCK = [read_memory 0xf8101068 32 1]"
        echo "DISPLAY = [read_memory 0xf8101058 32 3]"
        echo "LINK = [read_memory 0xf8101100 32 8]"
        echo "ENGINE = [read_memory 0xf8100034 32 3]"
        echo "CORE_HZ = [read_memory 0xf8102008 32 1]"
        echo "SCHEDULE = [read_memory 0xf8102020 32 1]"
        echo "SAMPLES = [read_memory @SAMPLES@ 32 1]"
        echo "RENDER_SUM = [read_memory @RENDER_SUM@ 32 2]"
        echo "FIRST_PRESENT = [read_memory @FIRST_PRESENT@ 32 2]"
        echo "METRICS = [read_memory @METRICS@ 32 7]"
        if {$capture ne ""} {
            set address [lindex $status 10]
            if {$address!=0x200000 && $address!=0x400000 && $address!=0x600000} {error "No completed image"}
            dump_image $capture $address @FRAME_BYTES@
        }
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        engine_raw_debug_write 0x10b80000 0x02000000
    } cleanup_detail]
    poll off
    if {$cleanup} {error $cleanup_detail}
    if {$rc} {error $detail}
    echo CPU_MEASURE_IO_PASS
}
'''
for name in ('samples','render_sum','first_present','metrics'):
    setup=setup.replace('@'+name.upper()+'@',hex(symbols[name]))
setup=setup.replace('@FRAME_BYTES@',str(WIDTH*HEIGHT*2))
(a.output/'instrumentation.tcl').write_text(setup)
rpc(setup)

def endpoint(label,count=-1,flags=0,capture=False):
    path=(a.output/'frame.rgb565').as_posix() if capture else ''
    text=rpc(f'cpu_measure_io {count} {flags} {{{path}}}')
    (a.output/(label+'.log')).write_text(text)
    assert 'CPU_MEASURE_IO_PASS' in text,text
    names=('STATUS','SIZE','CLOCK','DISPLAY','LINK','ENGINE','CORE_HZ','SCHEDULE',
           'SAMPLES','RENDER_SUM','FIRST_PRESENT','METRICS')
    row={name:[int(word,0) for word in re.search(name+r' = ([^\r\n]+)',text)[1].split()] for name in names}
    assert row['STATUS'][0]==0x53574231 and row['STATUS'][15]==0,row
    assert row['SIZE']==[WIDTH,HEIGHT] and row['CLOCK']==[148500000],row
    assert row['CORE_HZ']==[200000000] and row['SCHEDULE']==[0],row
    assert row['DISPLAY'][1:]==[0,0] and row['ENGINE']==[0,0,0],row
    return row

count,flags={'basic':(1024,18),'particles1024':(1024,19),'particles4096':(4096,19)}[a.case]
initial=endpoint('request',count,flags)
print(f'CPU_MEASURE_RUNNING case={a.case} seconds={a.seconds:g}; no debugger polling',flush=True)
time.sleep(a.seconds)
final=endpoint('final',capture=a.capture)
s=final['STATUS'];samples=final['SAMPLES'][0]
assert s[1]==0 and s[2]==final['LINK'][3] and s[11:13]==[count,flags],final
assert s[5]>initial['STATUS'][5] and samples>=5 and s[6]>0 and s[7]>0,final
assert final['LINK'][5]!=initial['LINK'][5],final
result=dict(status='PASS',hardware_tested=True,physical_two_board_tested=False,
    case=a.case,resolution=[WIDTH,HEIGHT],count=count,sprite_size=16,flags=flags,
    cpu_clock_hz=manifest['firmware_source']['cpu_clock_hz'],
    core_clock_hz=final['CORE_HZ'][0],display_clock_hz=final['CLOCK'][0],
    uninterrupted_seconds=a.seconds,window_samples=samples,
    completed_during_interval=s[5]-initial['STATUS'][5],
    present_fps=s[6]/10,render_mean_us=s[7],render_max_us=s[8],
    render_fps_equivalent=1000000/s[7],repeat_refreshes=s[9],
    prepare_us=final['METRICS'][4],engine_commands=0,display_underflows=0,display_read_errors=0,
    elf_sha256=load['elf_sha256'],bitstream_sha256=load['bitstream_sha256'],
    firmware_source_sha256=manifest['firmware_source']['source_sha256'],
    initial=initial,final=final,
    scope='Unchanged production software_board ELF on the accelerator bitstream, same Sapphire/DDR/clocks; engine idle, arbitration preferences disabled, single scanout. No HDMI RX/capture/remote scanout traffic. Frame image is DDR readback, not a physical HDMI screenshot. Window includes its first frame; no debugger access during the interval.')
if a.capture:
    from PIL import Image
    raw_image=(a.output/'frame.rgb565').read_bytes()
    assert len(raw_image)==WIDTH*HEIGHT*2
    image=Image.new('RGB',(WIDTH,HEIGHT))
    image.putdata([(((v>>11)&31)*255//31,((v>>5)&63)*255//63,(v&31)*255//31)
                   for (v,) in struct.iter_unpack('<H',raw_image)])
    image.save(a.output/'frame.png')
    result['frame_sha256']=hashlib.sha256(raw_image).hexdigest()
(a.output/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({key:result[key] for key in ('status','case','window_samples','present_fps',
    'render_mean_us','render_max_us','engine_commands','display_underflows','display_read_errors')},indent=2),flush=True)
