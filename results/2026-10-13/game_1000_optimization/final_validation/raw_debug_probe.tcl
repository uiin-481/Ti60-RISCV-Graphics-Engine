# Read the debug-only BMB port using USER1, not the CPU's memory-access commands.
# Matches jtagMapping 8 8 0 1 2 2, one TAP, 32-bit transfers and 40 wait clocks.
proc engine_raw_debug_transfer {packet} {
    irscan fpga_spinal.bridge 0x08
    drscan fpga_spinal.bridge 77 $packet
    # The response register is retained until the next command. Wait for valid
    # by reading that register, without resending a possibly executed write.
    for {set attempt 0} {$attempt < 100} {incr attempt} {
        runtest 40
        set response [drscan fpga_spinal.bridge 4 0x1 32 0x0]
        if {[llength $response] != 2} {
            error "Unexpected raw debug response: $response"
        }
        set header [expr "0x[lindex $response 0]"]
        if {$header & 4} {break}
        sleep 1
    }
    # Two wrapper bits precede the RTL's valid/error bits and 32-bit data.
    # Never treat an incomplete or failed transaction's data as CPU evidence.
    set header [expr "0x[lindex $response 0]"]
    if {($header & 4) == 0} {
        error "Raw JTAG response not complete: header=[lindex $response 0], packet=$packet"
    }
    if {($header & 8) != 0} {
        error "Raw JTAG response reports a bus error: header=[lindex $response 0], packet=$packet"
    }
    return [lindex $response 1]
}

proc engine_raw_debug_status {label} {
    poll off
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        set raw_value [expr "0x$flags"]
        set low [expr {$raw_value & 31}]
        echo "$label RAW=0x$flags LOW5=[format 0x%02x $low] RESET=[expr {$low & 1}] HALT=[expr {($low >> 1) & 1}] BUSY=[expr {($low >> 2) & 1}] BREAK=[expr {($low >> 3) & 1}] STEP=[expr {($low >> 4) & 1}]"
    } detail]
    poll on
    if {$rc} { error $detail }
}

# Split at bit 40 so packet construction stays within Jim Tcl's 64-bit integers.
proc engine_raw_debug_write {address data} {
    set lower [expr {($address & 0x3fffffff) << 10}]
    set upper [expr {(2 << 35) | (1 << 34) | (($data & 0xffffffff) << 2) | (($address >> 30) & 3)}]
    return [engine_raw_debug_transfer [format 0x%010x%010x $upper $lower]]
}

proc engine_raw_wait_halted {} {
    # A debug-bus write acknowledgement means the decode stage accepted the
    # instruction, not that the writeback stage has produced its result.
    for {set attempt 0} {$attempt < 100} {incr attempt} {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        if {([expr "0x$flags"] & 7) == 2} { return }
        sleep 1
    }
    error "Injected instruction did not finish while halted: flags=0x$flags"
}

proc engine_raw_inject {instruction} {
    engine_raw_debug_write 0x10b80004 $instruction
    engine_raw_wait_halted
    return [engine_raw_debug_transfer 0x100000000042e0001000]
}

proc engine_raw_read_gpr {number} {
    return [engine_raw_inject [expr {0x13 | ($number << 15)}]]
}

proc engine_raw_write_gpr {number value} {
    set high [expr {($value + 0x800) & 0xfffff000}]
    set low [expr {$value & 0xfff}]
    engine_raw_inject [expr {$high | ($number << 7) | 0x37}]
    return [engine_raw_inject [expr {($low << 20) | ($number << 15) | ($number << 7) | 0x13}]]
}

proc engine_raw_run_onchip_probe {{entry 0xf9000800}} {
    if {$entry != 0xf9000800 && $entry != 0xf9000050} {
        error "Only the verified probe address and original ROM loop are allowed."
    }
    poll off
    set saved {}
    set trap_changed 0
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        set numeric [expr "0x$flags"]
        if {($numeric & 7) != 2} { error "CPU not fully halted; raw run cancelled." }
        foreach number {1 5 6} {
            set value [engine_raw_read_gpr $number]
            lappend saved $number [expr "0x$value"]
        }
        set original_mtvec [engine_raw_inject 0x30502073]
        # The caller verifies the original ROM's JAL x0,0 at F9000050 first.
        engine_raw_write_gpr 1 0xf9000050
        set trap_changed 1
        engine_raw_inject 0x30509073
        set trap_vector [engine_raw_inject 0x30502073]
        echo "TEST_TRAP_VECTOR = 0x$trap_vector"
        set trap_value [expr "0x$trap_vector"]
        if {$trap_value != 0xf9000050} { error "Trap vector verification failed; raw run cancelled." }
        # Same instruction-cache flush sequence as cpu0.yaml.
        foreach instruction {0x100f 0x13 0x13 0x13} { engine_raw_inject $instruction }
        # This generated CPU implements software writes to MEPC, but not
        # MCAUSE or MTVAL. Zero MEPC to distinguish a new nonzero-address trap
        # from stale MCAUSE/MTVAL; do not attempt unsupported CSR writes.
        engine_raw_inject 0x34101073
        set cleared [engine_raw_inject 0x34102073]
        if {[expr "0x$cleared"] != 0} { error "Cannot clear MEPC; run cancelled." }
        echo "RAW_MEPC_BEFORE_RUN = 0x$cleared"
        set stage [engine_raw_write_gpr 1 $entry]
        echo "RAW_JUMP_REGISTER = 0x$stage"
        set stage_value [expr "0x$stage"]
        if {$stage_value != $entry} { error "Jump register verification failed; raw run cancelled." }
        set operand [engine_raw_read_gpr 1]
        echo "RAW_JUMP_OPERAND = 0x$operand"
        set operand_value [expr "0x$operand"]
        if {$operand_value != $entry} { error "Actual jump operand verification failed; raw run cancelled." }
        # JALR x0, 0(x1), with no register-restoration injections before HALT_CLEAR.
        engine_raw_inject 0x00008067
        engine_raw_debug_write 0x10b80000 0x02000000
        sleep 100
        set running [engine_raw_debug_transfer 0x100000000042e0000000]
        set running_value [expr "0x$running"]
        echo "RAW_RUN_STATUS_LOW5 = [format 0x%02x [expr {$running_value & 31}]]"
    } detail]
    set halt_rc [catch {
        engine_raw_debug_write 0x10b80000 0x00020000
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        set numeric [expr "0x$flags"]
        if {($numeric & 7) != 2} { error "Raw halt not confirmed." }
        echo "RAW_STOP_STATUS_LOW5 = [format 0x%02x [expr {$numeric & 31}]]"
        set t0 [engine_raw_read_gpr 5]
        set t1 [engine_raw_read_gpr 6]
        echo "RAW_EXEC_T0 = 0x$t0"
        echo "RAW_EXEC_T1 = 0x$t1"
        # CSRRS x0, csr, x0 reads without changing a GPR or CSR.
        foreach {name csr} {MCAUSE 0x342 MEPC 0x341 MTVAL 0x343 MTVEC 0x305} {
            set value [engine_raw_inject [expr {($csr << 20) | 0x2073}]]
            echo "RAW_$name = 0x$value"
        }
        if {$trap_changed} {
            engine_raw_write_gpr 1 [expr "0x$original_mtvec"]
            engine_raw_inject 0x30509073
            set restored [engine_raw_inject 0x30502073]
            echo "RESTORED_MTVEC = 0x$restored"
            if {[expr "0x$restored"] != [expr "0x$original_mtvec"]} {
                error "Trap vector restoration did not match."
            }
        }
        foreach {number value} $saved { engine_raw_write_gpr $number $value }
    } halt_detail]
    poll on
    if {$halt_rc} { error "Raw probe cleanup failed: $halt_detail" }
    if {$rc} { error $detail }
    echo "Raw probe stopped; saved x1/x5/x6 restored."
}

proc engine_raw_debug_probe {} {
    poll off
    set modified 0
    set rc [catch {
        set flags [engine_raw_debug_transfer 0x100000000042e0000000]
        echo "RAW_DEBUG_FLAGS = 0x$flags"
        if {([expr 0x$flags] & 7) != 2} {
            error "CPU is not fully halted or raw status is not valid; no instruction injected."
        }
        # LUI t0, 0x13579; t0 was 0 in the last user-provided register snapshot.
        set modified 1
        engine_raw_debug_transfer 0x144d5e4adc42e0001000
        set result [engine_raw_debug_transfer 0x100000000042e0001000]
        echo "RAW_LUI_RESULT = 0x$result"
        if {[expr 0x$result] == 0x13579000} {
            echo "RAW_INJECTION_PASS"
        } else {
            echo "RAW_INJECTION_NOT_CONFIRMED"
        }
    } detail]
    if {$modified} {
        set cleanup_rc [catch {
            # ADDI t0, x0, 0. Restore the observed scratch-register value.
            engine_raw_debug_transfer 0x1400000a4c42e0001000
        } cleanup_detail]
        if {$cleanup_rc} {
            echo "Scratch register restoration failed: $cleanup_detail"
        } else {
            echo "t0 reset to its recorded value 0; CPU remains halted."
        }
    }
    poll on
    if {$rc} { error $detail }
}
