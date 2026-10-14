# Capture the 2048-record ring after a user-timed physical run; CPU stays halted.
set pagination off
set remotetimeout 250
set mem inaccessible-by-default off
monitor halt
x/8wx 0xa00000
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/frame_records.bin 0xa00000 0xa74020
monitor reg pc
printf "Stress frame log captured; CPU remains halted.\n"
