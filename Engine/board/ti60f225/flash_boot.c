// The board reset controller releases the CPU only after DDR calibration.
#include "bsp.h"
#include "spiFlash.h"

// Raw production BIN follows its little-endian byte count at the vendor's
// application offset. The FPGA configuration occupies the beginning of Flash.
#define APPLICATION_FLASH 0x00380000u
#define APPLICATION_MEMORY 0x00001000u
#define APPLICATION_LIMIT (0x00200000u - APPLICATION_MEMORY)

extern void boot_failed(void) __attribute__((noreturn));

void boot_main(void) {
    const u32 spi = SYSTEM_SPI_0_IO_CTRL;
    u32 size = 0;
    spiFlash_init(spi, 0);
    // 200 MHz peripheral clock / (2 * (9 + 1)) = 10 MHz SPI clock.
    write_u32(9, spi + SPI_CLK_DIVIDER);
    spiFlash_wake(spi, 0);
    spiFlash_exit4ByteAddr(spi, 0);
    spiFlash_f2m(spi, 0, APPLICATION_FLASH, (u32)&size, sizeof(size));
    if (!size || size > APPLICATION_LIMIT) boot_failed();
    spiFlash_f2m(spi, 0, APPLICATION_FLASH + sizeof(size), APPLICATION_MEMORY, size);
    __asm__ volatile("fence rw,rw\n.word 0x0000100f\nnop\nnop\nnop" ::: "memory");
    ((void (*)(void))APPLICATION_MEMORY)();
    boot_failed();
}
