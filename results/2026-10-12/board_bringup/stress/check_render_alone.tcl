proc engine_start_render_alone {} {
    poll off
    set rc [catch {
        engine_raw_wait_halted
        set saved {}
        foreach n {1 2 3 4 5 6 31} { lappend saved $n [engine_raw_read_gpr $n] }
        bp 0x540c 4
        rbp 0x18fc
        foreach instruction {0x100f 0x13 0x13 0x13} { engine_raw_inject $instruction }
        foreach {n value} $saved {
            if {$n != 31} { engine_raw_write_gpr $n [expr "0x$value"] }
        }
        engine_raw_write_gpr 31 0x18fc
        engine_raw_inject 0x000f8067
        set pc [engine_raw_inject 0x17]
        echo "RENDER_ALONE_RESUME_PC = 0x$pc"
        if {[expr "0x$pc"] != 0x18fc} { error "Resume PC mismatch; run cancelled." }
        engine_raw_write_gpr 31 [expr "0x[lindex $saved end]"]
        engine_raw_debug_write 0x10b80000 0x02000000
    } detail]
    poll on
    if {$rc} { error $detail }
    echo "Scene submission resumed; CPU will halt before preparing the next frame."
}

proc engine_check_render_alone {} {
    poll off
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        echo "RENDER_ALONE_FLAGS = 0x$flags"
        if {([expr "0x$flags"] & 15) != 10} { error "CPU did not halt at submission return." }
        set pc [engine_raw_debug_transfer 0x100000000042e0001000]
        echo "RENDER_ALONE_BREAK_PC = 0x$pc"
        if {[expr "0x$pc"] != 0x540c} { error "Submission return breakpoint mismatch." }
        set saved {}
        foreach n {1 2 3 4 5 6} { lappend saved $n [engine_raw_read_gpr $n] }
        echo "RENDER_ALONE_DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        echo "RENDER_ALONE_ENGINE_REGS = [read_memory 0xf810000c 32 7]"
        foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    } detail]
    poll on
    if {$rc} { error $detail }
    echo "Render-alone state captured; CPU remains halted at diagnostic breakpoint."
}
