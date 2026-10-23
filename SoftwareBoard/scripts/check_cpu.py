"""One short host pixel check for the production CPU renderer."""
import argparse,hashlib,json,shutil,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];ENGINE=ROOT.parent/'Engine'
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,default=ROOT/'build/checks/cpu')
    out=parser.parse_args().output.resolve();out.mkdir(parents=True,exist_ok=True)
    sources=[ROOT/'sim/cpu_pixels.c',ENGINE/'software/drivers/software_render.c',*sorted((ENGINE/'software/bitblt_demo').glob('*.c'))]
    inputs=sources+sorted((ENGINE/'software/include').glob('*.h'))+[ENGINE/'software/bitblt_demo/sine_table.h',Path(__file__).resolve()]
    hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    exe=out/'cpu_pixels.exe'
    subprocess.run([shutil.which('gcc'),'-std=c11','-O2','-Wall','-Wextra','-Werror','-I',str(ENGINE/'software/include'),
        *map(str,sources),'-o',str(exe)],check=True)
    result=subprocess.run([str(exe)],capture_output=True,text=True,timeout=120)
    if result.returncode:raise RuntimeError(result.stdout+result.stderr)
    assert 'CPU_PIXELS_PASS' in result.stdout
    assert hashes=={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs},'Test inputs changed while running'
    (out/'summary.json').write_text(json.dumps({'status':'PASS','result':result.stdout.strip(),
        'scope':'Host RGB565 behavior; not CPU-board speed or physical HDMI validation',
        'source_sha256':hashes},indent=2)+'\n')
    print(result.stdout.strip())
if __name__=='__main__':main()
