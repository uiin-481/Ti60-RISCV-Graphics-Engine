"""Build the 4 KiB Flash boot program and install the existing CPU RAM bytes."""
import argparse
import hashlib
import json
import subprocess
from pathlib import Path
from build_board_reference import REFERENCE

ROOT = Path(__file__).resolve().parents[1]
BOARD = ROOT / 'board/ti60f225'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cc', type=Path, required=True)
    args = parser.parse_args()
    cc = args.cc.resolve()
    prefix = cc.name.removesuffix('gcc.exe')
    out = ROOT / 'build/flash_boot'
    out.mkdir(parents=True, exist_ok=True)
    vendor = REFERENCE / 'par/ddr_demo_ti60/embedded_sw/soc'
    elf = out / 'flash_boot.elf'
    command = [str(cc), '-march=rv32im', '-mabi=ilp32', '-misa-spec=2.2',
               '-Os', '-ffreestanding', '-fno-builtin', '-fno-stack-protector',
               '-ffunction-sections', '-fdata-sections', '-msmall-data-limit=0',
               '-nostdlib', '-Wall', '-Wextra', '-Werror', '-Wno-unused-function',
               '-isystem', str(ROOT / 'build/platform_software/soc_controller/bsp_include'),
               '-isystem', str(vendor / 'software/standalone/driver'),
               str(BOARD / 'flash_boot.S'), str(BOARD / 'flash_boot.c'),
               '-T', str(BOARD / 'flash_boot.ld'), '-Wl,--gc-sections',
               '-Wl,-Map,' + str(out / 'flash_boot.map'), '-lgcc', '-o', str(elf)]
    subprocess.run(command, check=True)
    objcopy = cc.with_name(prefix + 'objcopy.exe')
    subprocess.run([str(objcopy), '-O', 'binary', str(elf), str(out / 'flash_boot.bin')], check=True)
    subprocess.run([str(objcopy), '-O', 'ihex', str(elf), str(BOARD / 'flash_boot.hex')], check=True)
    with (out / 'flash_boot.asm').open('w') as log:
        subprocess.run([str(cc.with_name(prefix + 'objdump.exe')), '-d', str(elf)], stdout=log, check=True)
    data = (out / 'flash_boot.bin').read_bytes()
    if len(data) > 4096 - 512:
        raise RuntimeError('Boot code exceeds reserved region')
    lanes = sorted(ROOT.glob('EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol*.bin'))
    if len(lanes) != 4:
        raise RuntimeError('Expected four existing CPU RAM lanes')
    ram_size = len(lanes[0].read_text().splitlines()) * 4
    image = data.ljust(ram_size, b'\0')
    for lane, path in enumerate(lanes):
        if len(path.read_text().splitlines()) * 4 != ram_size:
            raise RuntimeError('CPU RAM lane sizes differ')
        path.write_text('\n'.join(f'{b:08b}' for b in image[lane::4]) + '\n', encoding='ascii')
    inputs = [BOARD / ('flash_boot.' + suffix) for suffix in ('S', 'c', 'ld', 'hex')]
    inputs += sorted((ROOT / 'build/platform_software/soc_controller/bsp_include').glob('*.h'))
    inputs += sorted((vendor / 'software/standalone/driver').glob('*.h'))
    inputs += [Path(__file__).resolve()]
    digest = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
    (out / 'summary.json').write_text(json.dumps(dict(status='PASS', command=command,
        boot_bytes=len(data), ram_bytes=ram_size,
        source_sha256={str(p): digest(p) for p in inputs},
        output_sha256={str(p): digest(p) for p in [*lanes, elf, out / 'flash_boot.bin']},
        flash_application_offset=0x380000, application_entry=0x1000), indent=2) + '\n')
    print(f'FLASH_BOOT_BUILD_PASS {len(data)} bytes; installed {ram_size} RAM bytes')


if __name__ == '__main__':
    main()
