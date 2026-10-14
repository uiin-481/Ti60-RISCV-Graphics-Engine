# Capture actual hardware state without OpenOCD's cached register values.
# No resume, reset, cache flush, memory writes, or execution probe.
# The only control change is HALT_SET. Read injections write x0 only.
proc engine_capture_raw_state {} {
    poll off
    set rc [catch {
        set before [engine_raw_debug_transfer 0x100000000042e0000000]
        echo "ACTUAL_FLAGS_BEFORE_HALT = 0x$before"
        engine_raw_debug_write 0x10b80000 0x00020000
        set halted 0
        for {set attempt 0} {$attempt < 50} {incr attempt} {
            set flags [engine_raw_debug_transfer 0x100000000042e0000000]
            if {([expr "0x$flags"] & 7) == 2} {
                set halted 1
                break
            }
            sleep 1
        }
        if {!$halted} { error "CPU did not become fully halted: flags=0x$flags" }
        echo "ACTUAL_FLAGS_AFTER_HALT = 0x$flags"
        foreach {name number} {RA 1 SP 2 GP 3 T0 5 T1 6 A0 10 A1 11} {
            set value [engine_raw_read_gpr $number]
            echo "ACTUAL_$name = 0x$value"
        }
        foreach {name csr} {MCAUSE 0x342 MEPC 0x341 MTVAL 0x343 MTVEC 0x305 MSTATUS 0x300} {
            set value [engine_raw_inject [expr {($csr << 20) | 0x2073}]]
            echo "ACTUAL_$name = 0x$value"
        }
        # AUIPC x0,0: the same PC-read instruction as upstream VexRiscv OpenOCD.
        set pc [engine_raw_inject 0x17]
        echo "ACTUAL_PC = 0x$pc"
    } detail]
    poll on
    if {$rc} { error $detail }
    echo "Hardware state captured; CPU remains halted."
}
