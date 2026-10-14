proc engine_collect_stress {} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        for {set n 1} {$n < 32} {incr n} {
            lappend saved $n [engine_raw_read_gpr $n]
        }
        set header [read_memory 0xa00000 32 8]
        echo "STRESS_HEADER = $header"
        if {[lindex $header 0] != 0x46524d35 || [lindex $header 1] != 232 ||
            [lindex $header 2] != 2048} { error "Stress log header is not initialized." }
        set serial [lindex $header 3]
        if {$serial < 1} { error "No presented stress frame recorded." }
        set records [expr {$serial < 2048 ? $serial : 2048}]
        set size [expr {64 + $records * 232}]
        dump_image C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/frame_records.bin 0xa00000 $size
        echo "DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        set pc [engine_raw_inject 0x17]
        echo "STRESS_CAPTURE_PC = 0x$pc"
    } detail]
    foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    poll on
    if {$rc} { error $detail }
    echo "Stress records saved; CPU remains halted."
}
