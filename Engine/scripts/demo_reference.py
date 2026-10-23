"""Current shared C demo reference for accelerator pixel checks.

Arithmetic/clip correctness is checked separately by check_software_render.py.
HUD metrics are live on the board, so pixel comparisons exclude its 192 rows.
"""
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess

ROOT = Path(__file__).resolve().parents[1]


class DemoReference:
    def __init__(self, output):
        self.output = Path(output).resolve()
        self.output.mkdir(parents=True, exist_ok=True)
        sources = [ROOT/'software/tests/demo_reference.c', ROOT/'software/drivers/software_render.c',
                   *sorted((ROOT/'software/bitblt_demo').glob('*.c'))]
        inputs = [*sources, *sorted((ROOT/'software/include').glob('*.h')),
                  *sorted((ROOT/'software/bitblt_demo').glob('*.h')), Path(__file__).resolve()]
        self.hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
        self.exe = self.output/'demo_reference.exe'
        cc = shutil.which('gcc')
        if not cc:
            raise RuntimeError('Host GCC required')
        subprocess.run([cc, '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-I', str(ROOT/'software/include'),
                        *map(str, sources), '-o', str(self.exe)], check=True)
        self.verify_sources()

    def verify_sources(self):
        for name, digest in self.hashes.items():
            if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
                raise RuntimeError(f'Source changed during pixel check: {name}')

    def render(self, name, count, flags, details, style, phase):
        self.verify_sources()
        path = self.output/(name+'.rgb565')
        run = subprocess.run([str(self.exe), *map(str, (count, flags, details, style, phase)), str(path)],
                             capture_output=True, text=True, timeout=120)
        if run.returncode or 'DEMO_REFERENCE_PASS' not in run.stdout:
            raise RuntimeError(run.stdout+run.stderr)
        data = path.read_bytes()
        assert len(data) == 960*1080*2
        record = dict(status='PASS', hardware_tested=False, count=count, flags=flags, details=details,
                      style=style, phase=phase, source_sha256=self.hashes,
                      image_sha256=hashlib.sha256(data).hexdigest())
        path.with_suffix('.json').write_text(json.dumps(record, indent=2)+'\n', encoding='utf-8')
        return data


def probes():
    # Dense deterministic coverage includes each visible corner and irregular
    # positions around the renderer's 64-pixel tile and 8-pixel DDR boundaries.
    return list(dict.fromkeys([(0, 192), (959, 192), (0, 1079), (959, 1079)]+
                [(x, y) for y in (193, 255, 256, 319, 511, 512, 639, 640, 767, 895, 1023, 1078)
                 for x in (1, 7, 8, 63, 64, 127, 128, 255, 256, 479, 511, 512, 767, 895, 958)]))


def pixel(data, x, y):
    assert 0 <= x < 960 and 192 <= y < 1080
    return struct.unpack_from('<H', data, 2*(960*y+x))[0]
