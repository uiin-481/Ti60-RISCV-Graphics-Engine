# 给接手 AI 的答复：保留 Flash，通过 JTAG 加载新固件

日期：2026-10-25。本文依据当前工作区源码和本机 Efinity 2026.1 工具核对。编写期间没有连接或操作开发板，没有写 Flash，没有生成或下载新位流。

## 结论

你对现有 `load_game_board.py` 为什么失败的判断基本正确，但“因此只能写 Flash，或热替换，或重新综合和布局布线”并不完整。

**请继续遵守只用 JTAG 加载、不写 Flash 的约束。根本处理是把本次 JTAG 配置使用的启动 RAM 内容改成等待加载程序，再按完整流程重新配置 FPGA、加载新固件和资源。** 本机 Efinity 提供官方 **BRAM Initial Content Updater**，可以更新已编译设计的 RAM 初始内容并重新生成位流，无需完整编译。这里是在离线配置文件中选择正确的启动程序，不是在运行中的旧应用上强行跳转。

本机已用该工具的只读 `list` 模式，成功列出当前构建的四个目标 RAM。尚未执行内容更新、位流生成或实板验证，因此不能把此方案写成“已验证上板成功”。

## 先把问题边界说清楚

1. FPGA 配置位流、CPU 应用固件、游戏资源包是三份不同的内容。禁止写 Flash，并不禁止通过 JTAG 临时配置 FPGA；现有加载脚本本身就会先用 `-m jtag` 加载 `.bit`。
2. `flash_boot.c` 会从 Flash `0x00380000` 读取长度和应用，复制到 DDR `0x00001000` 后运行。它只检查长度是否为零或越界，并没有完整固件有效性校验。不能把“能进入旧程序”表述成“旧固件已通过完整校验”。
3. `0xf9000050` 是启动失败循环，也是旧版 JTAG 等待程序的循环地址。当前脚本同时断言 PC 和 MTVEC 等于该地址。正常自启后断言不成立，这说明**脚本的启动前提与当前启动程序不匹配**，并不说明 JTAG 失去暂停 CPU 或写内存的能力。
4. `board_bringup.md` 的“每次更换应用先重新配置 FPGA”仍应遵守；该文件另有“当前 RAM 在等待 JTAG”的历史描述，已经与 `generate_cpu.py` 当前选择 `flash_boot.hex` 的事实不一致，不能据此直接运行旧流程。

## 正确处理启动程序

### 1. 固定与测量基线对应的硬件构建

找到目标基线对应的项目、源文件快照、通过的时序报告及配套的 `.raminfo.pb`、`.place`、`.lbf`。不能仅因为目录叫 `build/board` 就认定它等于 10-23 板上的版本。

在独立工作目录复制所需构建产物，保留原件及哈希。后续只改变启动 RAM 的初始化内容，不改变 CPU 参数、时钟、DDR、显示和帧调度逻辑。

### 2. 使用本机官方 RAM 内容更新工具

实际存在并已核对帮助的程序是：

```text
E:/Efinity/2026.1/bin/efx_bram_edit.exe
```

本机帮助明确支持 `update / read / revert / list`。注意：部分安装文档使用 `efx_bram_update` 名称，应以实际存在的程序及其帮助为准。其 `--output` 实际表示更新后的 **logical bitstream file**，不要把它当成直接可下载的最终 `.bit`。

以下命令已在本地成功执行，只读取构建信息，不访问板卡。命令从 FPGA 仓库根目录运行：

```powershell
$env:EFINITY_HOME = 'E:/Efinity/2026.1'
& E:/Efinity/2026.1/bin/efx_bram_edit.exe `
  --project Engine/ti60_board_top.xml `
  --mem_info Engine/build/board/ti60_board_top.raminfo.pb `
  --place Engine/build/board/ti60_board_top.place `
  --lbf Engine/build/board/work_pnr/ti60_board_top.lbf `
  --family Titanium --mode list --filter '.*ram_symbol.*'
```

列出的逻辑 RAM 为：

```text
graphics/system_core/cpu/system_ramA_logic/ram_symbol0
graphics/system_core/cpu/system_ramA_logic/ram_symbol1
graphics/system_core/cpu/system_ramA_logic/ram_symbol2
graphics/system_core/cpu/system_ramA_logic/ram_symbol3
```

这仅证明当前本地构建可枚举；对选定的基线副本还须执行相同检查。

### 3. 正确转换等待程序，更新四组 RAM

等待程序已有源码 `board/ti60f225/boot_wait.S` 和 Intel HEX 文件 `boot_wait.hex`。它将 MTVEC 设为 `0xf9000050`，随后停在该地址循环。

不能直接把 `boot_wait.hex` 当成任意一组 RAM 的初始化文件。当前生成的 CPU 将片内 RAM 拆成四个 8 位数组，索引范围为 `0..12287`，RTL 分别用 `$readmemb` 加载四份字节通道文件。已有 `boot_wait.hex` 则是包含扩展地址记录的 **Intel HEX**，不是 Verilog `$readmemh` 的逐项数值文件。

应解析 Intel HEX 的记录、地址和校验和，以片内 RAM 基址 `0xf9000000` 还原字节，再按下列规则转换为工具支持的初始化格式：

```text
ram_symbol0[i] = RAM 字节[4*i + 0]
ram_symbol1[i] = RAM 字节[4*i + 1]
ram_symbol2[i] = RAM 字节[4*i + 2]
ram_symbol3[i] = RAM 字节[4*i + 3]
```

以选定构建的实际 RAM 深度为准。保留启动区以外的原始初始化内容；将保留的启动区组织成明确的等待程序镜像，不遗留可误执行的 Flash 启动代码。通过工具为四个逻辑 RAM 分别指定对应文件，更新后重新生成最终 JTAG `.bit`。先核对官方 GUI 的“Update Memory Content → Regenerate Bitstream”或本机实际命令流程，不凭猜测拼接位流生成参数。

用 `read` 模式检查更新后的逻辑内容，至少确认：复位入口指向等待程序；MTVEC 设置为 `0xf9000050`；该地址的指令为 `0x0000006f`（原地循环）。记录全部四组 RAM 的输入与输出校验结果。

不要只替换源码目录里的 `boot_wait.hex` 就下载旧 `.bit`：既有配置文件不会随源码文件改变。也不要直接运行现有 `generate_cpu.py` 期待得到等待程序，它当前硬编码选择 `flash_boot.hex`。

### 4. 保留完整来源记录

更新后的位流哈希必然不同，但这不等于运算逻辑或布局布线发生改变。应明确记录：原始基线位流与构建哈希、四组 RAM 更新前后内容、官方工具版本、最终位流哈希，以及沿用的布局布线和时序报告。

官方文档提醒，该更新工具不会同步修改 `.map.v` 等中间文件。因此现有归档和 `load_game_board.py` 的哈希校验不能直接套用：应建立有完整来源记录的新下载归档，并使加载器校验“原始通过时序的构建 → RAM 内容更新 → 新位流”这一链条。不要删除哈希检查，也不要伪造一次新的综合或布局布线通过记录。

你原先提出的“重新构建等待 JTAG 的位流”在约束内，但尚不能断言必须重跑几十分钟的完整编译。先完成上述官方工具路径的离线核对；如果选定基线缺少必要构建信息，应如实说明缺失，不能冒用当前目录的报告或把未验证的内容更新写成已成功。

## 补齐加载新固件和新资源

在等待程序位流准备并校验完成后，后续上板流程应为：

1. 通过 **JTAG 模式**重新配置完整 FPGA；不使用 `jtag_bridge` 的 Flash 编程流程。
2. 等待 DDR 校准及启动状态稳定，暂停 CPU，确认 PC 和 MTVEC 均为 `0xf9000050`。
3. 加载当前构建的 ELF，逐段读回比较；保留加载器已有的硬件版本、工作区及固件来源检查。
4. 将同一构建的 `starport.spak` 加载至 DDR `0x07000000`，完整读回校验。检查实际包大小及内存分区，不能覆盖 `0x07400000` 起的通信区域或其他已分配内存。
5. **在 ELF 加载之后、启动之前**，根据 ELF 符号找到 `starport_asset_source`，写入 `0x4a544147` 并读回确认。不要使用旧 ELF 的固定符号地址。它是有初始化值的全局变量，提前设置可能被 ELF 加载覆盖。
6. 使用已验证的片内启动序列：将 `start.bin` 写到 `0xf9000fc0` 并读回，沿用 `start_firmware.tcl` 的原始调试启动方式，在正常取指路径执行 `FENCE.I` 后进入 `0x1000`。加载后不再复位 DDR。
7. 确认新固件的启动标识、资源来源及长度、帧数增长和错误计数，再开始测量。串口已在 10-23 改到 QSE-39/40；不要默认板载 USB 串口仍有输出。

资源加载并非需要另造一套约定：`package_firmware.py` 为 `soc_controller` 生成的 `load.gdb` 已包含资源包加载、校验和来源选择；`game_mode.c` 也已有明确的 JTAG 来源分支。真正缺少这些步骤的是当前 `load_game_board.py`。应补齐这一条正式加载链，不能仅加载 ELF 后继续使用 Flash 旧包。

## 对原三条路的答复

| 原提议 | 答复 |
|---|---|
| 写 Flash，测后恢复 | 不符合这次“不写 Flash”的约束。完整备份与恢复并不能使写入行为变成未写入，过去采用过该流程也不代表这次得到授权。 |
| 在旧固件上热替换 | 不采用。仅暂停 CPU 不能证明加速器、显示、DMA 和帧队列已经停止，也未满足换应用前重新配置 FPGA 的约束。 |
| 等待 JTAG 的新位流 | 方向正确。先利用官方 RAM 初始化内容更新能力保留原布局布线，完成离线内容验证和来源记录，再通过 JTAG 重新配置。 |

“按 CRESET 或断电一定不会损坏任何东西”过于绝对。准确说法是：在不写非易失存储的前提下，本次临时位流和 DDR 内容不会被固化；恢复到原有 Flash 启动还取决于正常的板卡配置与启动状态。

## 如何保证测量有意义

为了比较固件改动，应让旧基线固件和新固件都使用同一份等待程序位流、相同 JTAG 加载流程和相同测量条件，各自加载与其匹配的资源包。每轮均从重新配置 FPGA 开始。

如果只测新固件，再直接和 10-23 的 Flash 自启数字相减，应注明启动方式、资源和运行条件的差异，不能宣称差值完全来自代码优化。若目标是只比较代码优化，资源也应保持一致；若新版本同时换资源，则结论只能对应整版变化。

本次结果可以证明相应 JTAG 启动条件下的运行或性能；不能替代 Flash 自动启动、真实断电启动、HDMI 目视或长期运行验收。

## 核对依据

- `scripts/load_game_board.py`：先 JTAG 配置 FPGA、等待点断言、ELF 读回及片内启动流程。
- `board/ti60f225/flash_boot.S`、`flash_boot.c`：Flash 自启入口与失败循环。
- `board/ti60f225/boot_wait.S`、`boot_wait.hex`：已有等待程序及其文件格式。
- `scripts/generate_cpu.py`、`vendor/cpu/EfxSapphireSoc.v`：当前启动镜像选择、四组 RAM 的结构与初始化方式。
- `scripts/package_firmware.py`、`software/include/starport_board.h`、`software/apps/soc_controller/game_mode.c`：已有 JTAG 资源加载约定。
- `docs/board_bringup.md`：换应用前重新配置要求、历史描述及 UART 接线更新。
- 本机官方文档 `E:/Efinity/2026.1/doc/topics/efn-bram-updater.html`、`efx-bram-procedure.html`、`efx-bram-updater-cli-1.html`：无需完整编译的 RAM 初始化内容更新、重新生成位流及中间文件不同步限制。
- 本机 `efx_bram_edit.exe --help` 和上述 `--mode list` 成功输出：程序名称、参数含义及当前构建可枚举的四组逻辑 RAM。
