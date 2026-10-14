# Start the DDR game application using the raw jump path verified on the physical CPU.
# Invoke only after loading and verifying soc_game_game.elf.
proc engine_start_game {} {
    poll off
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        if {([expr "0x$flags"] & 7) != 2} { error "CPU must be fully halted before starting." }
        foreach instruction {0x100f 0x13 0x13 0x13} { engine_raw_inject $instruction }
        engine_raw_write_gpr 10 0
        engine_raw_write_gpr 11 0
        engine_raw_inject 0x34101073
        engine_raw_write_gpr 1 0x1000
        set operand [engine_raw_read_gpr 1]
        echo "GAME_ENTRY_OPERAND = 0x$operand"
        if {[expr "0x$operand"] != 0x1000} { error "Stress entry verification failed." }
        engine_raw_inject 0x00008067
        set entry_pc [engine_raw_inject 0x17]
        echo "GAME_PC_BEFORE_RESUME = 0x$entry_pc"
        if {[expr "0x$entry_pc"] != 0x1000} {
            error "CPU did not reach the ELF entry; resume cancelled."
        }
        engine_raw_debug_write 0x10b80000 0x02000000
    } detail]
    poll off
    if {$rc} { error $detail }
    echo "GAME_RESUME_SENT; check UART/HDMI for application results."
}

