proc engine_capture_line_fault {} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        for {set n 1} {$n < 32} {incr n} { lappend saved $n [engine_raw_read_gpr $n] }
        echo "FIRST_LINE_FAULT = [read_memory 0xf810106c 32 4]"
        echo "DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        echo "FRAME_HEADER = [read_memory 0xa00000 32 8]"
    } detail]
    foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    poll on
    if {$rc} { error $detail }
    echo "First line fault captured; CPU remains halted."
}
