"""校验解压交付包内全部文件，清单路径相对包根目录，不依赖原电脑路径。"""
import hashlib
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
def main():
    manifest=json.loads((ROOT/'package_manifest.json').read_text(encoding='utf-8'))
    errors=[]
    for name,h in manifest['sha256'].items():
        p=ROOT/name
        if not p.is_file() or hashlib.sha256(p.read_bytes()).hexdigest()!=h:errors.append(name)
    if errors:raise SystemExit('PACKAGE_FAIL: '+', '.join(errors))
    print(f'PACKAGE_PASS files={len(manifest["sha256"])}; physical board not tested')
if __name__=='__main__':main()
