# Start the DDR benchmark using the raw jump path verified on the physical CPU.
# Invoke only after loading and verifying soc_render_benchmark.elf.
proc engine_start_benchmark {} {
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
        echo "BENCH_ENTRY_OPERAND = 0x$operand"
        if {[expr "0x$operand"] != 0x1000} { error "Benchmark entry verification failed." }
        engine_raw_inject 0x00008067
        engine_raw_debug_write 0x10b80000 0x02000000
    } detail]
    poll on
    if {$rc} { error $detail }
    echo "BENCH_RESUME_SENT; check UART/HDMI for application results."
}
