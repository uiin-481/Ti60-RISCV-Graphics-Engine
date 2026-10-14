"""Pin the current stress ELF and generate direct-readback commands."""
import hashlib
import json
import struct
from pathlib import Path

base = Path(__file__).resolve().parent
root = base.parents[3]
elf = root / 'build/download/soc_game_stress/soc_game_stress.elf'
data = elf.read_bytes()
header = struct.unpack_from('<16sHHIIIIIHHHHHH', data)
assert data[:6] == b'\x7fELF\x01\x01' and header[2] == 243 and header[4] == 0x1000
sections = [struct.unpack_from('<IIIIIIIIII', data, header[6] + i * header[11])
            for i in range(header[12])]
names_section = sections[header[13]]
names = data[names_section[4]:names_section[4] + names_section[5]]
record = {'elf': str(elf), 'elf_sha256': hashlib.sha256(data).hexdigest(), 'sections': []}
gdb = ['set pagination off', 'set remotetimeout 250', 'set mem inaccessible-by-default off', 'monitor halt']
tcl = ['proc engine_load_stress {} {', '    halt', '    wait_halt 2000', f'    load_image {elf.as_posix()}']
for section in sections:
    if section[1] != 1 or not section[2] & 2 or not section[5]:
        continue
    name = names[section[0]:].split(b'\0', 1)[0].decode()
    dump = f'section-{len(record["sections"])}.bin'
    record['sections'].append({'name': name, 'address': section[3], 'size': section[5],
                              'sha256': hashlib.sha256(data[section[4]:section[4] + section[5]]).hexdigest(),
                              'dump': dump})
    path = (base / dump).as_posix()
    gdb.append(f'dump binary memory {path} 0x{section[3]:x} 0x{section[3]+section[5]:x}')
    tcl.append(f'    dump_image {path} 0x{section[3]:x} {section[5]}')
tcl += ['    echo STRESS_LOADED_AND_DUMPED_FOR_HOST_VERIFICATION', '}']
gdb.append(f'shell C:/Python312/python.exe {(base / "verify_readback.py").as_posix()}')
(base / 'readback_manifest.json').write_text(json.dumps(record, indent=2) + '\n')
(base / 'verify_readback.gdb').write_text('\n'.join(gdb) + '\n')
(base / 'load_via_tcl.tcl').write_text('\n'.join(tcl) + '\n')
print('Pinned current stress ELF:', record['elf_sha256'])
