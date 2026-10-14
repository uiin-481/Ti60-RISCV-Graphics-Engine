set pagination off
set remotetimeout 250
set mem inaccessible-by-default off
monitor halt
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/section-0.bin 0x1000 0x1064
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/section-1.bin 0x1064 0x68d0
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/section-2.bin 0x68d0 0x6d72
shell C:/Python312/python.exe C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/stress/verify_readback.py
