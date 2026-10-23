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
process.stdout.write(JSON.stringify(cases.map((config,i)=>{{
    // Reset has an empty payload; its resulting settings are the current defaults.
    const applied=encode(config),word=offset=>applied[offset]|(applied[offset+1]<<8)|(applied[offset+2]<<16);
    return {{packet:Array.from(encode(config,i===cases.length-1)),
             expected:[word(2)&65535,applied[4],word(5),word(8)]}};
}})));'''
cases=json.loads(subprocess.run([shutil.which('node'),'--input-type=module','-e',js],capture_output=True,check=True).stdout)
rows=[]
with serial.Serial(a.port,115200,timeout=.2) as port:
    try:
        for case in cases:
            count,flags,details,style=case['expected']
            port.reset_input_buffer();port.write(bytes(case['packet']));deadline=time.monotonic()+5
            while time.monotonic()<deadline:
                line=port.readline().decode(errors='replace').strip()
                words=line.split()
                if len(words)==13 and words[0]=='BLT':
                    values=list(map(int,words[1:]));
                    if values[:2]+values[10:12]==[count,flags,details,style]:break
            else:raise AssertionError(f'No board acknowledgement for {case["expected"]}')
            assert values[8]==0 and values[9]>0,values
            if flags&64:assert values[2]==0,values
            rows.append(dict(count=count,flags=flags,details=details,style=style,telemetry=values))
    finally:
        # Leave the user at the verified default; reset is explicitly part of this check.
        port.write(bytes(cases[-1]['packet']));port.flush()
(a.output/'serial.json').write_text(json.dumps(dict(status='PASS',hardware_tested=True,port=a.port,
    scope='browser encoder to UART to firmware decoder to status response; no physical gamepad press',rows=rows),indent=2))
print('BITBLT_SERIAL_PASS zero / 17 windows / three layers / pause / current defaults')
