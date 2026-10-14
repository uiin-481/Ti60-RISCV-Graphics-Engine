proc engine_capture_first_trap {} {
    poll off
    set modified 0
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        set original_mtvec [engine_raw_inject 0x30502073]
        set original_ra [engine_raw_read_gpr 1]
        engine_raw_write_gpr 1 0xf9000050
        set modified 1
        engine_raw_inject 0x30509073
        engine_raw_inject 0x34101073
        foreach instruction {0x100f 0x13 0x13 0x13} { engine_raw_inject $instruction }
        engine_raw_write_gpr 1 0x1000
        engine_raw_inject 0x00008067
        set pc [engine_raw_inject 0x17]
        echo "FIRST_TRAP_ENTRY_PC = 0x$pc"
        if {[expr "0x$pc"] != 0x1000} { error "Entry PC mismatch; resume cancelled." }
        engine_raw_debug_write 0x10b80000 0x02000000
        sleep 100
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        echo "FIRST_TRAP_RUN_FLAGS = 0x$flags"
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        foreach {name number} {RA 1 SP 2 GP 3 T0 5 T1 6 A0 10 A1 11} {
            set value [engine_raw_read_gpr $number]
            echo "FIRST_TRAP_$name = 0x$value"
        }
        foreach {name csr} {MCAUSE 0x342 MEPC 0x341 MTVAL 0x343 MTVEC 0x305} {
            set value [engine_raw_inject [expr {($csr << 20) | 0x2073}]]
            echo "FIRST_TRAP_$name = 0x$value"
        }
        set pc [engine_raw_inject 0x17]
        echo "FIRST_TRAP_PC = 0x$pc"
    } detail]
    set cleanup_rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        if {$modified} {
            engine_raw_write_gpr 1 [expr "0x$original_mtvec"]
            engine_raw_inject 0x30509073
            engine_raw_write_gpr 1 [expr "0x$original_ra"]
        }
    } cleanup_detail]
    poll on
    if {$cleanup_rc} { error "Cleanup failed: $cleanup_detail" }
    if {$rc} { error $detail }
    echo "Trap vector/RA restored; CPU remains halted."
}
