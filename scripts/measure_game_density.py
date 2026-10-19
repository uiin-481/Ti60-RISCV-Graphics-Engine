"""Measure native live-game presentation on the connected board, preserving CPU state.

The game must already be loaded with god mode enabled. This changes its
emission-density field and, when explicitly requested, the existing DDR
scheduler registers. It waits for old bullets to retire and captures completed
frame records. It never configures the FPGA or writes Flash.
"""
import argparse
import csv
import hashlib
import json
import math
from pathlib import Path
import re
import socket
import struct
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from decode_frame_log import RECORD, NAMES


def symbols(elf):
    data = elf.read_bytes()
    header = struct.unpack_from('<16sHHIIIIIHHHHHH', data)
    sections = [struct.unpack_from('<10I', data, header[6]+i*header[11]) for i in range(header[12])]
    result = {}
    for section in sections:
        if section[1] != 2:
            continue
        strings = sections[section[6]]
        names = data[strings[4]:strings[4]+strings[5]]
        for offset in range(section[4], section[4]+section[5], section[9]):
            name, value, size, _, _, _ = struct.unpack_from('<IIIBBH', data, offset)
            result[names[name:].split(b'\0', 1)[0].decode()] = (value, size)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--density', type=int, required=True)
    parser.add_argument('--seconds', type=int, default=30)
    parser.add_argument('--samples', type=int, default=600)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--tcl-port', type=int, default=6666)
    parser.add_argument('--schedule', type=int, nargs=4, metavar=('CONTROL','BATCH','DISPLAY','WAIT'),
                        help='Apply and record an existing DDR scheduler configuration before warm-up')
    parser.add_argument('--readback', type=Path, default=ROOT/'results/2026-10-13/game_density_limit/readback.json',
                        help='Readback evidence for the ELF currently loaded on this board')
    args = parser.parse_args()
    if not 100 <= args.density <= 6400 or args.seconds < 20 or not 120 <= args.samples <= 2048:
        parser.error('density 100..6400, seconds >=20, samples 120..2048 required')
    if not 1 <= args.tcl_port <= 65535:
        parser.error('tcl port must be 1..65535')
    if args.schedule and not (0 <= args.schedule[0] <= 3 and
        1 <= args.schedule[1] <= 255 and 1 <= args.schedule[2] <= 255 and 1 <= args.schedule[3] <= 65535):
        parser.error('schedule requires CONTROL 0..3, BATCH/DISPLAY 1..255, WAIT 1..65535')
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=False)
    measurement_source=Path(__file__).read_bytes()
    (out/'measurement_source.py').write_bytes(measurement_source)
    elf = ROOT / 'build/download/soc_game_live/soc_game_live.elf'
    table = symbols(elf)
    game, size = table['game']
    assert size>72 and (size-72)%36==0, 'Game state layout changed; update measurement layout'
    capacity=(size-72)//36
    assert capacity>=2048 and capacity&(capacity-1)==0, 'Unexpected object-pool layout'
    game_header, settings = game + size - 72, game + size - 4
    hud, hud_size = table['hud']
    assert hud_size == 48
    loaded = json.loads(args.readback.read_text())
    assert loaded['status'] == 'PASS', 'Loaded image has not passed readback'
    assert hashlib.sha256(elf.read_bytes()).hexdigest() == loaded['elf_sha256'], 'ELF differs from loaded image'
    script = r'''
proc density_snapshot {density samples {schedule {}}} {
    poll off
    set saved {}
    set halted 0
    set was_halted 0
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        set was_halted [expr {([expr "0x$flags"] & 2) != 0}]
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set halted 1
        # A fresh OpenOCD connection has its own target-state cache. Synchronize
        # it with the verified hardware halt before using memory commands.
        halt
        wait_halt 2000
        for {set n 1} {$n < 32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        if {[llength $schedule] == 4} {
            write_memory 0xf8102024 32 [lrange $schedule 1 3]
            write_memory 0xf8102020 32 [list [lindex $schedule 0]]
        }
        echo "SCHEDULE = [read_memory 0xf8102020 32 4]"
        set config [lindex [read_memory @SETTINGS@ 32 1] 0]
        if {(($config >> 16) & 255) != 1} {error "God mode is not enabled"}
        if {$density > 0} {
            write_memory @SETTINGS@ 32 [list [expr {($config & 0xffff0000) | $density}]]
            set actual [lindex [read_memory @SETTINGS@ 32 1] 0]
            if {($actual & 65535) != $density} {error "Density readback differs"}
        }
        echo "GAME_STATE = [read_memory @GAME@ 32 18]"
        echo "HUD = [read_memory @HUD@ 32 12]"
        echo "DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        # Read the application's latest latched error counters. Do not trigger
        # a snapshot: the CPU may be paused halfway through reading its own.
        echo "ENGINE_ERRORS = [read_memory 0xf8102168 32 2]"
        set frame_control [read_memory 0xf8103000 32 3]
        echo "FRAME_CONTROL = $frame_control"
        if {[lindex $frame_control 0] != 0x4652414d || [lindex $frame_control 1] != 1} {
            error "Expected hardware frame dispatcher version 1"
        }
        if {[lindex $frame_control 2] & 4} {error "Frame dispatcher stopped on an error"}
        echo "INPUT_STATE = [read_memory 0xf8102010 32 3]"
        echo "INPUT_HEADER = [read_memory 0xc00000 32 6]"
        set header [read_memory 0xa00000 32 8]
        echo "FRAME_HEADER = $header"
        if {$samples > 0} {
            if {[lindex $header 0] != 0x46524d37 || [lindex $header 1] != 256 || [lindex $header 2] != 2048} {
                error "Unexpected frame log format"
            }
            set total [lindex $header 3]
            set count [expr {$total < $samples ? $total : $samples}]
            if {$count == 0} {error "No frames completed"}
            set first [expr {$total-$count+1}]
            set slot [expr {($first-1)%2048}]
            set chunk [expr {$count < 2048-$slot ? $count : 2048-$slot}]
            dump_image {@PART0@} [expr {0xa00040+$slot*256}] [expr {$chunk*256}]
            if {$count > $chunk} {dump_image {@PART1@} 0xa00040 [expr {($count-$chunk)*256}]}
            echo "CAPTURE_RANGE = $first $total"
        }
    } detail]
    set restore_rc [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        if {$halted && !$was_halted} {engine_raw_debug_write 0x10b80000 0x02000000}
    } restore_detail]
    # This session uses raw VexRiscv control. Keep the generic target polling
    # disabled so it cannot issue another transaction between our snapshots.
    poll off
    if {$restore_rc} {error "REGISTER_RESTORE_FAILED: $restore_detail"}
    if {$rc} {error "DENSITY_CAPTURE_FAILED: $detail"}
    if {$was_halted} {error "CPU was already halted before measurement"}
    echo DENSITY_CAPTURE_PASS
}
'''
    for name, value in {'SETTINGS':hex(settings), 'GAME':hex(game_header), 'HUD':hex(hud),
                        'PART0':(out/'part0.bin').as_posix(), 'PART1':(out/'part1.bin').as_posix()}.items():
        script = script.replace('@'+name+'@', value)
    tcl = out / 'capture.tcl'
    tcl.write_text(script)
    def rpc(command, name):
        with socket.create_connection(('127.0.0.1', args.tcl_port), timeout=10) as connection:
            connection.settimeout(240)
            connection.sendall(('capture {'+command+'}\x1a').encode())
            response=bytearray()
            while b'\x1a' not in response:
                chunk=connection.recv(65536)
                if not chunk:
                    raise RuntimeError('OpenOCD closed the connection before returning a result')
                response.extend(chunk)
        text=response.split(b'\x1a',1)[0].decode(errors='replace')
        (out/name).write_text(text, encoding='utf-8')
        if 'DENSITY_CAPTURE_PASS' not in text:
            raise RuntimeError(text)
        return text
    def words(text, label):
        return [int(word, 0) for word in re.search(label+r' = ([^\r\n]+)', text).group(1).split()]
    raw_debug=ROOT/'results/2026-10-12/board_bringup/raw_debug_probe.tcl'
    schedule_arg=' {'+' '.join(map(str,args.schedule))+'}' if args.schedule else ''
    begin = rpc(f'source {{{raw_debug.as_posix()}}}; source {{{tcl.as_posix()}}}; density_snapshot {args.density} 0{schedule_arg}', 'begin.log')
    schedule=words(begin,'SCHEDULE')
    if args.schedule:
        assert schedule==args.schedule, 'Scheduler readback differs'
    start_state = words(begin, 'GAME_STATE')
    start_input = words(begin, 'INPUT_HEADER')
    assert start_input[0] == 0x494e5035, 'Unexpected input log format'
    assert start_state[16] == 0x00000303 and start_state[17] == (65536 | args.density), 'Player must be active, unpaused, with three lives/skills'
    print(f'Running density {args.density}% for {args.seconds}s; starting logic tick {start_state[3]}', flush=True)
    run_started=time.monotonic()
    for elapsed in range(args.seconds):
        time.sleep(1)
        if (elapsed+1) % 10 == 0:
            print(f'Density {args.density}%: {elapsed+1}s', flush=True)
    uninterrupted_host_seconds=time.monotonic()-run_started
    end = rpc(f'density_snapshot 0 {args.samples}', 'capture.log')
    assert words(end,'SCHEDULE')==schedule, 'Scheduler changed during measurement'
    raw = (out/'part0.bin').read_bytes()
    if (out/'part1.bin').exists():
        raw += (out/'part1.bin').read_bytes()
    (out/'frame_records.bin').write_bytes(raw)
    rows = [dict(zip(NAMES, RECORD.unpack_from(raw, offset))) for offset in range(0,len(raw),RECORD.size)]
    first,last = words(end, 'CAPTURE_RANGE')
    assert [row['serial'] for row in rows] == list(range(first,last+1)), 'Frame log sequence is incomplete'
    # The hardware timer continues while JTAG halts the CPU. After resuming,
    # overdue logic steps can advance 600 game ticks within a few wall seconds.
    # Use a new frame's hardware presentation time to exclude that catch-up,
    # as well as 600 game ticks to retire bullets from the previous density.
    start_serial=words(begin,'FRAME_HEADER')[3]
    fresh=[row for row in rows if row['serial']>start_serial and row['bullet_density']==args.density]
    assert fresh, 'No new frames at the requested density'
    header = words(end, 'FRAME_HEADER')
    core_hz,pixel_hz = header[4],header[7]
    warmup_end=fresh[0]['presented_time']+10*pixel_hz
    rows=[row for row in fresh if row['presented_time']>=warmup_end and row['logical_frame']>=start_state[3]+600]
    assert len(rows) >= 120, 'Insufficient completed frames after warm-up'
    tick_gaps = [b['presented_time']-a['presented_time'] for a,b in zip(rows,rows[1:])]
    logic_gaps = [b['logical_frame']-a['logical_frame'] for a,b in zip(rows,rows[1:])]
    gaps = [gap/pixel_hz for gap in tick_gaps]
    assert min(gaps) > 0 and all(row['kind'] == 0 for row in rows)
    # 720p60 timing gives one vblank every 1,237,500 pixel clocks.
    refresh_ticks = pixel_hz//60
    assert all(gap % refresh_ticks == 0 for gap in tick_gaps), 'Presentation timestamps do not match the configured refresh period'
    missed = sum(gap//refresh_ticks-1 for gap in tick_gaps)
    state = words(end, 'GAME_STATE')
    display = words(end, 'DISPLAY_COUNTS')
    final_input = words(end, 'INPUT_HEADER')
    assert final_input[0] == start_input[0] and final_input[2] == start_input[2]
    result = dict(density_percent=args.density, schedule=schedule, tcl_port=args.tcl_port, resolution=header[5:7], core_hz=core_hz, pixel_hz=pixel_hz,
        measurement_source_sha256=hashlib.sha256(measurement_source).hexdigest(),
        requested_run_seconds=args.seconds, uninterrupted_host_seconds=uninterrupted_host_seconds,
        completed_frames_delta=(header[3]-start_serial)&0xffffffff,
        display_counts_begin=words(begin,'DISPLAY_COUNTS'),display_counts_end=display,
        display_underflows_delta=(display[1]-words(begin,'DISPLAY_COUNTS')[1])&0xffffffff,
        display_read_errors_delta=(display[2]-words(begin,'DISPLAY_COUNTS')[2])&0xffffffff,
        engine_error_snapshot_begin=words(begin,'ENGINE_ERRORS'),
        engine_error_snapshot_end=words(end,'ENGINE_ERRORS'),
        frame_control_begin=words(begin,'FRAME_CONTROL'),frame_control_end=words(end,'FRAME_CONTROL'),
        elf_sha256=loaded['elf_sha256'], measured_frames=len(rows), first_serial=rows[0]['serial'], last_serial=rows[-1]['serial'],
        duration_seconds=sum(gaps), present_fps=len(gaps)/sum(gaps), render_fps=len(rows)*core_hz/sum(r['render_ticks'] for r in rows),
        objects_min=min(r['objects'] for r in rows), objects_max=max(r['objects'] for r in rows),
        objects_mean=sum(r['objects'] for r in rows)/len(rows), instances_min=min(r['instances'] for r in rows), instances_max=max(r['instances'] for r in rows),
        missed_refreshes=missed, worst_present_ms=max(gaps)*1000,
        p99_present_ms=sorted(gaps)[math.ceil(len(gaps)*.99)-1]*1000,
        render_ms_mean=sum(r['render_ticks'] for r in rows)/len(rows)/core_hz*1000,
        render_ms_max=max(r['render_ticks'] for r in rows)/core_hz*1000,
        engine_busy_ms_mean=sum(r['perf_render_busy'] for r in rows)/len(rows)/core_hz*1000,
        engine_busy_ms_max=max(r['perf_render_busy'] for r in rows)/core_hz*1000,
        engine_busy_ms_p99=sorted(r['perf_render_busy'] for r in rows)[math.ceil(len(rows)*.99)-1]/core_hz*1000,
        engine_render_fps=len(rows)*core_hz/sum(r['perf_render_busy'] for r in rows),
        cpu_ms_mean=sum(r['logic_ticks']+r['build_ticks']+r['submit_ticks']+r['flush_ticks'] for r in rows)/len(rows)/core_hz*1000,
        cpu_logic_ms_mean=sum(r['logic_ticks'] for r in rows)/len(rows)/core_hz*1000,
        cpu_build_ms_mean=sum(r['build_ticks'] for r in rows)/len(rows)/core_hz*1000,
        cpu_export_ms_mean=sum(r['export_ticks'] for r in rows)/len(rows)/core_hz*1000,
        cpu_visual_work_ms_mean=sum(r['visual_work_ticks'] for r in rows)/len(rows)/core_hz*1000,
        cpu_binning_ms_mean=sum(r['binning_ticks'] for r in rows)/len(rows)/core_hz*1000,
        cpu_flush_ms_mean=sum(r['flush_ticks'] for r in rows)/len(rows)/core_hz*1000,
        repeat_frames_delta=(rows[-1]['repeat_frames']-rows[0]['repeat_frames'])&0xffffffff,
        display_underflows=display[1], display_read_errors=display[2],
        lives=state[16]&255, paused=(state[16]>>16)&255, game_status=state[16]>>24,
        god_mode=(state[17]>>16)&255, dropped=state[8], hits=state[9],
        pool_capacity=capacity, pool_drops_delta=(state[8]-start_state[8])&0xffffffff,
        initial_logic_tick=start_state[3], final_logic_tick=state[3],
        input_log_capacity=final_input[2], input_log_count_begin=start_input[3],
        input_log_count_end=final_input[3], input_log_full_begin=bool(start_input[4]),
        input_log_full_end=bool(final_input[4]),
        logic_step_gap_min=min(logic_gaps), logic_step_gap_max=max(logic_gaps),
        stable_60=not missed and all(gap==1 for gap in logic_gaps) and display[1:]==[0,0] and words(end,'ENGINE_ERRORS')==[0,0] and state[16]==0x303 and state[8]==start_state[8],
        refresh_ticks=refresh_ticks, warmup_first_serial=fresh[0]['serial'], warmup_end_pixel_ticks=warmup_end,
        scope='Native game, no physical input; no JTAG polling during uninterrupted_host_seconds. Error/counter deltas cover the interval; FPS and latency cover only retained tail frame records after >=10 hardware-timed seconds and >=600 logic ticks of warm-up, not the full run')
    assert result['god_mode']==1 and result['lives']==3 and not result['hits'] and not result['game_status'], 'Invulnerability failed'
    assert state[16]==0x303, 'Input changed the pause or skill state during measurement'
    with (out/'frames.csv').open('w', newline='') as file:
        writer=csv.DictWriter(file,fieldnames=NAMES); writer.writeheader(); writer.writerows(rows)
    (out/'result.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2),flush=True)


if __name__ == '__main__':
    main()
