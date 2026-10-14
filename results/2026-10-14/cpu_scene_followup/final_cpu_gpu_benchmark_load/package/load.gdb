set pagination off
set confirm off
set arch riscv:rv32
set remotetimeout 250
set mem inaccessible-by-default off
file soc_render_benchmark.elf
target extended-remote localhost:3333
monitor halt
load
compare-sections
set $a0 = 0
set $a1 = 0
set $pc = 0x1000
continue
