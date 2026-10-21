# RISC-V 平台适配边界（待实现）

本目录暂不提供可烧录程序。基址、链接脚本、启动代码、cache 属性、中断号和 GPIO 引脚必须从最终 Sapphire 工程生成的 BSP 获取。不能把建议的寄存器偏移直接当板上地址。

未来文件：`bsp_adapter.c`、`platform_riscv.c`、`input_uart.c`、`input_gpio.c`、`timer.c`、`cache.c`、`dma_memory.c`、`display.c`、`bitblt_driver.c`、`startup.S`/`linker.ld`（优先使用并适配官方 BSP）、`main.c`。接口见 `include/sp/platform.h`、`backend.h`、`hw_protocol.h`。

先验证 UART/计时/DDR，再验证显示 DMA 和缓存一致性；然后运行 C 软件后端建立同板基线，最后接硬件后端。不能把 `volatile` 当缓存维护，不能在 DMA 超时后立即复用缓冲。
