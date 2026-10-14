proc engine_capture_underflow {} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        foreach n {1 2 3 4 5 6} {
            lappend saved $n [engine_raw_read_gpr $n]
        }
        dump_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/active_records.bin 0x75e0 464
        mdw 0xf8101008 3
        mdw 0xf810103c 11
        mww 0xf8102030 1
        dump_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/perf_snapshot.bin 0xf8102100 128
    } detail]
    foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    poll on
    if {$rc} { error $detail }
    echo "Underflow state captured; CPU remains halted."
}
