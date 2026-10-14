/* Sapphire最小平台程序：核对串口、CLINT和周期计数；需实板运行后验收。 */
#include <stdint.h>
#include "bsp.h"
#include "riscv.h"

int main(void)
{
    bsp_init();
    bsp_printf("ENGINE platform probe\r\n");
    bsp_printf("configured_clint_hz=%d uart=%x ddr_decode_base=%x\r\n",
               (int)BSP_CLINT_HZ, (unsigned)BSP_UART_TERMINAL,
               (unsigned)SYSTEM_DDR_BMB);
    /* 这里打印的是计数增量和配置值，不把它们当作外部测得的时钟频率。 */
    for (unsigned sample = 0; sample < 4; ++sample) {
        uint64_t begin_time = clint_getTime(BSP_CLINT);
        uint32_t begin_cycles = csr_read(cycle);
        for (volatile unsigned i = 0; i < 10000; ++i) {
            __asm__ volatile ("nop");
        }
        uint32_t elapsed_cycles = csr_read(cycle) - begin_cycles;
        uint64_t elapsed_ticks = clint_getTime(BSP_CLINT) - begin_time;
        bsp_printf("sample=%d ticks_hi_hex=%x ticks_lo_hex=%x cycles_hex=%x\r\n",
                   (int)sample, (unsigned)(elapsed_ticks >> 32),
                   (unsigned)elapsed_ticks, (unsigned)elapsed_cycles);
    }
    bsp_printf("probe_finished; DDR sharing and display remain untested\r\n");
    for (;;) {
        __asm__ volatile ("nop");
    }
}
