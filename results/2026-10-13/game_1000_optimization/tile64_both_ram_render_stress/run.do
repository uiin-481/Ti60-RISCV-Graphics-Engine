onerror {quit -code 1 -force}
vsim -onfinish exit -wlf stress.wlf work.render_stress_tb -gCORE_CLOCK_HZ=158823529
run -all
