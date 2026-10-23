"""Exercise the final board's endgame with explicit, temporary test setup.

Only a paused game's timer, invulnerability and boss HP are changed in RAM.
The shipped firmware is untouched. Normal mode switching removes the setup.
"""
import argparse
import json
from pathlib import Path
import re
import subprocess
import time
from probe_starport_board import rpc, send, probe
from capture_starport_board import capture

ROOT=Path(__file__).resolve().parents[1]
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--toolchain',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--capture',action='store_true')
    args=p.parse_args(); out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    elf=ROOT/'build/platform_software/soc_controller/soc_controller.elf'
    names=['remaining_ticks','player_invincible','demo_ghost_mode','demo_active','phase','config.max_enemies','entities']
    expressions=['(unsigned)&((struct sp_game*)0)->'+name for name in names]
    names+=['slot_size','kind','hp','alive','boss_phase']
    expressions+=['sizeof(sp_entity_slot)','(unsigned)&((sp_entity_slot*)0)->view.kind',
        '(unsigned)&((sp_entity_slot*)0)->view.hp','(unsigned)&((sp_entity_slot*)0)->alive',
        '(unsigned)&((sp_entity_slot*)0)->evolution_branch']
    command=[str(args.toolchain/'riscv-wch-elf-gdb.exe'),'-batch','-ex','file '+elf.as_posix()]
    for expr in expressions: command+=['-ex','p/x '+expr]
    result=subprocess.run(command,capture_output=True,text=True,check=True)
    values=re.findall(r'\$\d+ = (0x[0-9a-f]+)',result.stdout)
    assert len(values)==len(names),result.stdout
    layout=dict(zip(names,map(lambda x:int(x,16),values)))
    symbols=subprocess.run([str(args.toolchain/'riscv-wch-elf-nm.exe'),'-S',str(elf)],capture_output=True,text=True,check=True).stdout
    match=re.search(r'^([0-9a-f]+)\s+[0-9a-f]+\s+b\s+game_storage$',symbols,re.M);assert match
    base=int(match[1],16);layout['base']=base
    (out/'layout.json').write_text(json.dumps(layout,indent=2)+'\n')
    raw=(ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl').as_posix()
    rpc('source {'+raw+'}; '+r'''
        proc sf_get {address bits} {
            set word [lindex [read_memory [expr {$address & ~3}] 32 1] 0]
            return [expr {($word >> (($address & 3)*8)) & ((1<<$bits)-1)}]
        }
        proc sf_set {address bits value} {
            set aligned [expr {$address & ~3}]
            set shift [expr {($address & 3)*8}]
            set mask [expr {((1<<$bits)-1)<<$shift}]
            set old [lindex [read_memory $aligned 32 1] 0]
            write_memory $aligned 32 [list [expr {($old & ~$mask) | ($value<<$shift)}]]
            if {[sf_get $address $bits]!=$value} {error "Field readback differs"}
        }
    ''')
    def change(name,body):
        script='poll off; set saved {}; set halted 0; set rc [catch { '+r'''
            engine_raw_debug_write 0x10b80000 0x00020000
            engine_raw_wait_halted;set halted 1; halt;wait_halt 2000
            for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        '''+f'''
            if {{[sf_get {base+layout['phase']} 32]!=3}} {{error "Game must be paused"}}
            if {{[sf_get {base+layout['config.max_enemies']} 16]!=96}} {{error "Wrong production profile"}}
        '''+body+r'''
        } detail]
        set clean [catch {
            foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
            if {$halted} {engine_raw_debug_write 0x10b80000 0x02000000}
        } cleanup]
        if {$clean} {error $cleanup}
        if {$rc} {error $detail}
        '''
        text=rpc(script); (out/(name+'.log')).write_text(text);return text
    send(0,0x57);time.sleep(.6);send(1,0x57);time.sleep(.6)
    send(16);time.sleep(.2);send(32);time.sleep(.3)
    change('timer_setup','\n'.join(f'sf_set {base+layout[key]} {bits} {value}' for key,bits,value in [
        ('demo_active',8,0),('demo_ghost_mode',8,0),('player_invincible',16,60000),('remaining_ticks',32,1)]))
    send(32);time.sleep(3);send(32);time.sleep(.3)
    entry=probe(out/'boss_phase1'); assert entry['status'][20]>1120 and entry['status'][5]==0
    find=f'''
        set boss 0
        set limit [sf_get {base} 32]
        if {{$limit<1 || $limit>2048}} {{error "Invalid pool span"}}
        for {{set i 1}} {{$i<$limit}} {{incr i}} {{
            set slot [expr {{{base+layout['entities']}+$i*{layout['slot_size']}}}]
            if {{[sf_get [expr {{$slot+{layout['alive']}}}] 8] && [sf_get [expr {{$slot+{layout['kind']}}}] 32]==13}} {{set boss $slot;break}}
        }}
        if {{!$boss}} {{error "Boss not found"}}
        echo "BOSS $boss HP [sf_get [expr {{$boss+{layout['hp']}}}] 16] PHASE [sf_get [expr {{$boss+{layout['boss_phase']}}}] 8]"
    '''
    checks=[entry]
    for phase,hp in [(2,1000),(3,460)]:
        change(f'phase{phase}_setup',find+f'\nsf_set [expr {{$boss+{layout["hp"]}}}] 16 {hp}')
        send(32);time.sleep(3);send(32);time.sleep(.3)
        item=probe(out/f'boss_phase{phase}');assert item['status'][20]>0
        detail=change(f'phase{phase}_readback',find)
        assert f'PHASE {phase}' in detail,detail
        checks.append(item)
    if args.capture: capture(out/'boss_pixels')
    change('victory_setup',find+f'\nsf_set [expr {{$boss+{layout["hp"]}}}] 16 1')
    send(32);time.sleep(4)
    victory=probe(out/'victory');assert victory['status'][4]==4 and victory['status'][20]==0
    send(128);time.sleep(.5)
    title=probe(out/'restart');assert title['status'][4]==0 and title['status'][3]==0
    (out/'summary.json').write_text(json.dumps(dict(status='PASS',temporary_test_setup=True,
        setup='Shortened remaining timer, temporary invulnerability, boss HP set to phase thresholds in paused RAM',
        phases=[1,2,3],victory=True,restart=True,no_firmware_modification=True,checks=checks),indent=2)+'\n')
    print('STARPORT_BOARD_BOSS_PHASES_PASS (temporary RAM test setup)',flush=True)

if __name__=='__main__':main()
