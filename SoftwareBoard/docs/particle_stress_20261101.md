# 粒子压力双板固件同步（2026-11-01）

软件板已重新编译，粒子压力尺寸与当前加速板统一为 **8/16/24/32**。两板继续共用 `Engine/software/bitblt_demo/` 的素材、粒子生成、运动相位和配置解析代码，无需修改软件板 RTL。星河场景仍为 6/10/16/24。

## 对比口径

- 两侧各绘制 960×1080，左侧 FPGA 加速、右侧 CPU 逐像素绘制。
- 同一网页设置中的粒子数、尺寸档位、Alpha、分布、速度及暂停状态通过 HDMI 状态协议 v5 同步；粒子数上限为 32,768。
- 软件板旧应用把四档解释为 6/10/16/24，必须更新应用后才能进行相同绘制量的对比。
- 两板独立完成和呈现画面，CPU 较慢时显示上一完整帧。比较的是各自新画面完成速度，不要求左右逐帧同时更新。

## 产物

应用区包：[software_board_stress_20261101](../build/flash/software_board_stress_20261101/)。压缩包：[software_board_stress_20261101.zip](../build/flash/software_board_stress_20261101.zip)。

| 文件 | 用途 |
| --- | --- |
| `application.hex` | 写入软件板 Flash `0x380000`，27,974 字节载荷，包含 4 字节小端长度头 |
| `software_board.bin` | 27,970 字节程序本体 |
| `software_board.elf` | RV32IM 可执行文件，入口 `0x1000` |
| `manifest.json`、`firmware_manifest.json` | 烧录地址、文件哈希、编译命令及源码哈希 |
| `validation.json` | 四档像素检查及两板共享源码一致性记录 |

`application.hex` 使用厂商逐字节十六进制格式。此包只包含应用区，使用现有 2026-10-27 软件板 Flash 启动位流；未重新生成硬件位流。应用区包不能直接交给要求完整位流包的 `Engine/scripts/program_starport_flash.py`。

## 验证结果

- 沿用软件板原 WCH GCC12 编译器、RV32IM、`-O2 -flto` 编译设置，编译、链接及导出通过。
- CPU 像素检查扩展至 8/16/24/32 四档，每档使用 32,768 粒子和两个运动相位。每帧核对 371 个独立参考像素、8,640 个行边界保护像素，并检查粒子实际纹理尺寸；全部通过。
- 原有填充、复制、色键、透明混合及其余场景的 CPU 像素检查也通过。
- 与 2026-11-01 V56 整合包中的加速板固件清单核对，共享 Demo 源码及头文件共 10 项哈希一致。
- 应用长度头、程序本体、ELF 初始化段和包内文件哈希经过核对。

主机检查记录：[summary.json](../build/checks/stress_sizes_20261101/summary.json)。

本次按用户要求只生成固件包，**未烧录**，也没有新的双板物理链路、CPU FPS 或断电启动实测。烧入后仍需在实际左右画面上确认四档尺寸和参数切换。

## 重新生成

从仓库根目录执行，打包时使用新的输出目录：

```powershell
$RiscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python SoftwareBoard/scripts/build_firmware.py --cc $RiscvCompiler
python Engine/scripts/package_firmware.py --app software_board
python SoftwareBoard/scripts/package_flash.py --application-only --output SoftwareBoard/build/flash/software_board_stress_20261101
```

必要的主机检查命令：

```powershell
python SoftwareBoard/scripts/check_cpu.py --output SoftwareBoard/build/checks/stress_sizes_20261101
```
