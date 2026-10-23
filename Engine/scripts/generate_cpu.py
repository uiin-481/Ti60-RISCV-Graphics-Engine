"""Regenerate the board's Sapphire CPU from the vendor's original arguments."""
import argparse
import hashlib
import json
import shlex
import shutil
import re
import subprocess
from pathlib import Path
from build_board_reference import REFERENCE
from board_clock import core_clock_hz, cpu_clock_hz
from cpu_control import optimize_control
from cpu_timing import optimize_timing

ROOT=Path(__file__).resolve().parents[1]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--efinity',type=Path,required=True)
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    profile=json.loads((ROOT/'board/ti60f225/board.json').read_text(encoding='utf-8'))
    caches={
        '--iCacheSize':profile['cpu_instruction_cache_bytes'],
        '--iCacheWays':profile['cpu_instruction_cache_ways'],
        '--dCacheSize':profile['cpu_data_cache_bytes'],
        '--dCacheWays':profile['cpu_data_cache_ways'],
    }
    for kind in ('i','d'):
        size,ways=caches[f'--{kind}CacheSize'],caches[f'--{kind}CacheWays']
        if size<64 or size&(size-1) or ways<1 or ways&(ways-1) or not 64<=size//ways<=4096:
            raise RuntimeError('Cache size and ways must be powers of two; each way needs 64..4096 bytes')
    workspace=json.loads((ROOT/'spec/platform.json').read_text(encoding='utf-8'))['layout']['SCRATCH_BYTES']
    ram_bytes=0x1000+workspace
    if ram_bytes%0x1000: raise RuntimeError('Local RAM must contain whole 4 KiB pages')
    ram_words=ram_bytes//4
    generator=args.efinity/'ipm/ip/efx_soc/efx_soc/generator'
    original=REFERENCE/'par/ddr_demo_ti60/ip/soc/source/soc_config'
    output=ROOT/'build/soc_generator'
    output.mkdir(parents=True,exist_ok=True)
    options=[]
    for line in original.read_text(encoding='utf-8').splitlines():
        tokens=shlex.split(line)
        if not tokens: continue
        key=tokens[0]
        if key=='--ddrMaster': continue
        replacements={'--ramHex':str(ROOT/'board/ti60f225/flash_boot.hex'),
                      '--axiAEnable':'false','--onChipRamSize':hex(ram_bytes),
                      '--systemFrequency':str(cpu_clock_hz()),'--PeripheralClock':'true',
                      '--bsp':str(output/'bsp'),**{k:str(v) for k,v in caches.items()}}
        options+=([key,replacements[key]] if key in replacements else tokens)
    options+=['--bsp',str(output/'bsp'),'--peripheralFrequency',str(core_clock_hz())]
    jar=generator/'EfxSapphireSoc.jar'
    command=['java','-cp',str(jar),'saxon.board.efinix.EfxSapphireSoc',*options]
    with (output/'generation.log').open('w',encoding='utf-8') as log:
        subprocess.run(command,cwd=output,stdout=log,stderr=subprocess.STDOUT,check=True)
    netlist=output/'hardware/netlist/EfxSapphireSoc.v'
    if not netlist.is_file(): raise RuntimeError('Generator did not produce the CPU')
    if args.install:
        target=ROOT/'vendor/cpu'; target.mkdir(exist_ok=True)
        text=netlist.read_text(encoding='utf-8')
        text,n=re.subn(rf'(reg \[7:0\] ram_symbol[0-3] \[0:{ram_words-1}\];)',
                       r'(* syn_ramdecomp = "area" *) \1',text)
        if n!=4: raise RuntimeError('Local RAM declaration changed')
        # Preserve the existing project's end-of-line cache-error recovery fix.
        # The final response's error belongs to the completed tag; it must not
        # remain in the accumulator for the following cache line.
        pattern=r'^module InstructionCache\s*\(.*?^endmodule'
        cache=re.search(pattern,text,re.S|re.M)
        if cache is None: raise RuntimeError('InstructionCache module changed')
        body=cache[0]
        early="      if(lineLoader_fire) begin\n        lineLoader_hadError <= 1'b0;\n      end\n"
        if body.count(early)!=1: raise RuntimeError('Cache error accumulator changed')
        body=body.replace(early,'')
        old="        if(io_mem_rsp_payload_error) begin\n          lineLoader_hadError <= 1'b1;\n        end"
        fixed="        // The tag already includes this beat's error. End-of-line clearing\n        // must win over a final-beat error so it cannot poison the next line.\n        if(lineLoader_fire) begin\n          lineLoader_hadError <= 1'b0;\n        end else if(io_mem_rsp_payload_error) begin\n          lineLoader_hadError <= 1'b1;\n        end"
        if body.count(old)!=1: raise RuntimeError('Cache response error handling changed')
        body=body.replace(old,fixed)
        # Each way must retain final-beat errors in its own completed tag.
        # Whole-module equality with the old 4 KiB direct-mapped cache would
        # reject legitimate capacity/associativity changes from the generator.
        tags=re.findall(r'assign lineLoader_write_tag_\d+_payload_data_error = '
                        r'\(lineLoader_hadError \|\| io_mem_rsp_payload_error\);',body)
        if len(tags)!=caches['--iCacheWays'] or body.count(fixed)!=1:
            raise RuntimeError('Instruction cache lost per-way error reporting or end-of-line recovery')
        text=text[:cache.start()]+body+text[cache.end():]
        text,control_proof=optimize_control(text)
        (output/'control_equivalence.json').write_text(json.dumps(control_proof,indent=2)+'\n',encoding='utf-8')
        text,timing_proof=optimize_timing(text)
        (output/'timing_equivalence.json').write_text(json.dumps(timing_proof,indent=2)+'\n',encoding='utf-8')
        (target/netlist.name).write_text(text,encoding='utf-8')
        for p in netlist.parent.glob('*.bin'):
            shutil.copy2(p,ROOT/p.name)
        shutil.copy2(output/'bsp/include/soc.h',target/'soc.h')
        shutil.copy2(output/'cpu0.yaml',target/'cpu0.yaml')
        for kind in ('source_efinity','source_modelsim'):
            dst=target/kind; dst.mkdir(exist_ok=True)
            for name in ('EfxCPUSp1.v','EfxCPUSp2.v'):
                shutil.copy2(generator.parent/kind/name,dst/name)
    (output/'generation.json').write_text(json.dumps(dict(command=command,
        generator_sha256=hashlib.sha256(jar.read_bytes()).hexdigest(),
        boot_sha256=hashlib.sha256((ROOT/'board/ti60f225/flash_boot.hex').read_bytes()).hexdigest(),
        original_sha256=hashlib.sha256(original.read_bytes()).hexdigest(),
        cache_configuration=caches,
        control_optimization='Equivalent local stall look-ahead; no additional pipeline cycles' if args.install else None,
        timing_optimization='Equivalent per-destination decoder, parallel-prefix multiply/ALU sums, and fetch increment next state' if args.install else None),indent=2),encoding='utf-8')
    print(f'Generated CPU with {ram_bytes//1024} KiB local RAM, '
          f"{caches['--iCacheSize']//1024} KiB I/{caches['--dCacheSize']//1024} KiB D cache, "
          'preserved cache error recovery, and no unused AXI ports')

if __name__=='__main__': main()
