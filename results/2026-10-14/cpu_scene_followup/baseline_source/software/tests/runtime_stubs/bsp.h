#ifndef RUNTIME_TEST_BSP_H
#define RUNTIME_TEST_BSP_H
#define IO_APB_SLAVE_0_INPUT 0xd00000u
#define SYSTEM_CLINT_CTRL 0
void bsp_init(void);
void bsp_printf(const char *format, ...);
#endif
