"""Package production ELF/BIN and a GDB load-and-verify script. No device access."""
import argparse,hashlib,json,shutil,struct
from pathlib import Path
from build_board_reference import REFERENCE
ROOT=Path(__file__).resolve().parents[1]
def main():
    p=argparse.ArgumentParser();p.add_argument('--app',choices=['soc_game_live','soc_render_benchmark','soc_scene_throughput','soc_scene_profile','soc_game_stress','soc_controller','software_board'],required=True)
    args=p.parse_args()
    target=ROOT.parent/'SoftwareBoard' if args.app=='software_board' else ROOT
    source=target/'build/software' if args.app=='software_board' else ROOT/'build/platform_software'/args.app
    record=json.loads((source/'summary.json').read_text(encoding='utf-8'))
    if record['status']!='COMPILE_AND_LINK_PASS':raise RuntimeError('Build production firmware first')
    for name,h in record['source_sha256'].items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest()!=h:raise RuntimeError('Rebuild modified source: '+name)
    binary=(source/(args.app+'.bin')).read_bytes();elf=(source/(args.app+'.elf')).read_bytes()
    if hashlib.sha256(binary).hexdigest()!=record['binary_sha256'] or hashlib.sha256(elf).hexdigest()!=record['elf_sha256']:
        raise RuntimeError('Firmware hash mismatch')
    entry=struct.unpack_from('<I',elf,24)[0]
    if entry!=0x1000:raise RuntimeError('Unexpected entry address')
    out=target/'build/download'/args.app;out.mkdir(parents=True,exist_ok=True)
    for suffix in ['elf','bin','hex','map','asm']:shutil.copyfile(source/(args.app+'.'+suffix),out/(args.app+'.'+suffix))
    assets_gdb=''
    if args.app=='soc_controller':
        shutil.copyfile(source/'starport.spak',out/'starport.spak')
        shutil.copyfile(source/'starport.json',out/'starport.json')
        assets_gdb=('restore starport.spak binary 0x07000000\n'
                    'monitor verify_image starport.spak 0x07000000 bin\n'
                    'set variable starport_asset_source = 0x4a544147\n')
    shutil.copyfile(ROOT/'board/ti60f225/openocd.cfg',out/'openocd.cfg')
    shutil.copyfile(ROOT/'vendor/cpu/cpu0.yaml',out/'cpu0.yaml')
    # Last cache line of the reserved 4 KiB boot region; workspace starts at
    # 0xf9001000. Run the vendor's FENCE.I/NOP sequence before the DDR jump.
    (out/'start.bin').write_bytes(struct.pack('<6I',0x100f,0x13,0x13,0x13,0x10b7,0x8067))
    shutil.copyfile(ROOT/'board/ti60f225/start_firmware.tcl',out/'start_firmware.tcl')
    (out/'start_debug.ps1').write_text(
        "param([string]$EfinityRoot='E:/Efinity/2026.1')\n"
        "$ErrorActionPreference='Stop'\n"
        "$server=Join-Path $EfinityRoot 'debugger/openocd/bin/openocd.exe'\n"
        "& $server -f (Join-Path $PSScriptRoot 'openocd.cfg')\n"
        "exit $LASTEXITCODE\n",encoding='utf-8')
    # Source from this directory after starting the vendor Sapphire USER1 debug
    # server. Reconfigure FPGA before each load; do not reset DDR after loading.
    (out/'load.gdb').write_text('set pagination off\nset confirm off\nset arch riscv:rv32\n'
        'set remotetimeout 250\nset mem inaccessible-by-default off\n'
        f'file {args.app}.elf\ntarget extended-remote localhost:3333\n'
        'monitor halt\nload\ncompare-sections\n'+assets_gdb+
        'restore start.bin binary 0xf9000fc0\n'
        'monitor verify_image start.bin 0xf9000fc0 bin\n'
        'set $a0 = 0\nset $a1 = 0\nset $pc = 0xf9000fc0\ncontinue\n',encoding='utf-8')
    (out/'manifest.json').write_text(json.dumps(dict(app=args.app,entry=entry,hardware_tested=False,
        startup='Reconfigure FPGA -> DDR calibration -> Sapphire USER1 GDB server -> load ELF -> compare sections -> start at 0x1000',
        firmware_source=record,sha256={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in out.iterdir() if p.is_file() and p.name!='manifest.json'}),
        ensure_ascii=False,indent=2),encoding='utf-8')
    print(f'Prepared {out}; no connection/download performed.')
if __name__=='__main__':main()
