"""Compare actual browser packets and ESP control output with the current FPGA parser."""
from pathlib import Path
import hashlib
import json
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
ENGINE = ROOT.parent / 'Engine'
OUT = ROOT / '.pio' / 'host-check'
OUT.mkdir(parents=True, exist_ok=True)


def run(args):
    result = subprocess.run([str(x) for x in args], capture_output=True, text=True, timeout=90)
    if result.returncode:
        raise RuntimeError(result.stdout + result.stderr)
    if result.stdout:
        print(result.stdout.strip())
    return result.stdout


node, cc, cxx = (shutil.which(name) for name in ('node', 'gcc', 'g++'))
assert node and cc and cxx, 'Need Node.js and host GCC/G++ on PATH'
assert (ENGINE / 'software/drivers/controller.c').is_file(), 'Place Engine next to ESP32S3 for the FPGA parser check'
protocol = ROOT / 'web' / 'protocols' / 'demo.mjs'
script = f'import {{encode,sceneDefaults,defaults}} from {json.dumps(protocol.as_uri())};\n' + '''
const cases=Array.from({length:5},(_,i)=>sceneDefaults(i));
cases.push({...defaults,count:4096,size:3,mode:1,width:768,height:640,color:65535,alpha:255,speed:2,test:3,picture:1});
cases.push({...sceneDefaults(4),count:32768,size:3,concentrated:1,alpha:255});
cases.push({...defaults,count:0,size:0,width:1,height:1,color:0,alpha:0,speed:0,key_enable:0,paused:1});
let seed=0x12345678;
function next(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
for(let i=0;i<128;i++) {
  const test=next(5);
  cases.push({...defaults,test,mode:test>=3?1:0,count:next(test===4?32769:4097),size:next(4),concentrated:next(2),
    speed:next(3),paused:next(2),width:1+next(768),height:1+next(640),picture:next(2),
    key_enable:next(2),color:next(65536),alpha:next(256)});
}
process.stdout.write(JSON.stringify(cases.map(config=>({config,bytes:[...encode(config)]}))));
'''
cases = json.loads(subprocess.run([node, '--input-type=module', '-e', script], check=True, capture_output=True, text=True).stdout)
fields = 'count size concentrated mode speed paused width height color alpha test picture key_enable'.split()
rows = [f'{{{{{",".join(str(c["config"][k]) for k in fields)}}},{{{",".join(map(str,c["bytes"]))}}}}}' for c in cases]
(OUT / 'browser_fixtures.h').write_text('struct Fixture { ti60::Demo config; uint8_t bytes[12]; };\n'
    + 'static const Fixture demoFixtures[] = {\n' + ',\n'.join(rows) + '\n};\n', encoding='utf-8')
sources = [ENGINE / path for path in ('software/drivers/controller.c', 'software/drivers/gamepad_serial.c', 'software/bitblt_demo/demo.c')]
sources.append(ROOT/'tests/fpga_parser.c')
objects = []
for source in sources:
    obj = OUT / (source.stem + '.o')
    run([cc, '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-I', ENGINE/'software/include', '-c', source, '-o', obj])
    objects.append(obj)
exe = OUT / 'control_check.exe'
command_js=f'import {{encodeCommand}} from {json.dumps((ROOT/"web/protocols/game.mjs").as_uri())};\n'
command_js+='process.stdout.write(JSON.stringify(["status","god on","evolve preset plasma","boss phase 3","x".repeat(95)].map((line,i)=>[...encodeCommand(line,100+i)])));'
command_cases=json.loads(subprocess.run([node,'--input-type=module','-e',command_js],check=True,capture_output=True,text=True).stdout)
(OUT/'browser_commands.h').write_text('struct CommandFixture { unsigned size; uint8_t bytes[101]; };\nstatic const CommandFixture commandFixtures[] = {\n'+
    ',\n'.join('{'+str(len(row))+',{'+','.join(map(str,row))+'}}' for row in command_cases)+'\n};\n')
run([cxx, '-std=c++17', '-O2', '-Wall', '-Wextra', '-Werror', '-I', ROOT/'include', '-I', OUT,
     '-I', ENGINE/'software/include', ROOT/'tests/control_check.cpp', *objects, '-o', exe])
output = run([exe])
for name in ('input_check', 'haptics_check', 'transport_check'):
    extra = OUT / (name+'.exe')
    run([cxx, '-std=c++17', '-O2', '-Wall', '-Wextra', '-Werror', '-I', ROOT/'include',
         '-I', ENGINE/'software/Game-Starport/include', ROOT/('tests/'+name+'.cpp'), '-o', extra])
    output += run([extra])
for path in (ROOT/'web').rglob('*.mjs'):
    run([node, '--check', path])
    for dependency in re.findall(r"from\s+['\"](\.[^'\"]+)['\"]", path.read_text(encoding='utf-8')):
        assert (path.parent/dependency).is_file(), f'Missing module: {path}: {dependency}'

# Check all literal DOM references against the actual page, and local asset paths.
html = (ROOT/'web/index.html').read_text(encoding='utf-8')
app = (ROOT/'web/app.mjs').read_text(encoding='utf-8')
ids = set(re.findall(r'\bid="([^"]+)"', html))
missing = set(re.findall(r"\$\('([^']+)'\)", app)) - ids
assert not missing, f'Unknown DOM IDs: {missing}'
for path in re.findall(r'(?:src|href)="([^"#]+)"', html):
    if path not in ('./',) and '://' not in path:
        assert (ROOT/'web'/path).is_file(), f'Missing web asset: {path}'
css = (ROOT/'web/styles.css').read_text(encoding='utf-8')
for path in re.findall(r"url\(['\"]?([^)'\"]+)", css):
    if not path.startswith(('#', 'data:')):
        assert (ROOT/'web'/path).is_file(), f'Missing CSS asset: {path}'
for path in (ROOT/'web/protocols').glob('*.mjs'):
    assert path.read_bytes() == (ENGINE/'web/controller/protocols'/path.name).read_bytes(), 'Protocol snapshot differs from current Engine'
inputs = [ROOT/'include/control.h', ROOT/'include/command_router.h', ROOT/'tests/control_check.cpp', protocol, *sources, ROOT/'web/app.mjs', ROOT/'src/main.cpp', ROOT/'src/xbox_ble.cpp']
inputs += [ROOT/'include/haptics.h', ROOT/'include/xbox_ble.h', ROOT/'tests/haptics_check.cpp', ROOT/'tests/input_check.cpp']
inputs += [ROOT/'include'/name for name in ('http_cache.h', 'network_outbox.h', 'wifi_channel.h', 'config.h')]
inputs += [ROOT/'tests/transport_check.cpp', ROOT/'scripts/embed_web.py']
(OUT/'summary.json').write_text(json.dumps({'status':'PASS','hardware_tested':False,'output':output.strip(),
    'sha256':{str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}}, indent=2)+'\n', encoding='utf-8')
print('PASS DOM references, local assets, and current Engine protocol snapshot')
