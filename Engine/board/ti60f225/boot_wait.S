# JTAG is the application's loading path. Stay in the reserved boot region;
# do not run the demo's SPI-flash loader against unconfigured application DDR.
.option norvc
.section .text
.global _start
_start:
    lui t0, 0xf9000
    addi t0, t0, 0x50
    csrw mtvec, t0
    j wait_for_jtag
.org 0x50
wait_for_jtag:
    j wait_for_jtag
