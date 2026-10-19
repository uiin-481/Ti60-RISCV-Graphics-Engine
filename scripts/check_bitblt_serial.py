"""One short real UART control check; uses the actual browser packet encoder."""
import argparse,json,shutil,subprocess,time
from pathlib import Path
import serial
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--port',default='COM14');p.add_argument('--output',type=Path,required=True);a=p.parse_args()
a.output.mkdir(parents=True,exist_ok=True)
module=(ROOT/'web/controller/protocols/demo.mjs').as_uri()
js=f'''import {{encode,defaults}} from {json.dumps(module)};
const cases=[{{...defaults,count:0}},{{...defaults,count:17,size:3,concentrated:1}},{{...defaults,count:17,size:3,concentrated:1,paused:1}},defaults];
for(let i=0;i<cases.length;i++)process.stdout.write(Buffer.from(encode(cases[i],i===3)));'''
data=subprocess.run([shutil.which('node'),'--input-type=module','-e',js],capture_output=True,check=True).stdout
rows=[]
with serial.Serial(a.port,115200,timeout=.2) as port:
    try:
        for i,(count,flags) in enumerate(((0,19),(17,31),(17,95),(1024,19))):
            port.reset_input_buffer();port.write(data[i*6:(i+1)*6]);deadline=time.monotonic()+5
            while time.monotonic()<deadline:
                line=port.readline().decode(errors='replace').strip()
                words=line.split()
                if len(words)==11 and words[0]=='BLT':
                    values=list(map(int,words[1:]));
                    if values[:2]==[count,flags]:break
            else:raise AssertionError(f'No board acknowledgement for {count}, {flags}')
            assert values[8]==0 and values[9]>0,values
            if flags&64:assert values[2]==0,values
            rows.append(dict(count=count,flags=flags,telemetry=values))
    finally:
        # Leave the user at the verified default; reset is explicitly part of this check.
        port.write(data[-6:]);port.flush()
(a.output/'serial.json').write_text(json.dumps(dict(status='PASS',hardware_tested=True,port=a.port,
    scope='browser encoder to UART to firmware decoder to status response; no physical gamepad press',rows=rows),indent=2))
print('BITBLT_SERIAL_PASS zero / 17 particles / size 64 / concentrated / pause / reset')
