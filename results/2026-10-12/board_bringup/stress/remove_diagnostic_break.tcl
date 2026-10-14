proc engine_remove_diagnostic_break {} {
    poll off
    set rc [catch {
        engine_raw_wait_halted
        set saved {}
        foreach n {1 2 3 4 5 6} { lappend saved $n [engine_raw_read_gpr $n] }
        rbp 0x540c
        echo "RESTORED_SUBMIT_RETURN_WORD = [read_memory 0x540c 32 1]"
        foreach instruction {0x100f 0x13 0x13 0x13} { engine_raw_inject $instruction }
        foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    } detail]
    poll on
    if {$rc} { error $detail }
    echo "Diagnostic software breakpoint removed; CPU remains halted."
}
