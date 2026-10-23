# The package's 24-byte start.bin runs FENCE.I in the normal instruction path
# before jumping to the verified DDR ELF entry. Debug injection alone can leave
# a previously fetched, failed DDR cache line pending while the CPU is halted.
proc engine_start_firmware {} {
    poll off
    engine_raw_wait_halted
    engine_raw_write_gpr 10 0
    engine_raw_write_gpr 11 0
    engine_raw_inject 0x34101073
    engine_raw_write_gpr 1 0xf9000fc0
    set operand [engine_raw_read_gpr 1]
    if {[expr "0x$operand"] != 0xf9000fc0} {error "On-chip start operand differs"}
    engine_raw_inject 0x00008067
    set pc [engine_raw_inject 0x17]
    echo "FIRMWARE_START_PC = 0x$pc"
    if {[expr "0x$pc"] != 0xf9000fc0} {error "On-chip start PC differs"}
    engine_raw_debug_write 0x10b80000 0x02000000
    echo "FIRMWARE_RESUME_SENT"
}
