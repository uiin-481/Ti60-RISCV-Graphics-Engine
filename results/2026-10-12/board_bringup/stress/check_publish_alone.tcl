proc engine_check_publish_alone {} {
    poll off
    set saved {}
    set rc [catch {
        engine_raw_wait_halted
        foreach n {1 2 3 4 5 6} { lappend saved $n [engine_raw_read_gpr $n] }
        set completion [read_memory 0xf8100038 32 2]
        set token [lindex $completion 0]
        if {[lindex $completion 1] != 0 || $token == 0} { error "No successful completed frame to publish." }
        echo "PUBLISH_ALONE_TOKEN = $token"
        echo "PUBLISH_ALONE_BEFORE = [read_memory 0xf8101058 32 3]"
        mww 0xf8101030 $token
        mww 0xf8101034 0xc0000001
        mww 0xf8101038 1
        sleep 100
        echo "PUBLISH_ALONE_AFTER = [read_memory 0xf8101058 32 3]"
        echo "PUBLISH_ALONE_PRESENTED = [read_memory 0xf8101040 32 2]"
    } detail]
    foreach {n value} $saved { engine_raw_write_gpr $n [expr "0x$value"] }
    poll on
    if {$rc} { error $detail }
    echo "Publication-only experiment complete; CPU remains halted."
}
