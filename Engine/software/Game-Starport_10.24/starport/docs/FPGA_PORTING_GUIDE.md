# 《星港清剿》V8E — Efinix Ti60F225I3 / RISC-V 移植建议

## 0. 真实状态（请先看）

此文档是**面向 Ti60F225I3 / RISC-V 目标的工程计划**，不是已测通的 FPGA 支持证明。现有 Windows PC 能运行的部分是 `platform/pc/win32_main.c`；`platform/riscv` 目前仅为预留适配边界。没有板级启动文件、DDR/显示驱动、可烧录 ELF/bitstream 或已验收的 Efinix 工程。项目中的 `include/sp/hw_protocol.h` 是提议中的 ABI，不是硬件已实现的寄存器地图。

**必须从队友真实使用的 Efinity 工程、Sapphire SoC 配置与官方生成 BSP 获取** CPU 类型/ABI、存储映射、内存大小、时钟频率、IRQ 编号、DMA 通道、中断/缓存规则、视频输出时序、引脚约束等。不能直接把示例寄存器 offset 当作绝对地址。

## 1. 优先策略：RISC-V 跑游戏，FPGA 做显示 / BitBlt

- RISC-V：`src/core/game.c` / `src/core/demo_console.c` 负责 60Hz 固定步进、输入、AI、碰撞、三阶段 Boss、擦弹和状态更新；`src/view/game_view.c` / `camera.c` 产生 `sp_render_command`。
- 第 1 阶段用纯 CPU 软件渲染 `src/render/sw_renderer.c`，输出 RGB565 帧，尽快建立画面与逻辑基线。
- 第 2 阶段将 FILL/COPY/KEY/ALPHA 四种绘图指令转为硬件 DMA/BitBlt；CPU 只构造命令队列，FPGA 绘制 framebuffer；视频扫描模块读取双缓冲之一。
- 不建议第一阶段就用 RTL 重写游戏逻辑，也不建议在 FPGA 上运行 Python/Pillow。贴图在主机上预转成 RGB565，放 Flash 或外部内存。

## 2. 现成接口 / 不应破坏的契约

| 文件 | 建议用途 |
|---|---|
| `include/sp/game.h` | 游戏输入/状态的可移植 C 接口 |
| `include/sp/game_view.h` | 世界摄像机 + 渲染命令生成 |
| `include/sp/render.h` | RGB565 framebuffer、色键/Alpha/Copy/Fill 的软件语义基准 |
| `include/sp/platform.h` | 输入、时间、backbuffer 生命周期、DMA 地址翻译、cache 操作 |
| `include/sp/backend.h` | submit/poll/wait/quiesce fence 与错误恢复模型 |
| `include/sp/hw_protocol.h` | 64 字节描述符、16 字节宽数据通路等 **建议协议**；需与 RTL 联合冻结版本 |

硬件加速单元至少支持 FILL/COPY/KEY 及 Alpha（如资源不足，先实现前三种并评估画面差异），需要明确 bit-exact 的 RGB565/色键/混合舍入规则与源裁剪。所有纹理都是可编辑 PNG + 已生成 RGB565 C 数组。`platform/pc/*.h` 的 C 数组只是一种封装，不等于板级地址映射已存在。

## 3. DDR / framebuffer 的预算起点

按工程桌面渲染目标 **640×480 RGB565** 估算：单张 framebuffer 为 640×480×2 = **614,400 字节（约 600 KiB）**；双缓冲 **1,228,800 字节（约 1.17 MiB）**；三缓冲 **1,843,200 字节（约 1.76 MiB）**。**1024×768 地图 RGB565** 全量展开约 **1,572,864 字节（1.5 MiB）**。以上只计算像素缓冲，不含指令队列、贴图、栈、堆和 CPU/BSP 开销。

若目标 FPGA 板没有足够可用 DDR，先确认实际片上/外部 RAM；考虑只读贴图压缩/分块、背景裁剪、减少缓冲和逐行合成。**不能根据 FPGA 型号直接推断可用板载 DDR 容量。**

## 4. 必须做的板级带宽和刷新验证

- 先完成 UART 日志、准确的 60Hz 单调定时、GPIO/USB/UART 按键、DDR 自检（随机模式 + 大块读写）、cache clean/invalidate、显示扫描彩条。
- 确定物理接口 HDMI/LCD/VGA、像素时钟、帧消隐时序、视频桥芯片等，以 **最终 PCB 和 Efinity 工程** 为准。
- 60Hz 输出的 framebuffer 扫描**仅显示读取量**为 614,400×60 ≈ **36.9 MB/s**（不含像素时序消隐、命令 DMA、纹理读取、目标 read-modify-write、CPU 和总线开销）。实际峰值带宽会更高。
- 指令硬件要测每帧 command count、有效绘制像素、DDR read/write、峰值及 P99 帧时间。高密度 Boss 弹幕和横纵激光是压力测试重点。

## 5. 带缓存的 DMA / 双缓冲安全规范

1. 为 framebuffer、贴图与命令描述符分配 DMA 可见地址；**CPU 虚拟指针 != 32 位物理总线地址**。
2. DMA 读前 clean CPU cache；DMA 写完后再 invalidate CPU 的目标 cache 行，并处理缓存行对齐与伪共享。`volatile` **不是**缓存同步。
3. `submit` 成功意味着命令队列/源纹理/backbuffer 在 fence 完成前保持有效且不能覆盖。
4. 命令错误/超时后必须 `quiesce` 确认写事务停止，不能仅看到 `BUSY=0` 就复用 framebuffer。
5. 显示 scanout 正在读取的 front buffer 不允许 CPU/加速器覆写；present 必须在垂直同步安全点发生。
6. 先在 CPU 软件渲染与 FPGA BitBlt 上对比每帧 RGB565 的逐像素输出哈希，再开启异步命令流水。

## 6. 阶段划分与验收门槛

| 阶段 | 负责角色 | 交付/验收 |
|---|---|---|
| P0：BSP/时钟/内存 | SoC 同学 | 能启停 RISC-V、UART 日志、定时/DDR 自检、显示彩条 |
| P1：软件基线 | C 同学 | 游戏核心在目标 RISC-V 编译并执行固定 Tick，不依赖 Win32；能画静态场景 |
| P2：完整软件画面 | 显示同学 | RGB565 画面及双缓冲，地图、玩家/Boss、特效与 UI 无裁切 |
| P3：FPGA 绘图引擎 | RTL 同学 | FILL→COPY→KEY→ALPHA 分级实现并通过像素金样比对 |
| P4：压力/回归 | 联调全员 | Boss 终局、Shift 闪现、上下左右激光、擦弹、地图边界；60Hz 帧预算与掉帧统计 |
| P5：发布 | 全体 | 可复现 Efinity 工程、约束、固件/素材编排、启动流程、性能日志 |

建议先编译 `sp_game`、`sp_game_view`、`sp_render` 静态库（C11），避免把 Windows `WinMain`/GDI 和 `platform/pc/*.h` 的地址前提原样搬到 BSP。构建工具链、链接脚本、启动代码应由目标 SoC BSP 提供。

## 7. 第一周建议分工

- **成员 A（板级/BSP）**：核实 Efinity、Sapphire 配置、启动地址、实际 RAM/DDR、UART/定时器、GPIO。
- **成员 B（游戏 C）**：把 `WinMain` 分解为独立 `main` 循环，固定 Tick + input packet；记录 3 个确定性游戏快照 hash。
- **成员 C（渲染/RTL）**：阅读 `render.h`、`hw_protocol.h`；先在仿真中对 RGB565 FILL/COPY/KEY 建立与 `sw_renderer` 的差分测试。
- **成员 D（资源/显示）**：生成纹理内存布局清单（offset/size/stride/hash），验证双缓冲与视频模式。

## 8. 风险 / 禁止假设

- FPS 与性能：Linux CTest 通过不代表目标 SoC 达到 60 FPS。
- FPGA 物理引脚与引脚时钟：尚未验证；**不可按名称猜引脚**。
- 新贴图目录只有运行 PNG + RGB565 头文件，不保证板上直接 DMA 可访问。
- 命令协议只是一份**草案**，RTL 合并前先商定版本号与兼容策略。
- 需要确认所有美术资源在队伍与 GitHub 上的分享权利，并决定公开/私有仓库。

## 9. V8F 无限地图资源 / 64 位偏移注意事项

- PC 默认启用无限地图，`sp_game_config.infinite_map=1`。早期测试与低内存板级对照仍可设为 0。
- 无限地图不是分配连续超大 RAM；屏幕上使用 512×512 的 floor tile 重复拷贝，偶尔叠加 160×160 的 6 种场景 prefab。纹理固化在 `infinite_map_art.h`，约 812 KiB 原始 RGB565 数据（地板 512 KiB + 图集 300 KiB），具体应放在 Flash/DDR，或按 FPGA 可用存储资源进一步分割。
- 局部世界仍是 Q16.16，而世界原点 `map_origin_x/y` 是 int64_t：256px 重基准处理应与 camera translation 同步，DMA 实际坐标仍用局部 int32 像素。
- 新的绘图命令较多但通常低于 100 条背景命令/帧；建议优先硬件加速重复 COPY，勿在 FPGA 上维护全图展开。
- 随机场景采用 `(chunk_x,chunk_y, seed)` 的纯函数哈希，同一坐标可再次生成相同图像；无需存盘。
- 当前设施是地面装饰，无物理障碍碰撞；后续要添加遮挡/寻路时必须单独设计精灵层次和敌人绕障。
