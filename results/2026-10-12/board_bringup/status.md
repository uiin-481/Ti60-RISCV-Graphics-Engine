# 2026-10-12 首次实板连接记录

> 以下保留首次连接的历史失败状态。2026-10-13 后续已成功运行 benchmark，并直接接管排查/修正启动问题；最新结果见 `icache_fault/board_result.md`。2048对象压力测试目前因显示下溢未通过。

## 已确认

- Windows 枚举到 FT4232H（VID 0403、PID 6011），A/B 为 libusbK，C/D 为 FTDI 驱动。
- 厂商扫描与 OpenOCD 均读到 Ti60 JTAG IDCODE `0x10660A79`，IR 长度 5。
- 当前 PNR/PGM 记录所列板级源文件、输出与测速固件包哈希检查通过；PNR 最小 setup/hold slack 为 +0.062/+0.014 ns。
- 从通过 PNR 检查的当前源与布局布线结果重新生成 HEX/BIT，PGM 返回 PASS。
- 厂商工具从 BIT 导出 SVF；逐位检查确认 SVF 载荷与 BIT 完全相同。实际文件哈希见 preflight.json。

## 下载结果：未完成

1. 厂商工具拒绝将 HEX 用于 JTAG：此版本 JTAG 模式要求 BIT。该次未开始编程。
2. BIT 在 6 MHz、800 kHz 两次编程均读到正确 ID，但传输中发生 libusb0 `_usb_reap_async` USB 写入超时。
3. OpenOCD 在 800 kHz 能读扫描链，但执行相同载荷的官方 SVF 时报告 mpsse_flush 长时间无进展，已中止。

已进入过 PROGRAM 模式，当前 FPGA 配置状态不能视为可运行。未写入 Flash。尚未启动 CPU 调试服务或加载 ELF；DDR、UART、HDMI 和性能均未验收。外设接线状态尚未确认。

根因尚未确定。需要用户重新给板子上电并重插调试 USB 后复测；若持续失败，再根据实际 USB 传输及驱动证据定位。

## 历史验证边界

本次运行 verify_delivery.py 返回 FAIL，原因包含旧 render stress、旧 clean rebuild 的源码与产物不匹配。这些历史记录不作为当前物理验收依据。单独检查的当前板级 PNR/PGM 与测速下载包通过，见 preflight.json；它不等于整个历史交付验证通过。

## 原始证据

- fpga_program.log：HEX 格式被拒绝。
- fpga_program_bit.log：6 MHz BIT 下载 USB 超时。
- fpga_program_800khz.log：800 kHz BIT 下载 USB 超时。
- openocd_probe.log：正确 JTAG ID/扫描链。
- fpga_program_svf.log：OpenOCD SVF 传输停滞。
