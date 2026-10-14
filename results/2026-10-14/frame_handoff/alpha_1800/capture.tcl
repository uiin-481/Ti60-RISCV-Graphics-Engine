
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
        set config [lindex [read_memory 0x17688 32 1] 0]
        if {(($config >> 16) & 255) != 1} {error "God mode is not enabled"}
        if {$density > 0} {
            write_memory 0x17688 32 [list [expr {($config & 0xffff0000) | $density}]]
            set actual [lindex [read_memory 0x17688 32 1] 0]
            if {($actual & 65535) != $density} {error "Density readback differs"}
        }
        echo "GAME_STATE = [read_memory 0x17644 32 18]"
        echo "HUD = [read_memory 0x55a8 32 12]"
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
            dump_image {C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-14/frame_handoff/alpha_1800/part0.bin} [expr {0xa00040+$slot*256}] [expr {$chunk*256}]
            if {$count > $chunk} {dump_image {C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-14/frame_handoff/alpha_1800/part1.bin} 0xa00040 [expr {($count-$chunk)*256}]}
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
