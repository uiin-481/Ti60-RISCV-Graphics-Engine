onerror {quit -code 1 -force}
vsim -voptargs=+acc -onfinish stop -wlf build/results/engine.wlf work.engine_tb +SEED=$env(ENGINE_SIM_SEED) +CASES=$env(ENGINE_CASE_COUNT)
log sim:/engine_tb/clk sim:/engine_tb/rst_n sim:/engine_tb/psel sim:/engine_tb/penable
log sim:/engine_tb/awvalid sim:/engine_tb/awready sim:/engine_tb/awaddr sim:/engine_tb/awlen
log sim:/engine_tb/wvalid sim:/engine_tb/wready sim:/engine_tb/wstrb sim:/engine_tb/wlast
log sim:/engine_tb/bvalid sim:/engine_tb/bready sim:/engine_tb/bresp
log sim:/engine_tb/dut/accepted sim:/engine_tb/dut/completed sim:/engine_tb/dut/last_result
log sim:/engine_tb/dut/u_rect/state sim:/engine_tb/dut/u_rect/u_f/state
run -all
if {[examine -radix unsigned sim:/engine_tb/done] != 1} {
    echo "FAIL: testbench did not complete"
    quit -code 1 -force
}
quit -code 0 -force
