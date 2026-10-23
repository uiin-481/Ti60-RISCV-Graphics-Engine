.option norvc
.section .init,"ax"
.global _start
_start:
    csrw mie, zero
    csrw mstatus, zero
    la t0, boot_failed
    csrw mtvec, t0
    lui sp, 0xf9001
    j boot_main
.org 0x50
.global boot_failed
boot_failed:
    j boot_failed
