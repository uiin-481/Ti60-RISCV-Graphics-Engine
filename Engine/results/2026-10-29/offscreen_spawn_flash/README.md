# 屏幕外刷怪固件 Flash 烧录（2026-10-29）

本次固件统一自然刷怪、控制台生成和演示补员的生成位置，普通敌人在屏幕外生成，预留镜头缓动、最高移速连续冲刺及完整贴图所需距离。

## 烧录

- 烧录包：`build/flash/soc_controller_offscreen_20261029`，固件已通过 PC 针对性检查和 RV32IM 编译；打包时重新核对源码、固件、正式位流及其时序记录的哈希。
- 连接：`ftdi://0x0403:0x6011:3:8/2`，Ti60F225 ID `0x10660A79`，Winbond W25Q64 8 MiB，JTAG 1 MHz。
- 完整原 Flash 备份：`program/flash_before.bin`，大小 8,388,608 字节；哈希见 `program/backup.json`。
- 只写入应用区 `0x380000`，共 158,774 字节（含 4 字节长度头）。FPGA 配置和资源区与本次完整备份逐字节一致，未重写。
- 厂商工具首次应用校验不一致，自动重擦重写后报告成功。主脚本因日志含首次 ERROR 中止；`complete_verify.py` 随后独立读取完整应用区，与烧录包逐字节比对通过，并重新配置正式位流启动。
- 最终记录：`summary.json`，状态 `FLASH_PROGRAM_AND_READBACK_PASS`。独立应用读回为 `readback_application.hex`。

## 启动核验

- 全程未由主机装载 ELF。运行中的 `sp_infinite_enemy_spawn_position` 全部机器码与本次 ELF/BIN 一致，见 `firmware_identity.log`。
- 启动后观察到 Demo 模式，核验时通过运行时模式字段切回 Game。切换后游戏状态中的资源统计字段被清零，因此直接读取资源来源变量及实际包头核验：来源 `0x464c5348`（Flash），资源 3,209,298 字节，与包头一致。
- 游戏标题界面两次采样的呈现帧数为 4,660 → 4,781，间隔约 2 秒；下溢、读取错误、固件错误均为 0。
- 最终记录：`runtime_summary.json`，状态 `FLASH_RUNTIME_PASS`。当前停留在游戏标题界面。
- 尚未进行物理断电冷启动及显示器上的刷怪观感确认。
