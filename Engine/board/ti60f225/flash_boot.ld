OUTPUT_ARCH(riscv)
ENTRY(_start)
MEMORY { boot (rwx) : ORIGIN = 0xf9000000, LENGTH = 4K }
SECTIONS {
  .text : { KEEP(*(.init)) *(.text*) *(.rodata*) } > boot
  .data : { *(.sdata*) *(.data*) } > boot
  .bss (NOLOAD) : { *(.sbss*) *(.bss*) *(COMMON) } > boot
  ASSERT(. <= ORIGIN(boot) + LENGTH(boot) - 512, "Flash boot code overlaps its stack")
}
