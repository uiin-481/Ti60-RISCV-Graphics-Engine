"""Validate browser-encoded commands on the flashed FPGA through its UART."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import time
import serial

ROOT=Path(__file__).resolve().parents[1]

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--port',default='COM14')
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    rows=[('help 2',True,'1..96'),('god on',False,'Start a game'),
          ('god off',True,'OFF'),('status',True,'Ghost: OFF'),('god on',True,'ON'),
          ('spawn chaser 12',True,'Spawned 12/12'),('spawn stealth 4',True,'Spawned 4/4'),
          ('upgrade damage 2',True,'+2/2'),('upgrades',True,'Dmg:'),
          ('weapon bolt blast',True,'blast'),('weapons',True,'Bolt:BLAST'),
          ('evolve reset',True,'reset'),('evolve preset plasma',True,'PLASMA FIELD unlocked'),
          ('evolutions',True,'PLASMA'),('boss spawn',True,'OK'),('boss phase 2',True,'OK'),
          ('boss status',True,'phase=2'),('boss phase 3',True,'OK'),
          ('boss status',True,'phase=3'),('boss kill',True,'OK')]
    module=(ROOT/'web/controller/protocols/game.mjs').as_uri()
    mode=(ROOT/'web/controller/protocols/mode.mjs').as_uri()
    js=f'import {{encodeCommand,encodePacket}} from {json.dumps(module)}; import {{encodeMode}} from {json.dumps(mode)};\n'
    js+=f'const rows={json.dumps(rows)};\n'
    js+='process.stdout.write(JSON.stringify({commands:rows.map(([line],i)=>[...encodeCommand(line,40001+i)]),game:[...encodeMode("game")],demo:[...encodeMode("demo")],start:[...encodePacket(0,16)],pause:[...encodePacket(0,32)],final:[...encodeCommand("status",41000)]}));'
    wire=json.loads(subprocess.run(['node','--input-type=module','-e',js],capture_output=True,text=True,check=True).stdout)
    uart=serial.Serial(port=None,baudrate=115200,timeout=.1)
    uart.dtr=False;uart.rts=False;uart.port=args.port;uart.open()
    received=[];checks=[]
    def read_until(match,seconds=5):
        deadline=time.monotonic()+seconds
        while time.monotonic()<deadline:
            line=uart.readline().decode(errors='replace').strip()
            if line:
                received.append(line);(out/'uart.log').write_text('\n'.join(received)+'\n')
                if match(line): return line
        raise RuntimeError('No matching board response: '+repr(received[-6:]))
    def send(data):uart.write(bytes(data));uart.flush()
    def mode_switch(name):
        send(wire[name]);read_until(lambda line:line=='APP '+('1' if name=='game' else '0'))
    try:
        uart.reset_input_buffer();mode_switch('game')
        for i,(command,ok,contains) in enumerate(rows):
            if i==2:
                send(wire['start']);time.sleep(.15);send(wire['pause']);time.sleep(.15)
            send(wire['commands'][i])
            line=read_until(lambda line:line.startswith(f'SP {40001+i} '))
            match=re.fullmatch(r'SP ([0-9]+) (OK|ERR) (.+)',line)
            assert match and (match[2]=='OK')==ok and contains in match[3],line
            checks.append(dict(command=command,reply=line));print(line,flush=True)
    finally:
        # Leave a clean normal game, without any test upgrades or invulnerability.
        try:mode_switch('demo');mode_switch('game')
        finally:uart.close()
    uart.open()
    try:
        send(wire['final']);final=read_until(lambda line:line.startswith('SP 41000 '))
        assert 'Enemies: 0 / 96' in final and 'Ghost: OFF' in final and 'Demo: OFF' in final and 'Tick: 0' in final,final
    finally:uart.close()
    result=dict(status='STARPORT_CONSOLE_BOARD_PASS',port=args.port,checks=checks,
                browser_encoder_used=True,final_state='TITLE',final_reply=final)
    (out/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
    print('STARPORT_CONSOLE_BOARD_PASS commands='+str(len(checks))+' final=clean_title',flush=True)

if __name__=='__main__':main()
