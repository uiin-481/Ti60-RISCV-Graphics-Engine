onerror {quit -code 1 -force}
vsim -voptargs=+acc -onfinish stop -wlf blend_math.wlf work.blend_rgb565_tb
run -all
if {[examine -radix unsigned sim:/blend_rgb565_tb/done] != 1} {quit -code 1 -force}
quit -sim
vsim -voptargs=+acc -onfinish stop -wlf copy.wlf work.copy_tb +CASES=178
log /copy_tb/engine/* /copy_tb/engine/u_rect/* /copy_tb/engine/u_rect/u_c/*
run -all
if {[examine -radix unsigned sim:/copy_tb/done] != 1} {quit -code 1 -force}
quit -code 0 -force
