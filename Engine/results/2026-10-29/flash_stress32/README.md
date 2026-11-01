# 粒子压力 8/16/24/32 固件 Flash 烧录（2026-10-29）

在屏幕外刷怪固件（../offscreen_spawn_flash/）的基础上加入粒子压力尺寸 8/16/24/32（上板测试见 ../stress_size32/）。源码相对上一版只差 `bitblt_demo/art.c`、`bitblt_demo/stress.c`、`include/bitblt_demo.h`。

## 构建

- 编译器与上一版正式固件一致：Efinity `riscv-none-elf-gcc`（编译命令逐项相同）。先用 WCH 工具链编过一次，应用小约 5 KB，与正式版工具链不一致，已弃用；../stress_size32/ 的帧率是用 WCH 那次编译的固件测的，粒子压力主要卡在硬件绘制上，换工具链预计影响不大。
- `package_flash.py`：FPGA 镜像 979,609 B、资源包 3,209,298 B，与上一版烧录包逐字节一致；应用 159,318 B（含 4 字节长度头）。

## 写入

- `program_app.py`，`ftdi://0x0403:0x6011:3:9/2`，JTAG 1 MHz，只写应用区 0x380000。
- 写入前读回当前应用区 `application_before.hex`，与屏幕外刷怪烧录包一致后才写入。
- 厂商工具首次校验报一次 ERROR，自动重写后报告成功；独立完整读回 `readback_application.hex` 与烧录包逐字节一致（`summary.json`，状态 `FLASH_PROGRAM_AND_READBACK_PASS`）。
- 没有用 JTAG 重新配置正式位流（JTAG 重载后 HDMI 不出画面），需断电重启从 Flash 启动。2026-10-29 断电冷启动后用户确认显示器画面正常。
