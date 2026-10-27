"""Load one current dual-board role into FPGA SRAM and DDR; never writes Flash.

With one board attached it is selected automatically; with several attached,
pass --ftdi-url of the target board. Keep both boards powered
and accelerator HDMI active when loading the software board. The existing
OpenOCD listener on 16666 is replaced; the new listener remains for inspection.
The explicit --single-board-cpu measurement option uses the accelerator
bitstream and the unchanged software-board ELF; it does not test HDMI RX.
"""
import argparse,hashlib,json,re,shutil,socket,struct,subprocess,sys,time
from datetime import datetime
from pathlib import Path
WORKSPACE=Path(__file__).resolve().parents[2]
root=WORKSPACE/'Engine'
sys.path.insert(0,str(root/'scripts'))
from build_board_reference import tool_environment
TCL_PORT=16666
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--app',choices=['soc_controller','software_board'],required=True)
parser.add_argument('--efinity',type=Path,default=Path('E:/Efinity/2026.1'))
parser.add_argument('--ftdi-url',help='Target programming interface; required when several boards are attached')
parser.add_argument('--output',type=Path)
parser.add_argument('--single-board-cpu',action='store_true',
    help='Measurement only: run the unchanged software_board ELF on accelerator hardware; no HDMI RX load')
args=parser.parse_args()
if args.single_board_cpu and args.app!='software_board':
    parser.error('--single-board-cpu requires --app software_board')
home=args.efinity.resolve()
firmware_root=WORKSPACE/'SoftwareBoard' if args.app=='software_board' else root
hardware_root=root if args.single_board_cpu else firmware_root
build=hardware_root/'build/board'
package=firmware_root/'build/download'/args.app
base=(args.output or WORKSPACE/'SoftwareBoard/build/loads'/(datetime.now().strftime('%Y%m%d_%H%M%S')+'_'+args.app)).resolve()
base.mkdir(parents=True,exist_ok=False)
bringup=root/'results/2026-10-12/board_bringup'
bit=build/'ti60_board_top.bit'
elf=package/(args.app+'.elf')

def digest(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def verify(entries):
    for name,expected in entries.items():
        if digest(name)!=expected:raise RuntimeError('Changed build input/output: '+name)

pnr=json.loads((build/'pnr_summary.json').read_text(encoding='utf-8'))
pgm=json.loads((build/'pgm_summary.json').read_text(encoding='utf-8'))
if pnr['status']!='PASS' or not pnr['timing']['passed'] or pgm['status']!='PASS':
    raise RuntimeError('Build and pass post-route timing before loading')
if pnr['source_sha256']!=pgm['source_sha256']:raise RuntimeError('PNR/PGM sources differ')
verify(pgm['source_sha256']);verify(pgm['output_sha256']);verify(pnr['output_sha256'])
manifest=json.loads((package/'manifest.json').read_text(encoding='utf-8'))
verify(manifest['firmware_source']['source_sha256'])
verify({str(package/name):value for name,value in manifest['sha256'].items()})
data=elf.read_bytes()
if digest(elf)!=manifest['firmware_source']['elf_sha256']:raise RuntimeError('ELF hash differs')
managed_frames=args.app!='software_board'
software_platform=(root/'software/include/platform_regs.h').read_text(encoding='utf-8')
# Snapshot the actual files loaded and all recorded inputs beside the readback.
shutil.copytree(package,base/'package')
for name,value in {**pgm['source_sha256'],**manifest['firmware_source']['source_sha256']}.items():
    source=Path(name);saved=base/'source'/source.relative_to(WORKSPACE)
    saved.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(source,saved)
shutil.copy2(Path(__file__),base/'loader.py')
shutil.copy2(bit,base/'ti60_board_top.bit')
for name in ('pnr_summary.json','pgm_summary.json'):shutil.copy2(build/name,base/name)
(base/'loaded_build.json').write_text(json.dumps(dict(app=args.app,bitstream_sha256=digest(bit),
    single_board_cpu_measurement=args.single_board_cpu,hardware_root=str(hardware_root),
    elf_sha256=digest(elf),pnr_setup_min_ns=min(r['slack_ns'] for r in pnr['timing']['setup']),
    pnr_hold_min_ns=min(r['slack_ns'] for r in pnr['timing']['hold']),
    source_sha256=pgm['source_sha256']),indent=2)+'\n',encoding='utf-8')
env=tool_environment(home)
env['PYTHONPATH']=str(home/'debugger/bin')+';'+str(home/'pgm/bin')
enumeration=subprocess.run([str(home/'python311/bin/python.exe'),str(home/'pgm/bin/efx_pgm/ftdi_program.py'),
    '--list_usb'],env=env,capture_output=True,text=True,check=True)
(base/'devices.log').write_text(enumeration.stdout+enumeration.stderr,encoding='utf-8')
urls=re.findall(r'url\[0\]:\s*(ftdi://\S+)',enumeration.stdout)
# 只接一块板时自动选中；同时接多块时必须用 --ftdi-url 明确指定目标板。
if args.ftdi_url:
    if args.ftdi_url not in urls:raise RuntimeError('Requested interface is not attached; see devices.log')
elif len(urls)==1:
    args.ftdi_url=urls[0]
else:
    raise RuntimeError('Several boards attached; pass --ftdi-url of the target board; see devices.log')
# 把 pyftdi 的 总线:地址 换算成 OpenOCD 的物理位置（总线-端口路径），保证调试器连到同一块板。
# 原厂工具的 URL 里总线和地址是十六进制（地址 13 写作 d）。
bus_address=re.fullmatch(r'ftdi://0x0403:0x6011:([0-9a-fA-F]+):([0-9a-fA-F]+)/1',args.ftdi_url)
if not bus_address:raise RuntimeError('Unexpected programming interface URL')
bus_address=[str(int(x,16)) for x in bus_address.groups()]
location=subprocess.run([str(home/'python311/bin/python.exe'),'-c',
    'from pyftdi.usbtools import UsbTools\n'
    'for d in UsbTools._find_devices(0x0403,0x6011,True):print(d.bus,d.address,".".join(map(str,d.port_numbers or ())))'],
    env=env,capture_output=True,text=True,check=True)
ports=[line.split()[2] for line in location.stdout.splitlines()
       if len(line.split())==3 and line.split()[:2]==bus_address]
if len(ports)!=1:raise RuntimeError('Cannot find USB port of the programming interface')
usb_location=bus_address[0]+'-'+ports[0]
print('Programming',args.app,'on',args.ftdi_url,'USB location',usb_location,flush=True)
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
        '-f',str(package/'openocd.cfg'),'-c',f'adapter usb location {usb_location}','-c',f'tcl_port {TCL_PORT}'],cwd=package,stdout=log,stderr=subprocess.STDOUT,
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
    if 'HOST_COMMAND_ERROR' in output: raise RuntimeError(output)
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
print('FIRMWARE_READBACK_PASS',flush=True)
start_words=struct.unpack('<6I',(package/'start.bin').read_bytes())
assert start_words==(0x100f,0x13,0x13,0x13,0x10b7,0x8067), 'Firmware startup instructions differ'
values=' '.join(hex(x) for x in start_words)
rpc('write_memory 0xf9000fc0 32 {'+values+'}; '
    'if {[read_memory 0xf9000fc0 32 6] ne {'+values+'}} {error "Start code readback differs"}; '
    'echo ONCHIP_START_READBACK_PASS')
start=(package/'start_firmware.tcl').read_text()
(base/'start_live.tcl').write_text(start)
rpc('source {'+(bringup/'raw_debug_probe.tcl').as_posix()+'}')
if args.single_board_cpu:
    # The TX's staged state registers provide the same mode/config/phase ABI.
    # Commit while the CPU is halted: TX offset 0x118 means pending, whereas
    # the RX uses it for errors. Pending must be clear before firmware starts.
    # Disable accelerator arbitration preferences, as on the software board.
    rpc('write_memory 0xf8102020 32 {0}; '
        'write_memory 0xf8101130 32 {0x840100 0x8007ff}; '
        'write_memory 0xf8101104 32 {0 1180672 1}; sleep 40; '
        'if {[lindex [read_memory 0xf810110c 32 1] 0] != 1 || '
        '[lindex [read_memory 0xf8101118 32 1] 0] != 0} {error "Test state not committed"}; '
        'echo SINGLE_BOARD_CPU_TEST_STATE_READY')
rpc('source {'+(base/'start_live.tcl').as_posix()+'}; engine_start_firmware')
print('FIRMWARE_RUNNING',args.app,flush=True)

(base/'summary.json').write_text(json.dumps(dict(status='LOAD_AND_READBACK_PASS',app=args.app,
    hardware_tested=True,application_tested=False,flash_written=False,
    single_board_cpu_measurement=args.single_board_cpu,
    bitstream_sha256=digest(bit),elf_sha256=digest(elf)),indent=2)+'\n',encoding='utf-8')
print('Load record:',base,flush=True)
