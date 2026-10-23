"""Embed this project's web assets in firmware flash; no filesystem image needed."""
from pathlib import Path
import gzip
import hashlib
import json


def generate(project):
    files = {p.relative_to(project / 'web').as_posix(): p
             for p in (project / 'web').rglob('*') if p.is_file()}
    types = {'.html': 'text/html; charset=utf-8', '.css': 'text/css; charset=utf-8',
             '.mjs': 'text/javascript; charset=utf-8', '.webp': 'image/webp', '.svg': 'image/svg+xml'}
    lines = ['#pragma once', '#include <Arduino.h>',
             'struct WebAsset { const char *uri, *type; const uint8_t *data; size_t size; bool gzip; const char *etag; };']
    entries = []
    for i, (name, path) in enumerate(sorted(files.items())):
        data = path.read_bytes()
        compress = path.suffix != '.webp'
        if compress:
            data = gzip.compress(data, compresslevel=9, mtime=0)
        etag = '"' + hashlib.sha256(data).hexdigest() + '"'
        lines.append(f'static const uint8_t web_{i}[] PROGMEM = {{')
        for start in range(0, len(data), 24):
            lines.append(','.join(str(b) for b in data[start:start + 24]) + ',')
        lines.append('};')
        entries.append('{' + ','.join([json.dumps('/' + name), json.dumps(types[path.suffix]),
                                      f'web_{i}', f'sizeof(web_{i})', str(compress).lower(), json.dumps(etag)]) + '}')
    lines.append('static const WebAsset webAssets[] = {' + ',\n'.join(entries) + '};\n')
    output = project / '.pio' / 'generated' / 'web_assets.h'
    output.parent.mkdir(parents=True, exist_ok=True)
    content = '\n'.join(lines)
    if not output.exists() or output.read_text(encoding='utf-8') != content:
        output.write_text(content, encoding='utf-8')
    print(f'Embedded {len(entries)} web assets in flash')
    return output.parent


if __name__ == '__main__':
    generate(Path(__file__).resolve().parents[1])
else:
    Import('env')
    env.Append(CPPPATH=[str(generate(Path(env['PROJECT_DIR'])))])
