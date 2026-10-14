"""Load current-source game and the timing-checked board with official-demo key pins."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import socket
import struct
import subprocess
import sys
import time

base=Path(__file__).resolve().parent
TCL_PORT=16666
root=base.parents[2]
parser=argparse.ArgumentParser()
parser.add_argument('--output',type=Path,required=True)
parser.add_argument('--ftdi-url',required=True)
parser.add_argument('--hardware-archive',type=Path,
    default=root/'results/2026-10-13/game_1000_optimization/hardware_v3')
args=parser.parse_args()
base=args.output.resolve()
base.mkdir(parents=True,exist_ok=False)
bringup=root/'results/2026-10-12/board_bringup'
package=root/'build/download/soc_game_live'
elf=package/'soc_game_live.elf'
archive=args.hardware_archive.resolve()
build=archive/'verified_build'
bit=build/'ti60_board_top.bit'
pnr=json.loads((build/'pnr_summary.json').read_text(encoding='utf-8'))
pgm=json.loads((build/'pgm_summary.json').read_text(encoding='utf-8'))
assert pnr['status']=='PASS' and pnr['timing']['passed']
assert pgm['status']=='PASS' and pgm['source_sha256']==pnr['source_sha256']
archive_hashes=json.loads((archive/'sha256_manifest.json').read_text())
for name,digest in archive_hashes.items():
    if name.startswith('verified_build/'):
        assert hashlib.sha256((archive/name).read_bytes()).hexdigest()==digest,name
for name,digest in pnr['source_sha256'].items():
    saved=build/'source'/Path(name).relative_to(root)
    assert hashlib.sha256(saved.read_bytes()).hexdigest()==digest,name
assert bit.stat().st_mtime>=pgm['started_unix'], 'BIT predates the checked build'
bit_hash=hashlib.sha256(bit.read_bytes()).hexdigest()
(base/'loaded_build.json').write_text(json.dumps(dict(bitstream_sha256=bit_hash,
    pnr_setup_min_ns=min(r['slack_ns'] for r in pnr['timing']['setup']),
    pnr_hold_min_ns=min(r['slack_ns'] for r in pnr['timing']['hold']),
    source_sha256=pnr['source_sha256']),indent=2)+'\n',encoding='utf-8')
manifest=json.loads((package/'manifest.json').read_text(encoding='utf-8'))
data=elf.read_bytes()
assert hashlib.sha256(data).hexdigest()==manifest['firmware_source']['elf_sha256']
for name,digest in manifest['firmware_source']['source_sha256'].items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest,name
hardware_constants=(build/'source/rtl/include/engine_regs.vh').read_text(encoding='utf-8')
software_constants=(root/'software/include/engine_regs.h').read_text(encoding='utf-8')
hardware_tile=int(re.search(r"`define\s+ENGINE_LAYOUT_TILE_SIZE\s+32'h([0-9a-fA-F]+)",hardware_constants).group(1),16)
software_tile=int(re.search(r'#define\s+ENGINE_LAYOUT_TILE_SIZE\s+0x([0-9a-fA-F]+)u',software_constants).group(1),16)
assert hardware_tile==software_tile, 'Hardware/firmware tile sizes differ'
hardware_platform=(build/'source/rtl/include/platform_regs.vh').read_text(encoding='utf-8')
software_platform=(root/'software/include/platform_regs.h').read_text(encoding='utf-8')
for constant in ('PLATFORM_VERSION_VALUE','PLATFORM_LAYOUT_SCRATCH_BYTES','PLATFORM_LAYOUT_SCRATCH_APB_OFFSET'):
    rtl_value=int(re.search(r'`define\s+'+constant+r"\s+32'h([0-9a-fA-F]+)",hardware_platform).group(1),16)
    c_value=int(re.search(r'#define\s+'+constant+r'\s+0x([0-9a-fA-F]+)u',software_platform).group(1),16)
    assert rtl_value==c_value, 'Hardware/firmware platform mismatch: '+constant
shutil.copytree(package,base/'package')
source_hashes={}
for name,digest in manifest['firmware_source']['source_sha256'].items():
    source=Path(name)
    relative=source.relative_to(root) if source.is_relative_to(root) else Path('external')/source.relative_to(root.parent)
    saved=base/'source'/relative
    saved.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(source,saved)
    source_hashes[relative.as_posix()]=digest
for name in ('tools/decode_frame_log.py','scripts/measure_game_density.py'):
    saved=base/'source'/name; saved.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(root/name,saved)
(base/'source_hashes.json').write_text(json.dumps(source_hashes,indent=2)+'\n')

sys.path.insert(0,str(root/'scripts'))
from build_board_reference import tool_environment
home=Path('E:/Efinity/2026.1')
try:
    with socket.create_connection(('127.0.0.1',TCL_PORT),timeout=5) as connection:
        connection.sendall(b'shutdown\x1a')
except ConnectionRefusedError:
    pass
time.sleep(1)
env=tool_environment(home)
env['PYTHONPATH']=str(home/'debugger/bin')+';'+str(home/'pgm/bin')
with (base/'program.log').open('w') as log:
    subprocess.run([str(home/'python311/bin/python.exe'),str(home/'pgm/bin/efx_pgm/ftdi_program.py'),
        str(bit),'-m','jtag','-u',args.ftdi_url,
        '-b','Generic Board Profile Using FT4232H','--jtag_clock_freq','1000000'],
        env=env,stdout=log,stderr=subprocess.STDOUT,check=True,timeout=180)
with (base/'openocd.log').open('w') as log:
    process=subprocess.Popen([str(home/'debugger/openocd/bin/openocd.exe'),'-c','telnet_port disabled',
        '-f',str(package/'openocd.cfg'),'-c',f'tcl_port {TCL_PORT}'],cwd=package,stdout=log,stderr=subprocess.STDOUT,
        creationflags=subprocess.CREATE_NO_WINDOW)
(base/'openocd.pid').write_text(str(process.pid))
time.sleep(2)
def rpc(command):
    checked='if {[catch {'+command+'} detail]} {echo "HOST_COMMAND_ERROR: $detail"}'
    with socket.create_connection(('127.0.0.1',TCL_PORT),timeout=10) as connection:
        connection.settimeout(120)
        connection.sendall(('capture {'+checked+'}\x1a').encode())
        response=bytearray()
        while b'\x1a' not in response:
            chunk=connection.recv(65536)
            if not chunk: raise RuntimeError('OpenOCD disconnected')
            response.extend(chunk)
    output=response.split(b'\x1a',1)[0].decode(errors='replace')
    print(output,flush=True)
    with (base/'load.log').open('a') as log: log.write(output)
    assert 'HOST_COMMAND_ERROR' not in output

(base/'load.log').write_text('')
header=struct.unpack_from('<16sHHIIIIIHHHHHH',data)
assert data[:6]==b'\x7fELF\x01\x01' and header[4]==0x1000
sections=[struct.unpack_from('<IIIIIIIIII',data,header[6]+i*header[11]) for i in range(header[12])]
strings=sections[header[13]]
names=data[strings[4]:strings[4]+strings[5]]
rpc(f'halt; wait_halt 2000; load_image {elf.as_posix()}')
rpc('''
if {[lindex [read_memory 0xf8102004 32 1] 0] != 0x00010001} {error "Platform version differs"}
if {[lindex [read_memory 0xf8102048 32 1] 0] != 20480} {error "Scratch RAM capacity differs"}
set scratch_addresses {0xf8108000 0xf8109ffc 0xf810a000 0xf810cffc}
set scratch_patterns {0x13579bdf 0x2468ace0 0xa5a55a5a 0x55aa33cc}
foreach address $scratch_addresses value $scratch_patterns {write_memory $address 32 [list $value]}
foreach address $scratch_addresses value $scratch_patterns {
    if {[lindex [read_memory $address 32 1] 0] != $value} {error "Scratch RAM readback differs at $address"}
}
echo ONCHIP_WORKSPACE_READBACK_PASS
''')
readbacks=[]
for section in sections:
    if section[1]!=1 or not section[2]&2 or not section[5]:continue
    name=names[section[0]:].split(b'\0',1)[0].decode()
    dump=base/f'section-{len(readbacks)}.bin'
    rpc(f'dump_image {dump.as_posix()} {section[3]} {section[5]}')
    assert dump.read_bytes()==data[section[4]:section[4]+section[5]],name
    readbacks.append(dict(name=name,address=section[3],size=section[5],sha256=hashlib.sha256(dump.read_bytes()).hexdigest()))
(base/'readback.json').write_text(json.dumps(dict(status='PASS',elf_sha256=hashlib.sha256(data).hexdigest(),sections=readbacks),indent=2)+'\n')
print('GAME_READBACK_PASS',flush=True)
start=(bringup/'stress/start_stress_raw.tcl').read_text().replace('stress','game').replace('STRESS','GAME')
# All subsequent control uses the verified raw debug path, without the generic
# VexRiscv background poll interleaving another JTAG transaction.
start=start.replace('poll on','poll off')
(base/'start_live.tcl').write_text(start)
rpc(f'source {(bringup/"raw_debug_probe.tcl").as_posix()}')
rpc(f'source {(base/"start_live.tcl").as_posix()}; engine_start_game')
print('GAME_WITH_HUD_RUNNING',flush=True)
