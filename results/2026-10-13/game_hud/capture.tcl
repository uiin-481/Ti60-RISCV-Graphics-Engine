proc game_hud_capture {} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        engine_raw_wait_halted
        for {set n 1} {$n<32} {incr n} {lappend saved $n [engine_raw_read_gpr $n]}
        echo "HUD = [read_memory 0x6d70 32 12]"
        echo "GAME_STATE = [read_memory 0x19f80 32 17]"
        echo "DISPLAY_COUNTS = [read_memory 0xf8101058 32 3]"
        echo "FRAME_HEADER = [read_memory 0xa00000 32 8]"
        echo "INPUT_HELD = [read_memory 0xf8102010 32 1]"
        echo "ACTUAL_PC = 0x[engine_raw_inject 0x17]"
    } detail]
    foreach {n value} $saved {engine_raw_write_gpr $n [expr "0x$value"]}
    engine_raw_debug_write 0x10b80000 0x02000000
    poll on
    if {$rc} {error $detail}
    echo "GAME_HUD_CAPTURED_AND_RESUMED"
}
