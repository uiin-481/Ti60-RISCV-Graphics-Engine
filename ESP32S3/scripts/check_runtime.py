"""Bounded host integration check of actual main.cpp, substituting device I/O."""
from pathlib import Path
import json
import re
import runpy
import shutil
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
out = root / '.pio' / 'runtime-check'
stubs = out / 'stubs'
stubs.mkdir(parents=True, exist_ok=True)
for name in ('Arduino.h', 'DNSServer.h', 'WebServer.h', 'WebSocketsServer.h', 'WiFi.h', 'esp_wifi.h', 'freertos/semphr.h'):
    path = stubs / name
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text('#include ' + json.dumps((root / 'tests/runtime_fakes.h').as_posix()) + '\n')
subprocess.run([sys.executable, root / 'scripts/embed_web.py'], check=True, timeout=20)
cxx = shutil.which('g++')
assert cxx, 'Need host G++ on PATH'
subprocess.run([cxx, '-std=c++17', '-O2', '-Wall', '-Wextra', '-Werror', '-pthread',
                '-I', stubs, '-I', root / 'include', '-I', root / '.pio/generated',
                '-I', root / '.pio/libdeps/esp32s3_supermini/ArduinoJson/src',
                root / 'tests/runtime_check.cpp', '-o', out / 'runtime_check.exe'], check=True, timeout=90)
subprocess.run([out / 'runtime_check.exe'], check=True, timeout=10)

# Check cache invalidation with the real generator, including compressed data.
generator = runpy.run_path(str(root / 'scripts/embed_web.py'), run_name='__main__')['generate']
with tempfile.TemporaryDirectory(dir=out) as folder:
    project = Path(folder)
    (project / 'web').mkdir()
    script = project / 'web/app.mjs'
    script.write_text('export const version = 1;')
    table = generator(project) / 'web_assets.h'
    first = table.read_bytes()
    generator(project)
    assert table.read_bytes() == first, 'Identical resources must keep their ETags'
    first_tag = re.findall(rb'[a-f0-9]{64}', first)[0]
    script.write_text('export const version = 2;')
    generator(project)
    assert first_tag not in table.read_bytes(), 'Changed resource must invalidate its cached body'
print('PASS generated resource ETags: repeatable build and firmware update invalidation')
