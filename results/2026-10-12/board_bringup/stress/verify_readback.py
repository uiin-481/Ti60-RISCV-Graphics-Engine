"""Compare GDB memory dumps with the pinned stress ELF; no device access."""
import hashlib
import json
from pathlib import Path


def verify(base):
    record = json.loads((base / 'readback_manifest.json').read_text(encoding='utf-8'))
    elf = Path(record['elf'])
    if hashlib.sha256(elf.read_bytes()).hexdigest() != record['elf_sha256']:
        print('READBACK_FAIL: stress ELF changed')
        return 1
    failed = False
    for section in record['sections']:
        path = base / section['dump']
        if not path.exists():
            print('MISSING:', section['name'])
            failed = True
            continue
        data = path.read_bytes()
        matched = (len(data) == section['size'] and
                   hashlib.sha256(data).hexdigest() == section['sha256'])
        print(('MATCH' if matched else 'MISMATCH') + ': ' + section['name'])
        failed |= not matched
    print('READBACK_FAIL' if failed else 'READBACK_PASS')
    return int(failed)


if __name__ == '__main__':
    raise SystemExit(verify(Path(__file__).resolve().parent))
