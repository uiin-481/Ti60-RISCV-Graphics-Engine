onerror {quit -code 1 -force}
vsim -voptargs=+acc=rnp+/soc_application_tb -onfinish exit -wlf application_1791960336391393400.wlf work.soc_application_tb -gLIVE=1 -gCORE_CLOCK_HZ=158823529
log /soc_application_tb/buttons /soc_application_tb/uart_tx /soc_application_tb/publishes
run -all
