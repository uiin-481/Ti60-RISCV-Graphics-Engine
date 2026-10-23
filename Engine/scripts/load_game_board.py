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

TCL_PORT=16666
root=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser()
parser.add_argument('--output',type=Path,required=True)
parser.add_argument('--ftdi-url',required=True)
parser.add_argument('--app',choices=['soc_game_live','soc_game_stress','soc_scene_throughput','soc_scene_profile','soc_render_benchmark','soc_controller'],default='soc_controller')
parser.add_argument('--hardware-archive',type=Path,required=True)
parser.add_argument('--firmware-package',type=Path)
args=parser.parse_args()
base=args.output.resolve()
base.mkdir(parents=True,exist_ok=False)
(base/'loader.py').write_bytes(Path(__file__).read_bytes())
bringup=root/'results/2026-10-12/board_bringup'
package=args.firmware_package.resolve() if args.firmware_package else root/'build/download'/args.app
elf=package/(args.app+'.elf')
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
hardware_root=next(Path(name).parent for name in pnr['source_sha256'] if Path(name).name=='ti60_board_top.xml')
for name,digest in pnr['source_sha256'].items():
    saved=build/'source'/Path(name).relative_to(hardware_root)
    assert hashlib.sha256(saved.read_bytes()).hexdigest()==digest,name
assert bit.stat().st_mtime>=pgm['started_unix'], 'BIT predates the checked build'
bit_hash=hashlib.sha256(bit.read_bytes()).hexdigest()
(base/'loaded_build.json').write_text(json.dumps(dict(bitstream_sha256=bit_hash,
    pnr_setup_min_ns=min(r['slack_ns'] for r in pnr['timing']['setup']),
    pnr_hold_min_ns=min(r['slack_ns'] for r in pnr['timing']['hold']),
    source_sha256=pnr['source_sha256']),indent=2)+'\n',encoding='utf-8')
manifest=json.loads((package/'manifest.json').read_text(encoding='utf-8'))
managed_frames=any(Path(name).name=='frame.c' for name in manifest['firmware_source']['source_sha256'])
if managed_frames:
    assert (build/'source/rtl/bus/frame_dispatch.v').exists(), 'Firmware requires the hardware frame dispatcher'
data=elf.read_bytes()
assert hashlib.sha256(data).hexdigest()==manifest['firmware_source']['elf_sha256']
for name,digest in manifest['firmware_source']['source_sha256'].items():
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest,name
hardware_constants=(build/'source/rtl/include/engine_regs.vh').read_text(encoding='utf-8')
def firmware_header(name):
    paths=[Path(n) for n in manifest['firmware_source']['source_sha256'] if Path(n).name==name]
    assert len(paths)==1, 'Expected one pinned firmware header: '+name
    return paths[0].read_text(encoding='utf-8')
software_constants=firmware_header('engine_regs.h')
hardware_tile=int(re.search(r"`define\s+ENGINE_LAYOUT_TILE_SIZE\s+32'h([0-9a-fA-F]+)",hardware_constants).group(1),16)
software_tile=int(re.search(r'#define\s+ENGINE_LAYOUT_TILE_SIZE\s+0x([0-9a-fA-F]+)u',software_constants).group(1),16)
assert hardware_tile==software_tile, 'Hardware/firmware tile sizes differ'
hardware_platform=(build/'source/rtl/include/platform_regs.vh').read_text(encoding='utf-8')
software_platform=firmware_header('platform_regs.h')
for constant in ('PLATFORM_VERSION_VALUE','PLATFORM_LAYOUT_SCRATCH_BYTES','PLATFORM_LAYOUT_SCRATCH_ADDRESS'):
    rtl_value=int(re.search(r'`define\s+'+constant+r"\s+32'h([0-9a-fA-F]+)",hardware_platform).group(1),16)
    c_value=int(re.search(r'#define\s+'+constant+r'\s+0x([0-9a-fA-F]+)u',software_platform).group(1),16)
    assert rtl_value==c_value, 'Hardware/firmware platform mismatch: '+constant
hardware_display=(build/'source/rtl/include/display_regs.vh').read_text(encoding='utf-8')
software_display=firmware_header('display_regs.h')
rtl_version=int(re.search(r"`define\s+DISPLAY_VERSION_VALUE\s+32'h([0-9a-fA-F]+)",hardware_display).group(1),16)
c_version=int(re.search(r'#define\s+DISPLAY_VERSION_VALUE\s+0x([0-9a-fA-F]+)u',software_display).group(1),16)
assert rtl_version==c_version, 'Hardware/firmware display contract mismatch'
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
shutdown_deadline=time.monotonic()+10
while True:
    try:
        # A closed loopback port may time out instead of refusing connect on
        # Windows. Check that the listener is gone by binding it temporarily.
        with socket.socket() as probe:
            probe.bind(('127.0.0.1',TCL_PORT))
        break
    except OSError:
        pass
    if time.monotonic()>=shutdown_deadline:
        raise RuntimeError('Previous debug server did not release its port')
    time.sleep(.1)
# The process closes its listener before releasing the FTDI handle.
time.sleep(.5)
env=tool_environment(home)
env['PYTHONPATH']=str(home/'debugger/bin')+';'+str(home/'pgm/bin')
with (base/'program.log').open('w') as log:
    subprocess.run([str(home/'python311/bin/python.exe'),str(home/'pgm/bin/efx_pgm/ftdi_program.py'),
        str(bit),'-m','jtag','-u',args.ftdi_url,
        '-b','Generic Board Profile Using FT4232H','--jtag_clock_freq','6000000'],
        env=env,stdout=log,stderr=subprocess.STDOUT,check=True,timeout=180)
with (base/'openocd.log').open('w') as log:
    process=subprocess.Popen([str(home/'debugger/openocd/bin/openocd.exe'),'-c','telnet_port disabled',
        '-f',str(package/'openocd.cfg'),'-c',f'tcl_port {TCL_PORT}'],cwd=package,stdout=log,stderr=subprocess.STDOUT,
        creationflags=subprocess.CREATE_NO_WINDOW)
(base/'openocd.pid').write_text(str(process.pid))
startup_deadline=time.monotonic()+20
while True:
    if process.poll() is not None:
        raise RuntimeError('OpenOCD exited during startup; see openocd.log')
    try:
        with socket.create_connection(('127.0.0.1',TCL_PORT),timeout=2):
            break
    except (ConnectionRefusedError,TimeoutError):
        if time.monotonic()>=startup_deadline:
            raise RuntimeError('OpenOCD did not open its Tcl port')
        time.sleep(.1)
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
    return output

(base/'load.log').write_text('')
header=struct.unpack_from('<16sHHIIIIIHHHHHH',data)
assert data[:6]==b'\x7fELF\x01\x01' and header[4]==0x1000
sections=[struct.unpack_from('<IIIIIIIIII',data,header[6]+i*header[11]) for i in range(header[12])]
strings=sections[header[13]]
names=data[strings[4]:strings[4]+strings[5]]
# Ti60_MP configuration status, defined by Efinity's prog_detector.py and
# ti_jtag_status_entries_ti60mp.csv. This register is outside the user fabric.
config=rpc('poll off; irscan fpga_spinal.bridge 0x0c; '
    'echo FPGA_CONFIG_STATUS:[drscan fpga_spinal.bridge 32 0]; '
    'irscan fpga_spinal.bridge 0x08')
config_match=re.search(r'FPGA_CONFIG_STATUS:([0-9a-fA-F]+)',config)
if not config_match:raise RuntimeError('Missing FPGA configuration status')
config_word=int(config_match[1],16)
config_bits={name:bool(config_word&(1<<bit)) for bit,name in (
    (0,'in_user'),(1,'cdone'),(2,'nstatus'),(5,'crc_error_core'),
    (6,'remote_update_error'),(9,'config_end'),(10,'sync_found'),
    (11,'seu_error'),(13,'crc_error_periphery'))}
(base/'configuration_status.json').write_text(json.dumps(dict(raw=hex(config_word),bits=config_bits),indent=2))
if not all(config_bits[n] for n in ('in_user','cdone','nstatus')) or any(config_bits[n] for n in ('crc_error_core','crc_error_periphery','remote_update_error')):
    raise RuntimeError('FPGA configuration is not valid; see configuration_status.json')
# Subchannel 2 is read-only and needs only TCK; older hardware returns no
# signature. Save startup evidence before attempting any CPU operation.
startup=rpc('poll off; irscan fpga_spinal.bridge 0x08; runtest 40; '
    'for {set n 0} {$n < 24} {incr n} {'
    'set s [drscan fpga_spinal.bridge 2 0x2 32 0x0 32 0x0]; '
    'echo "STARTUP_STATUS $s"; sleep 37}')
samples=[]
for line in startup.splitlines():
    if line.startswith('STARTUP_STATUS '):
        words=line.split()[1:]
        if len(words)==3:
            samples.append(dict(raw=words,signature=int(words[2],16),value=int(words[1],16)))
valid=[s for s in samples if s['signature']==0x53544154]
ready=bool(valid) and len(valid)==len(samples) and all((s['value']&0x3ff)==0x7f for s in valid)
(base/'startup_status.json').write_text(json.dumps(dict(
    monitor_detected=bool(valid),ready_in_all_samples=ready if valid else None,samples=samples,
    bits=['reset_n','ddr_pll_locked','user_pll_locked','pixel_pll_locked',
          'ddr_controller_reset_n','ddr_cal_done','system_ready','soc_async_reset',
          'cpu_reset','memory_reset','core_heartbeat','ddr_heartbeat','pixel_heartbeat']),indent=2))
if valid and not ready:
    raise RuntimeError('Startup did not remain ready; see startup_status.json')
rpc('halt; wait_halt 2000; source {'+(bringup/'raw_debug_probe.tcl').as_posix()+'}; '
    'engine_raw_wait_halted; set boot_pc [engine_raw_inject 0x17]; '
    'set boot_vector [engine_raw_inject 0x30502073]; '
    'echo "JTAG_BOOT_PC:$boot_pc MTVEC:$boot_vector"; '
    'if {[expr "0x$boot_pc"] != 0xf9000050 || [expr "0x$boot_vector"] != 0xf9000050} '
    '{error "CPU is not at the JTAG boot wait loop"}')
rpc(f'load_image {elf.as_posix()}')
if managed_frames:
    rpc('if {[lindex [read_memory 0xf8103000 32 1] 0] != 0x4652414d || '
        '[lindex [read_memory 0xf8103004 32 1] 0] != 1} {error "Frame dispatcher version differs"}; '
        'echo FRAME_DISPATCH_READBACK_PASS')
workspace_address=int(re.search(r'#define\s+PLATFORM_LAYOUT_SCRATCH_ADDRESS\s+0x([0-9a-fA-F]+)u',software_platform)[1],16)
workspace_bytes=int(re.search(r'#define\s+PLATFORM_LAYOUT_SCRATCH_BYTES\s+0x([0-9a-fA-F]+)u',software_platform)[1],16)
workspace_addresses=' '.join(hex(workspace_address+x) for x in (0,0x1ffc,0x2000,workspace_bytes-4))
rpc('''
if {[lindex [read_memory 0xf8102004 32 1] 0] != 0x00010001} {error "Platform version differs"}
if {[lindex [read_memory 0xf8102048 32 1] 0] != @WORKSPACE_BYTES@} {error "Scratch RAM capacity differs"}
set scratch_addresses {@WORKSPACE_ADDRESSES@}
set scratch_patterns {0x13579bdf 0x2468ace0 0xa5a55a5a 0x55aa33cc}
foreach address $scratch_addresses value $scratch_patterns {write_memory $address 32 [list $value]}
foreach address $scratch_addresses value $scratch_patterns {
    if {[lindex [read_memory $address 32 1] 0] != $value} {error "Scratch RAM readback differs at $address"}
}
echo WORKSPACE_READBACK_PASS
'''.replace('@WORKSPACE_ADDRESSES@',workspace_addresses).replace('@WORKSPACE_BYTES@',str(workspace_bytes)))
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
start_words=struct.unpack('<6I',(package/'start.bin').read_bytes())
assert start_words==(0x100f,0x13,0x13,0x13,0x10b7,0x8067), 'Firmware startup instructions differ'
values=' '.join(hex(x) for x in start_words)
rpc('write_memory 0xf9000fc0 32 {'+values+'}; '
    'if {[read_memory 0xf9000fc0 32 6] ne {'+values+'}} {error "Start code readback differs"}; '
    'echo ONCHIP_START_READBACK_PASS')
if args.app=='soc_scene_profile':
    rpc('write_memory 0xa00000 32 {0 0 0 0 0 0 0 0}; '
        'if {[read_memory 0xa00000 32 8] ne {0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0}} {error "Old profile header not cleared"}')
start=(package/'start_firmware.tcl').read_text()
(base/'start_live.tcl').write_text(start)
rpc(f'source {(bringup/"raw_debug_probe.tcl").as_posix()}')
rpc(f'source {(base/"start_live.tcl").as_posix()}; engine_start_firmware')
print('FIRMWARE_RUNNING',args.app,flush=True)
