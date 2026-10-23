"""通过帧冻结握手读回相同帧的命令与RGB565，结束后恢复运行。"""
import argparse
import re
import time
from pathlib import Path
from probe_starport_board import paused_command,probe

CONTROL=0x00a00000+35*4

def capture(output):
    active=False
    try:
        paused_command(f'''
            set status [read_memory 0xa00000 32 40]
            if {{[lindex $status 0]!=0x53505431 || [lindex $status 15]!=0}} {{error "Starport is not running normally"}}
            if {{[lindex $status 29]!=0x07600000 || !([lindex [read_memory 0xf8100008 32 1] 0] & 2048)}} {{error "Exact capture requires the rectangle-list runtime"}}
            if {{[lindex $status 35]!=0}} {{error "Another capture already owns the frame"}}
            mww {CONTROL} 1
        ''')
        active=True
        deadline=time.monotonic()+10
        while time.monotonic()<deadline:
            time.sleep(.1)
            text=paused_command(f'echo "CAPTURE [read_memory {CONTROL} 32 1]"')
            match=re.search(r'^CAPTURE (\S+)',text,re.M)
            if not match: raise RuntimeError(text)
            state=int(match[1],0)
            if state==3: return probe(output,True)
            if state==0: raise RuntimeError('Capture cancelled by a mode change')
        raise RuntimeError('Frame did not finish within the capture window')
    finally:
        if active: paused_command(f'mww {CONTROL} 0')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    capture(args.output)
