# Direct memory readback only; does not run checksum code or application.
set pagination off
set remotetimeout 250
set mem inaccessible-by-default off
monitor halt
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/section-0.bin 0x1000 0x1060
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/section-1.bin 0x1060 0x3700
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/section-2.bin 0x3700 0x3a32
shell C:/Python312/python.exe C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/verify_readback.py
