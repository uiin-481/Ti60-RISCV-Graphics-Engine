# Flash 自动启动

加速板的 FPGA 位流和 `soc_controller` 固件分别存放在板载 Flash。上电后，FPGA 从地址 0 配置；DDR 校准完成后，片内启动程序从 Flash 读取固件到 DDR 的 `0x1000`，同步指令缓存并进入统一固件。启动模式沿用现有固件默认值：游戏；网页控制台仍可切换 Demo 和游戏。

| Flash 地址 | 内容 |
| --- | --- |
| `0x000000` | Efinity 生成的 `ti60_board_top.hex` |
| `0x380000` | 4 字节小端固件长度，随后是 `soc_controller.bin` |
| `0x400000` | `starport_assets.hex`，共享 RGB565 压缩资源包 |

Starport 固件启动后校验资源包并解压到 DDR，不依赖电脑传送素材。应用镜像的 Flash 区间不得越过 `0x400000`。

启动程序使用现有 SPI 接线和片内 RAM，不增加硬件模块或帧缓冲。启动代码位于 `board/ti60f225/flash_boot.S`、`flash_boot.c` 和 `flash_boot.ld`。长度必须在应用 DDR 区域范围内；无有效固件时停在启动错误位置，不执行 Flash 空白数据。

## 重新构建

在 Engine 根目录运行，编译器路径替换为本机实际路径：

```powershell
python -X utf8 scripts/build_platform_software.py --app soc_controller --cc "<RISC-V GCC 路径>"
python -X utf8 scripts/package_firmware.py --app soc_controller
python -X utf8 scripts/build_flash_boot.py --cc "<RISC-V GCC 路径>"
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow map
python -X utf8 scripts/prepare_board_constraints.py
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pnr
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pgm
python -X utf8 scripts/package_flash.py
```

打包脚本核对当前源码、时序、位流、启动程序和固件哈希，并检查原始 BIN 覆盖所有 ELF 初始化段。输出位于 `build/flash/soc_controller/`，`manifest.json` 给出三份镜像的地址、长度及哈希。

## 固化与验收

按板卡官方流程，在 Efinity Programmer 中选择 **SPI Active using JTAG Bridge**，使用随软件提供、对应器件 ID `0x10660A79` 的 Titanium 桥接位流。先备份将被覆盖的区域，再分别烧录 `ti60_board_top.hex` 到地址 0、`application.hex` 到地址 `0x380000`、`starport_assets.hex` 到 `0x400000`，并启用读回校验。

烧录和读回成功后，断电再上电。验收时不通过 JTAG 写入位流、ELF 或启动跳转，只读取串口输出和运行状态，确认板卡自行进入固件。烧录校验通过与断电重启通过分别记录；屏幕画面仍需实际观察。

旧的 SRAM/DDR 调试加载记录对应原先等待 JTAG 的启动程序，不能作为本版自动启动证据。

## 显示读取

扫描器按整行读取 DDR，仅在 4 KiB 边界拆分请求，减少短突发反复跨时钟交接所占用的时间。返回数据通过 16 项异步 FIFO 流向像素时钟域，接收与消费同时进行，不等待整个突发收完再复制。二进制指针在本时钟域使用，Gray 指针经两级同步后用于判空、判满；第一同步级的传输延时受较快时钟的一个周期约束。现有三帧缓冲和时钟频率保持原值。

显示紧急请求的优先级同时约束地址提交和返回服务。显示读事务与排在它前面、已准备接收响应的旧读事务优先完成，随后才向 DDR 提交新写地址；已经受理的写数据和写响应持续排空，已断言的写地址保持到握手。队首旧读尚未准备接收响应时，写通路继续前进，避免阻断它可能依赖的写操作。扫描器自身的读响应不依赖写操作。

AXI 写响应返回后，物理 DDR 命令仍可能留在时钟桥中。原厂桥接的 256 项命令队列会积压已确认的写入；此时仅在外层暂停新写，显示读仍须等待之前的队列排空。正式工程采用 `rtl/bus/lb2_axi_clk.v`，将命令队列限定为一组 Engine 最大写突发的 16 拍，写数据和读返回队列保留 256 拍容量。命令按原顺序执行，后续读取不会越过尚未完成的写入。

`scripts/simulate_scanout_line.py` 将生产扫描器接到生产跨时钟读取模块，检查 960 / 2048 像素宽度、4 KiB 分段、最长 256 拍和行缓冲实际数据；延迟回归比较整行读取和原先的 16 拍读取。`scripts/simulate_display_cdc.py` 另行检查背压、错误响应、两种时钟比及在途复位。仿真通过仍需当前源码的布局布线时序和实板运行验证。

`scripts/simulate_display_service.py` 在持续短写和写排空优先的合法内存响应时序下复现原仲裁的读饥饿，检查当前仲裁完整返回 120 拍并恢复写入；旧读写依赖、写地址背压及公平性由 `scripts/simulate_shared_axi.py` 检查。

`scripts/simulate_ddr_bridge.py` 使用真实原厂 AXI 前端对照两种命令队列，并检查独立时钟、队列满、数据顺序和单侧复位。后端写接收间隔为 40 / 160 ns、读接收间隔为 10 ns 的有序模型中，48 拍读请求的等待由 10.87 / 41.59 μs 缩短为 1.31 / 3.35 μs；这些数值用于验证排队机制，不代表物理 DDR 的固定访问延时。当前板频率下的跨时钟回归入口为 `scripts/simulate_ddr_async.py`。

## 2026-10-21 最终实板结果

正式位流镜像为 940,115 字节，应用镜像为 54,662 字节（含 4 字节长度字段），分别烧录到上述两个地址，全范围读回校验通过。打包输入、输出及烧录记录的哈希一致；正式布局布线的最小建立 / 保持余量为 **+0.069 / +0.026 ns**，频率及约束未放宽。

用户对该最终版本断电再上电，确认自动进入游戏。之后仅通过调试接口读取配置状态和游戏运行状态，未向 FPGA 或 DDR 加载程序、未设置启动跳转；两次快照确认帧数增长，显示下溢、读取错误和固件错误为 0。烧录后的五场景各 32 个测量呈现帧均为 60.0 FPS、无重复帧和错误，24 个 DDR 像素抽查全部通过。

最终证据索引为 `build/flash_20261021/summary.json`，状态为 `FLASH_AUTOSTART_VERIFIED`；详细场景数据及验证范围见 [当前验证状态](current_validation.md)。本次验收覆盖单加速板短测和真实断电启动。
