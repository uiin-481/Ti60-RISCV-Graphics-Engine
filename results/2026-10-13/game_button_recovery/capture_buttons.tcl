# Snapshot the live game's state and recent physical input events; preserve GPRs.
proc capture_game_buttons {label {from_record -1} {dump_path {}}} {
    poll off
    set saved {}
    set halted 0
    set was_halted 0
    set stage status
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        set was_halted [expr {([expr "0x$flags"] & 2) != 0}]
        echo "$label FLAGS_BEFORE = 0x$flags"
        set stage halt
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set halted 1
        set stage save_registers
        for {set n 1} {$n < 32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        set stage memory
        echo "$label HUD = [read_memory 0x6d70 32 12]"
        echo "$label GAME_STATE = [read_memory 0x19f80 32 17]"
        echo "$label DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        echo "$label INPUT_SNAPSHOT = [read_memory 0xf8102010 32 3]"
        set header [read_memory 0xc00000 32 6]
        echo "$label INPUT_HEADER = $header"
        set count [lindex $header 3]
        if {$from_record >= 0 && $count >= $from_record && $count <= 65536 && $dump_path ne {}} {
            if {$count > $from_record} {
                dump_image $dump_path [expr {0xc00040+$from_record*16}] [expr {($count-$from_record)*16}]
            }
            echo "$label INPUT_DUMP_RANGE = $from_record $count"
        }
        if {$count > 0 && $count <= 65536} {
            set first [expr {$count > 64 ? $count - 64 : 0}]
            echo "$label INPUT_TAIL = [read_memory [expr {0xc00000 + 64 + $first*16}] 32 [expr {($count-$first)*4}]]"
        }
        echo "$label ACTUAL_PC = 0x[engine_raw_inject 0x17]"
    } detail]
    set cleanup_rc [catch {
        foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
        if {$halted && !$was_halted} {engine_raw_debug_write 0x10b80000 0x02000000}
    } cleanup_detail]
    poll on
    if {$rc} {echo "$label CAPTURE_FAILED stage=$stage detail=$detail"}
    if {$cleanup_rc} {error "$label RESTORE_FAILED: $cleanup_detail"}
    if {$rc} {error "$label snapshot failed; no data accepted"}
    echo "$label CAPTURE_PASS original_halt=$was_halted"
}
