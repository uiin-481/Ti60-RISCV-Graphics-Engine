"""Back up, program and independently read back the complete Starport Flash package.

Uses the vendor Ti60 JTAG-to-Flash bridge. No timing/build checks are bypassed.
The output records device operations and preserves the previous 8 MiB image.
"""
import argparse
import hashlib
import json
from pathlib import Path
import socket
import subprocess
import time
import serial
from build_board_reference import tool_environment

ROOT=Path(__file__).resolve().parents[1]

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--package',type=Path,default=ROOT/'build/flash/soc_controller')
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--ftdi-url',required=True)
    parser.add_argument('--port',default='COM14')
    # 软件板不输出 STARPORT_READY，可设为 0 跳过启动串口等待。
    parser.add_argument('--startup-seconds',type=float,default=90)
    # 2026-10-26 实测 6 MHz 写应用镜像会超时，3 MHz 可成功。
    parser.add_argument('--jtag-clock',type=int,default=6000000)
    args=parser.parse_args()
    package=args.package.resolve(); out=args.output.resolve()
    manifest=json.loads((package/'manifest.json').read_text(encoding='utf-8'))
    assert manifest['status']=='FLASH_IMAGE_READY'
    for name,digest in manifest['source_sha256'].items():
        assert sha(Path(name))==digest, 'Changed source: '+name
    for name,digest in manifest['output_sha256'].items():
        assert sha(package/name)==digest, 'Changed package: '+name
    for name in ('pnr','pgm'):
        record=json.loads((package/(name+'_manifest.json')).read_text())
        assert record['status']=='PASS'
        if name=='pnr': assert record['timing']['passed']
    # Never race a debugger that owns the same USB interface.
    with socket.socket() as probe:
        probe.bind(('127.0.0.1',16666))
    out.mkdir(parents=True,exist_ok=False)
    home=Path('E:/Efinity/2026.1')
    env=tool_environment(home)
    env['PYTHONPATH']=str(home/'debugger/bin')+';'+str(home/'pgm/bin')
    tool=[str(home/'python311/bin/python.exe'),str(home/'pgm/bin/efx_pgm/ftdi_program.py')]
    common=['-u',args.ftdi_url,'-b','Generic Board Profile Using FT4232H','--jtag_clock_freq',str(args.jtag_clock)]
    commands=[]
    def run(name,arguments):
        print(name,flush=True)
        command=tool+arguments+common
        started=time.time()
        with (out/(name+'.log')).open('w') as log:
            result=subprocess.run(command,env=env,stdout=log,stderr=subprocess.STDOUT,timeout=900)
        commands.append(dict(stage=name,command=command,returncode=result.returncode,seconds=time.time()-started))
        (out/'progress.json').write_text(json.dumps(commands,indent=2)+'\n')
        if result.returncode: raise RuntimeError('Vendor programmer failed: '+str(out/(name+'.log')))
        log_text=(out/(name+'.log')).read_text(encoding='utf-8',errors='replace')
        marker='Flash verify successful' if name.startswith('program_') else (
            'finished with JTAG programming' if name in ('bridge','boot') else 'Flash device:')
        if marker not in log_text or 'ERROR:' in log_text:
            raise RuntimeError('Programmer did not confirm '+name+': '+log_text[-2000:])
        if name=='bridge' and 'Device ID read from JTAG: 0x10660A79' not in log_text:
            raise RuntimeError('Connected FPGA is not Ti60F225')
    run('bridge',[str(home/'pgm/fli/titanium/u10660A79.bit'),'-m','jtag'])
    run('backup',['-m','jtag_bridge','--jtag_bridge_mode','read','--address','0',
                  '--num_bytes','8388608','-o',str(out/'flash_before.hex')])
    before=bytes.fromhex((out/'flash_before.hex').read_text())
    assert len(before)==8388608
    (out/'flash_before.bin').write_bytes(before)
    (out/'backup.json').write_text(json.dumps(dict(bytes=len(before),sha256=sha(out/'flash_before.bin'),
        ftdi_url=args.ftdi_url,package_sha256=sha(package/'manifest.json')),indent=2)+'\n')
    readbacks=[]
    for index,item in enumerate(manifest['images']):
        expected=bytes.fromhex((package/item['file']).read_text())
        assert len(expected)==item['bytes'] and item['offset']+len(expected)<=8388608
        if before[item['offset']:item['offset']+len(expected)]==expected:
            print(f"unchanged_{index}: full Flash backup already matches",flush=True)
            readbacks.append(dict(**item,sha256=hashlib.sha256(expected).hexdigest(),written=False))
            continue
        run(f'program_{index}',[str(package/item['file']),'-m','jtag_bridge','--address',str(item['offset']),
                               '--jtag_bridge_mode','all','--verify_method','hostx1'])
        target=out/f'readback_{index}.hex'
        run(f'readback_{index}',['-m','jtag_bridge','--jtag_bridge_mode','read','--address',str(item['offset']),
                                 '--num_bytes',str(len(expected)),'-o',str(target)])
        actual=bytes.fromhex(target.read_text())
        assert actual==expected, 'Flash readback differs: '+item['file']
        readbacks.append(dict(**item,sha256=hashlib.sha256(actual).hexdigest(),written=True))
    # Reconfigure the same verified FPGA image. Its ROM loads the application
    # and Starport assets from Flash. Physical power cycling remains distinct.
    uart=serial.Serial(port=None,baudrate=115200,timeout=.2)
    uart.dtr=False; uart.rts=False; uart.port=args.port; uart.open()
    startup=[]
    try:
        uart.reset_input_buffer()
        run('boot',[str(package/'ti60_board_top.bit'),'-m','jtag'])
        deadline=time.monotonic()+args.startup_seconds
        while time.monotonic()<deadline:
            line=uart.readline().decode(errors='replace').strip()
            if line:
                startup.append(line); print(line,flush=True)
                (out/'startup_uart.log').write_text('\n'.join(startup)+'\n')
                if '_ERROR' in line: break
            if any(x.startswith('STARPORT_READY') for x in startup): break
    finally:
        uart.close()
    (out/'summary.json').write_text(json.dumps(dict(status='FLASH_PROGRAM_AND_READBACK_PASS',
        flash_written=True,cold_boot_tested=False,ftdi_url=args.ftdi_url,
        package=str(package),package_sha256=sha(package/'manifest.json'),
        backup=str(out/'flash_before.bin'),readbacks=readbacks,commands=commands,
        startup_uart=startup,starport_ready=any(x.startswith('STARPORT_READY') for x in startup)),indent=2)+'\n')
    print('STARPORT_FLASH_PROGRAM_AND_READBACK_PASS',flush=True)

if __name__=='__main__': main()
