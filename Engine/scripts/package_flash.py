"""Package the current accelerator bitstream and firmware for standalone boot."""
import argparse
import hashlib
import json
import shutil
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
APPLICATION_FLASH = 0x380000
ASSETS_FLASH = 0x400000


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def verify(entries):
    for name, expected in entries.items():
        if digest(name) != expected:
            raise RuntimeError('Rebuild changed input/output: ' + name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT / 'build/flash/soc_controller')
    args = parser.parse_args()
    board = ROOT / 'build/board'
    firmware = ROOT / 'build/download/soc_controller'
    pnr = json.loads((board / 'pnr_summary.json').read_text(encoding='utf-8'))
    pgm = json.loads((board / 'pgm_summary.json').read_text(encoding='utf-8'))
    boot = json.loads((ROOT / 'build/flash_boot/summary.json').read_text(encoding='utf-8'))
    fw = json.loads((firmware / 'manifest.json').read_text(encoding='utf-8'))
    if pnr['status'] != 'PASS' or not pnr['timing']['passed'] or pgm['status'] != 'PASS':
        raise RuntimeError('Current hardware must pass timing and bitstream generation')
    if pnr['source_sha256'] != pgm['source_sha256']:
        raise RuntimeError('PNR and bitstream sources differ')
    for record in (pnr, pgm, boot):
        verify(record['source_sha256'])
        verify(record['output_sha256'])
    verify(fw['firmware_source']['source_sha256'])
    verify({str(firmware / p): h for p, h in fw['sha256'].items()})
    program = (firmware / 'soc_controller.bin').read_bytes()
    elf = (firmware / 'soc_controller.elf').read_bytes()
    if not program or len(program) > 0x200000 - 0x1000:
        raise RuntimeError('Firmware exceeds application DDR region')
    if struct.unpack_from('<I', elf, 24)[0] != 0x1000:
        raise RuntimeError('Unexpected firmware entry')
    # All initialized ELF sections must be represented by this raw DDR image.
    shoff = struct.unpack_from('<I', elf, 32)[0]
    shsize, count = struct.unpack_from('<HH', elf, 46)
    for i in range(count):
        _, kind, flags, address, offset, size, *_ = struct.unpack_from('<10I', elf, shoff + i * shsize)
        if kind == 1 and flags & 2 and size:
            relative = address - 0x1000
            if relative < 0 or program[relative:relative + size] != elf[offset:offset + size]:
                raise RuntimeError('Initialized ELF data lies outside the Flash payload')
    bitstream = bytes.fromhex((board / 'ti60_board_top.hex').read_text())
    if len(bitstream) > APPLICATION_FLASH:
        raise RuntimeError('FPGA bitstream overlaps application Flash offset')
    application = struct.pack('<I', len(program)) + program
    if APPLICATION_FLASH + len(application) > ASSETS_FLASH:
        raise RuntimeError('Application overlaps the Starport asset region')
    assets=(firmware/'starport.spak').read_bytes()
    if assets[:4]!=b'SPAK' or struct.unpack_from('<I',assets,12)[0]!=len(assets):
        raise RuntimeError('Invalid Starport asset pack')
    if ASSETS_FLASH+len(assets)>8*1024*1024:
        raise RuntimeError('Assets exceed board Flash capacity')
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=True)
    (out / 'application.hex').write_text(''.join(f'{b:02X}\n' for b in application), encoding='ascii')
    (out / 'starport_assets.hex').write_text(''.join(f'{b:02X}\n' for b in assets), encoding='ascii')
    shutil.copy2(firmware/'starport.spak',out/'starport.spak')
    shutil.copy2(firmware/'starport.json',out/'starport.json')
    for source in (board / 'ti60_board_top.hex', board / 'ti60_board_top.bit', firmware / 'soc_controller.elf',
                   firmware / 'soc_controller.bin', ROOT / 'build/flash_boot/flash_boot.bin'):
        shutil.copy2(source, out / source.name)
    for name, record in (('pnr', pnr), ('pgm', pgm), ('boot', boot), ('firmware', fw)):
        (out / (name + '_manifest.json')).write_text(json.dumps(record, indent=2) + '\n')
    inputs = {**pgm['source_sha256'], **boot['source_sha256'], **fw['firmware_source']['source_sha256']}
    inputs[str(Path(__file__).resolve())] = digest(Path(__file__))
    record = dict(status='FLASH_IMAGE_READY', hardware_tested=False, flash_written=False,
                  startup='Power on -> FPGA configuration at Flash 0 -> DDR calibration -> boot RAM -> application copied from Flash 0x380004 to DDR 0x1000 -> default game',
                  flash_bytes=8 * 1024 * 1024,
                  images=[dict(file='ti60_board_top.hex', offset=0, bytes=len(bitstream)),
                          dict(file='application.hex', offset=APPLICATION_FLASH, bytes=len(application)),
                          dict(file='starport_assets.hex', offset=ASSETS_FLASH, bytes=len(assets))],
                  bitstream_bytes=len(bitstream), application_bytes=len(program),
                  application_flash_offset=APPLICATION_FLASH, application_entry=0x1000,
                  payload_format='little-endian uint32 byte count followed by production BIN',
                  source_sha256=inputs,
                  output_sha256={p.name: digest(p) for p in out.iterdir() if p.is_file() and p.name != 'manifest.json'})
    (out / 'manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    print(f'FLASH_IMAGE_READY {out}; FPGA {len(bitstream)} bytes + application {len(application)} bytes')


if __name__ == '__main__':
    main()
