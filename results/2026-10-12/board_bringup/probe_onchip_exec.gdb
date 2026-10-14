# Minimal physical CPU execution probe in the upper half of 4 KiB on-chip RAM.
# Original boot code/data/stack occupy the lower half; benchmark ELF uses DDR.
# Backup and restore every modified byte. No reset, checksum operation or stepping.
set pagination off
set remotetimeout 250
set mem inaccessible-by-default off
monitor halt
monitor source C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/raw_debug_probe.tcl
dump binary memory C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/onchip_probe_backup.bin 0xf9000800 0xf9000844
set {unsigned int}0xf9000800 = 0x135792b7
set {unsigned int}0xf9000804 = 0x24628293
set {unsigned int}0xf9000808 = 0xf9001337
set {unsigned int}0xf900080c = 0x80030313
set {unsigned int}0xf9000810 = 0x04532023
set {unsigned int}0xf9000814 = 0x0000006f
set {unsigned int}0xf9000840 = 0
if *(unsigned int *)0xf9000800 == 0x135792b7 && *(unsigned int *)0xf9000804 == 0x24628293 && *(unsigned int *)0xf9000808 == 0xf9001337 && *(unsigned int *)0xf900080c == 0x80030313 && *(unsigned int *)0xf9000810 == 0x04532023 && *(unsigned int *)0xf9000814 == 0x0000006f && *(unsigned int *)0xf9000840 == 0
  printf "PROBE_CODE_READBACK_PASS\n"
  monitor engine_raw_debug_status BEFORE_RESUME
  monitor resume 0xf9000800
  monitor engine_raw_debug_status AFTER_RESUME
  monitor sleep 100
  monitor engine_raw_debug_status AFTER_100MS
  monitor halt
  monitor engine_raw_debug_status AFTER_HALT
  set $onchip_probe_marker = *(unsigned int *)0xf9000840
  printf "ONCHIP_MARKER = 0x%08x\n", $onchip_probe_marker
  if $onchip_probe_marker == 0x13579246
    printf "ONCHIP_CPU_EXEC_PASS\n"
  else
    printf "ONCHIP_CPU_EXEC_NOT_CONFIRMED\n"
  end
  monitor reg x5
  monitor reg pc
else
  printf "PROBE_CODE_READBACK_FAIL; CPU was not resumed.\n"
end
restore C:/Users/jinch/OneDrive/Competition/FPGA/Engine/results/2026-10-12/board_bringup/onchip_probe_backup.bin binary 0xf9000800
printf "Original probe-region bytes restored; CPU remains halted.\n"
