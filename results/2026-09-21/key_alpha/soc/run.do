onerror {quit -code 1 -force}
vsim -voptargs=+acc -onfinish stop -wlf soc_fill.wlf work.soc_fill_tb
log /soc_fill_tb/clk /soc_fill_tb/cpu_reset /soc_fill_tb/uart_tx
log /soc_fill_tb/psel /soc_fill_tb/penable /soc_fill_tb/paddr /soc_fill_tb/pwdata /soc_fill_tb/prdata
log /soc_fill_tb/engine/* /soc_fill_tb/shared_ddr/*
run -all
if {[examine -radix unsigned sim:/soc_fill_tb/done] != 1} {quit -code 1 -force}
quit -code 0 -force
