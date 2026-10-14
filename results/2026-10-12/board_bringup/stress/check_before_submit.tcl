proc engine_check_before_submit {} {
    poll off
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        echo "PRE_SUBMIT_FLAGS = 0x$flags"
        if {([expr "0x$flags"] & 15) != 10} { error "Expected software-break halt before scene submission." }
        # Read the hardware-captured EBREAK PC before other injections overwrite it.
        set pc [engine_raw_debug_transfer 0x100000000042e0001000]
        echo "PRE_SUBMIT_BREAK_PC = 0x$pc"
        if {[expr "0x$pc"] != 0x18fc} { error "Breakpoint address mismatch." }
        set saved {}
        foreach n {1 2 3 4 5 6} { lappend saved $n [engine_raw_read_gpr $n] }
        echo "PRE_SUBMIT_DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        echo "PRE_SUBMIT_DISPLAY_STATE = [read_memory 0xf8101008 32 1]"
        echo "PRE_SUBMIT_LOG_HEADER = [read_memory 0xa00000 32 8]"
        foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    } detail]
    poll on
    if {$rc} { error $detail }
    echo "Before-submit state captured; CPU remains halted at diagnostic breakpoint."
}
