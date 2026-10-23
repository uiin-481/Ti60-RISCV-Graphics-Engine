"""Real Sapphire runtime/CPU-vs-hardware integration; physical DDR is not modeled."""
import argparse, hashlib, json, re, shutil, struct, subprocess, sys, time
from pathlib import Path
from build_board_reference import REFERENCE
from build_system import HDMI_SOURCES
from board_clock import core_clock_hz, cpu_clock_hz
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from reference_renderer import Surface, draw, write_ppm

def main():
    p=argparse.ArgumentParser();p.add_argument('--app',choices=['soc_game_live','soc_render_benchmark'],required=True)
    args=p.parse_args();live=args.app=='soc_game_live'
    clock_hz=core_clock_hz()
    out=ROOT/'build'/args.app;out.mkdir(parents=True,exist_ok=True)
    summary={'status':'RUNNING','hardware_tested':False,'app':args.app}
    def save(): (out/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    save(); started=time.monotonic()
    def run(command,name,timeout=300):
        print(name,flush=True)
        with (out/name).open('w',encoding='utf-8') as f:
            r=subprocess.run(list(map(str,command)),cwd=out,stdout=f,stderr=subprocess.STDOUT,timeout=timeout)
        if r.returncode: raise RuntimeError(f'{name}: exit {r.returncode}')
    try:
        fw=ROOT/'build/platform_software'/(args.app+'_sim')
        compiled=json.loads((fw/'summary.json').read_text(encoding='utf-8'))
        assert compiled['core_clock_hz']==clock_hz,'Firmware and hardware clocks differ'
        for name,h in compiled['source_sha256'].items():
            if hashlib.sha256(Path(name).read_bytes()).hexdigest()!=h: raise RuntimeError(f'Rebuild firmware: {name}')
        program=(fw/(args.app+'.bin')).read_bytes()
        assert hashlib.sha256(program).hexdigest()==compiled['binary_sha256'] and len(program)<0xf000
        memory=bytearray(65536);memory[0x1000:0x1000+len(program)]=program
        (out/'memory.hex').write_text('\n'.join(f'{x:02x}' for x in memory)+'\n')
        ram_words=len((ROOT/'EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol0.bin').read_text().splitlines())
        boot=struct.pack('<II',0x000012b7,0x00028067)+struct.pack('<I',0x0000006f)*(ram_words-2)
        for lane in range(4):
            (out/f'EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol{lane}.bin').write_text('\n'.join(f'{x:08b}' for x in boot[lane::4])+'\n')
        sources=[ROOT/'vendor/cpu/EfxSapphireSoc.v',*sorted((ROOT/'vendor/cpu/source_modelsim').glob('*.v')),
            ROOT/'Engine.v',*sorted((ROOT/'rtl/render').glob('*.v')),*sorted((ROOT/'rtl/bus').glob('*.v')),
            *sorted((ROOT/'rtl/display').glob('*.v')),ROOT/'rtl/system/graphics_soc.v',
            ROOT/'rtl/system/platform_apb.v',ROOT/'rtl/system/system_reset.v',*HDMI_SOURCES,
            ROOT/'sim/axi128_memory.sv',ROOT/'sim/tmds_checker.sv',ROOT/'sim/soc_application_tb.sv']
        inputs=sources+list((ROOT/'rtl/include').glob('*.vh'))+[Path(__file__),ROOT/'scripts/board_clock.py',ROOT/'board/ti60f225/board.json']
        hashes={str(x):hashlib.sha256(x.read_bytes()).hexdigest() for x in inputs}
        run(['vmap','-c'],'init.log');run(['vlib','work'],'library.log');run(['vmap','work','work'],'map.log')
        run(['vlog','-sv','+incdir+'+str(ROOT/'rtl/include'),'+incdir+'+str(ROOT/'sim'),*sources],'compile.log')
        wave=f'application_{time.time_ns()}.wlf'
        (out/'run.do').write_text('onerror {quit -code 1 -force}\n'
            f'vsim -voptargs=+acc=rnp+/soc_application_tb -onfinish exit -wlf {wave} work.soc_application_tb -gLIVE={int(live)} -gCORE_CLOCK_HZ={clock_hz} -gCPU_CLOCK_HZ={cpu_clock_hz()}\n'
            'log /soc_application_tb/buttons /soc_application_tb/uart_tx /soc_application_tb/publishes\n'
            'run -all\n')
        run(['vsim','-c','-l','simulation.log','-do','do run.do'],'console.log',7200)
        log=(out/'simulation.log').read_text(encoding='utf-8',errors='replace')
        marker='LIVE_PASS cycles=' if live else 'BENCH_PASS cycles='
        assert marker in log and '** Error:' not in log and '** Fatal:' not in log
        summary.update(result=next(x for x in log.splitlines() if marker in x),source_sha256=hashes,
            firmware_sha256=compiled['elf_sha256'],core_clock_hz=clock_hz,scope=f'320x180 @ 60Hz timing, real Sapphire RTL at {clock_hz} Hz, AXI behavioral memory; not board FPS')
        summary['waveform']=wave
        summary['waveform_sha256']=hashlib.sha256((out/wave).read_bytes()).hexdigest()
        def read_bytes(name): return bytes(int(x,16) for x in (out/name).read_text().split())
        if not live:
            assets=read_bytes('assets.hex');textures=read_bytes('textures.hex');frames={}
            for f in range(1,9):
                actual=read_bytes(f'frame_{f}.hex');expected=bytearray(320*180*2)
                dst=Surface(expected,320,180,640);draw(dst,dict(op='fill',width=320,height=180,color=0x0841))
                for x,y,a,alpha,flags,order,handle in struct.iter_unpack('<hhHBBII',read_bytes(f'instances_{f}.hex')):
                    address,stride,w,h,key,mode,aa,*_=struct.unpack_from('<IIHHHBBIIII',assets,a*32)
                    src=Surface(bytearray(textures),w,h,stride,address-0x800000)
                    draw(dst,dict(op='alpha' if mode&2 else 'key' if mode&1 else 'copy',x=x,y=y,width=w,height=h,
                        key=key,alpha=alpha if flags&1 else aa,use_key=bool(mode&1)),src)
                assert actual==expected,f'pixel mismatch frame {f}'
                (out/f'frame_{f}.bin').write_bytes(actual);frames[str(f)]=hashlib.sha256(actual).hexdigest()
                if f==8: write_ppm(dst,out/'verified_frame.ppm')
            assert all(frames[str(i)]==frames[str(i+4)] for i in range(1,5))
            metrics=[]
            for m in re.finditer(r'BENCH_METRIC ((?:[0-9a-fA-F]+\s+){5}[0-9a-fA-F]+)',log):
                b,f,t,ft,hi,lo=[int(x,16) for x in m[1].split()]
                metrics.append(dict(backend=['cpu','fpga'][b],frame=f,render_cycles=t,render_ms=t*1000/clock_hz,
                    render_fps=clock_hz/t,through_first_pixel_cycles=ft,presented_time=(hi<<32)|lo))
            assert len(metrics)==8
            summary.update(pixel_checks=8*320*180,actual_frame_sha256=frames,metrics=metrics)
            summary['steady_presented_fps']={b:3*74250000/(rr[-1]['presented_time']-rr[0]['presented_time'])
                for b in ['cpu','fpga'] for rr in [[r for r in metrics if r['backend']==b]]}
        else:
            (out/'runtime_trace.bin').write_bytes(read_bytes('runtime_trace.hex'))
            (out/'runtime_inputs.bin').write_bytes(read_bytes('runtime_inputs.hex'))
            game_sources=list((ROOT/'software/game').glob('*.c'))
            run(['gcc','-std=c11','-O2','-Wall','-Wextra','-Werror','-I',ROOT/'software/include',
                *game_sources,ROOT/'tools/verify_runtime_trace.c','-o','verify_trace.exe'],'oracle_build.log')
            # Reproduce the exact firmware settings; the game state hash also
            # includes density/god mode. A default host game is not an oracle
            # for a firmware built with different compile-time settings.
            def firmware_define(name):
                values={arg.split('=',1)[1] for command in compiled['commands'] for arg in command
                        if arg.startswith('-D'+name+'=')}
                assert len(values)==1, f'Missing/inconsistent firmware define: {name}'
                return str(int(values.pop(),0))
            run([out/'verify_trace.exe','runtime_inputs.bin','runtime_trace.bin',
                 firmware_define('GAME_BULLET_DENSITY'),firmware_define('GAME_GOD_MODE')],'oracle.log')
            summary['oracle']=(out/'oracle.log').read_text()
        for name,h in hashes.items():
            assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==h,f'Input changed during simulation: {name}'
        artifacts=[out/'simulation.log',out/wave]
        if live:
            artifacts += [out/n for n in ('runtime_trace.hex','runtime_inputs.hex','runtime_trace.bin','runtime_inputs.bin','oracle.log')]
        else:
            artifacts += [out/f'frame_{f}.bin' for f in range(1,9)]
        summary['output_sha256']={str(x):hashlib.sha256(x.read_bytes()).hexdigest() for x in artifacts}
        summary.update(status='PASS',elapsed_seconds=round(time.monotonic()-started,2))
    except Exception as e:
        summary.update(status='FAILED',error=str(e),elapsed_seconds=round(time.monotonic()-started,2));save();raise
    save();print(summary['result'],flush=True)

if __name__=='__main__':main()
