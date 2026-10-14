onerror {quit -code 1 -force}
vsim -voptargs=+acc -onfinish stop -wlf soc_display.wlf work.soc_display_tb -gCORE_CLOCK_HZ=158823529 -gSCENE=1
log /soc_display_tb/clk /soc_display_tb/cpu_reset /soc_display_tb/uart_tx
log /soc_display_tb/dut/psel /soc_display_tb/dut/penable /soc_display_tb/dut/paddr /soc_display_tb/dut/pwdata /soc_display_tb/dut/prdata
log /soc_display_tb/dut/engine/* /soc_display_tb/dut/shared_ddr/*
log /soc_display_tb/dut/display/* /soc_display_tb/dut/display_control/* /soc_display_tb/dut/display_memory/* /soc_display_tb/startup/* /soc_display_tb/pixel_clk
run -all
if {[examine -radix unsigned sim:/soc_display_tb/done] != 1} {quit -code 1 -force}
quit -code 0 -force
