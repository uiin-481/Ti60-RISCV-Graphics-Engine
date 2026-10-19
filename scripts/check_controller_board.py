"""Bounded real UART mode transitions plus state-preserving display readback."""
import argparse,json,re,shutil,socket,subprocess,time
from pathlib import Path
import serial
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--port',default='COM14');p.add_argument('--output',type=Path,required=True)
p.add_argument('--demo-count',type=int,default=1024);p.add_argument('--demo-flags',type=lambda value:int(value,0),default=19)
args=p.parse_args()
args.output.mkdir(parents=True,exist_ok=False)
modules={n:(ROOT/f'web/controller/protocols/{n}.mjs').as_uri() for n in ('mode','demo','game')}
demo_config=dict(count=args.demo_count,mode=args.demo_flags&1,size=(args.demo_flags>>1)&3,
    concentrated=(args.demo_flags>>3)&1,speed=(args.demo_flags>>4)&3,paused=(args.demo_flags>>6)&1)
js='\n'.join([f'import {{encodeMode}} from {json.dumps(modules["mode"])};',
    f'import {{encode,defaults}} from {json.dumps(modules["demo"])};',
    f'import {{encodePopulation}} from {json.dumps(modules["game"])};',
    f'const config={json.dumps(demo_config)};',
    '''const packets=[new Uint8Array([...encodeMode('demo'),...encode(config)]),
 new Uint8Array([...encodeMode('game'),...encodePopulation(64)]),new Uint8Array([...encodeMode('demo'),...encode(config)])];
console.log(JSON.stringify(packets.map(x=>Array.from(x))));'''])
packets=json.loads(subprocess.run([shutil.which('node'),'--input-type=module','-e',js],check=True,capture_output=True,text=True).stdout)
def rpc(command):
    with socket.create_connection(('127.0.0.1',16666),timeout=5) as s:
        s.settimeout(40);s.sendall(('capture {'+command+'}\x1a').encode());data=bytearray()
        while b'\x1a' not in data:
            chunk=s.recv(65536)
            if not chunk:raise RuntimeError('Debug server disconnected')
            data.extend(chunk)
    result=data.split(b'\x1a',1)[0].decode(errors='replace')
    if 'SNAPSHOT_ERROR' in result:raise RuntimeError(result)
    return result
raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
setup='source {'+raw+'};'+r'''
proc controller_snapshot {} {
    poll off
    set saved {}
    set halted 0
    set flags [engine_raw_debug_transfer 0x100000000042e0000000]
    if {([expr "0x$flags"] & 2) != 0} {error "SNAPSHOT_ERROR CPU already halted"}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set halted 1
        halt
        wait_halt 2000
        for {set n 1} {$n < 32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        echo "MODE_STATUS = [read_memory 0xa00000 32 32]"
        echo "HEIGHT = [read_memory 0xf8101010 32 1]"
        echo "FRONT_HEIGHT = [read_memory 0xf8101084 32 1]"
        echo "FRONT_ID = [read_memory 0xf810103c 32 1]"
        echo "VIDEO_MODE = [read_memory 0xf8101104 32 4]"
        echo "DISPLAY_ERRORS = [read_memory 0xf810105c 32 2]"
    } detail]
    set cleanup [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        if {$halted} {engine_raw_debug_write 0x10b80000 0x02000000}
    } cleanup_detail]
    poll off
    if {$cleanup} {error "SNAPSHOT_ERROR $cleanup_detail"}
    if {$rc} {error "SNAPSHOT_ERROR $detail"}
    echo CONTROLLER_SNAPSHOT_PASS
}
'''
rpc(setup);records=[]
with serial.Serial(args.port,115200,timeout=.1,write_timeout=2) as uart:
    for index,(label,mode,flags) in enumerate((('demo',0,args.demo_flags),('game',1,None),('demo_return',0,args.demo_flags))):
        uart.reset_input_buffer();start=time.monotonic();uart.write(bytes(packets[index]));uart.flush()
        lines=[];ack=False;config_ok=False;deadline=start+15
        while time.monotonic()<deadline:
            line=uart.readline().decode(errors='replace').strip()
            if not line:continue
            lines.append(line)
            if '_ERROR' in line:raise AssertionError(line)
            if line==f'APP {mode}':ack=True
            words=line.split()
            if len(words)==11 and words[0]=='BLT' and mode==0:
                values=list(map(int,words[1:]));config_ok=values[:2]==[args.demo_count,flags]
                assert values[8]==0,values
            if ack and (mode==1 or config_ok):break
        else:raise AssertionError(f'{label}: no matching mode/config reply: {lines}')
        elapsed=time.monotonic()-start
        text=rpc('controller_snapshot');(args.output/f'{label}.log').write_text(text,encoding='utf-8')
        def words(name):return [int(x,0) for x in re.search(r'^'+name+r' = ([^\r\n]+)',text,re.M)[1].split()]
        status=words('MODE_STATUS');height=words('HEIGHT')[0];front_height=words('FRONT_HEIGHT')[0]
        front_id=words('FRONT_ID')[0];link=words('VIDEO_MODE');errors=words('DISPLAY_ERRORS')
        assert status[0]==(0x424c5431 if mode==0 else 0x53565231) and status[2]>0 and status[15]==0,status
        assert height==(1080 if mode==0 else 540) and link[0]==mode and errors==[0,0],(height,link,errors)
        assert front_height==height and front_id>>31==mode,(height,front_height,front_id)
        if mode==0:assert status[3:5]==[args.demo_count,flags],status
        records.append(dict(label=label,mode=mode,response_seconds=round(elapsed,3),lines=lines,height=height,
                            front_height=front_height,front_id=front_id,video_link=link,display_errors=errors,status=status))
        print(label,'PASS',round(elapsed,3),'s',flush=True)
(args.output/'summary.json').write_text(json.dumps(dict(status='PASS',hardware_tested=True,
    physical_two_board_hdmi_tested=False,physical_gamepad_tested=False,records=records,
    demo_config=demo_config,demo_flags=args.demo_flags,
    final_state=f'{args.demo_count}-particle Demo, {8<<demo_config["size"]}x{8<<demo_config["size"]}, flags={args.demo_flags}, 960x1080 per side; no game inputs held'),indent=2)+'\n',encoding='utf-8')
