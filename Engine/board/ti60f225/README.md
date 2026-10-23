# Ti60F225板级源工程

2026-10-23 通信配置：只保留一套 ESP32 UART，QSE-39（C3/GPIOL_06）为 FPGA TX，QSE-40（A12/GPIOR_13）为 FPGA RX，3.3V、115200、8N1。解除这两脚原来的慢速/射击外接按键分配，动作继续经串口输入；其余四个方向输入、三个板载按键及动作编号保留。引脚由 `board.json` 的 `uart` 配置生成，不增加第二套串口或切换电路。接线见 [当前通信接线](../../docs/board_bringup.md)。

2026-10-18 当前配置：CPU 250 MHz、核心 200 MHz、DDR 控制器 100 MHz / PHY 400 MHz；HDMI 为 1080p60，148.5 MHz 像素、742.5 MHz 串行时钟。TL0 的 HDMI 参考改为 30 MHz（C=100）；BR0 反馈 C=99，像素 C=20、串行 C=4、phase_setting=2。画布为 960×540。完整接线、第二块板工程及实测记录见 [SoftwareBoard](../../../SoftwareBoard/README.md)。

以下为按日期保留的旧配置，不能当作本次位流的参数。

当前图面采用三缓冲，绘制与呈现分开推进，最多两帧在途。XLR 51,483、RAM 220、DSP 49；核心/CPU 建立余量 +0.108/+0.114 ns，最小保持余量 +0.023 ns。最新匹配硬件为 `results/2026-10-15/triple_buffer/hardware/`，见 [三缓冲实施记录](../../docs/triple_buffer_20261015.md)。

2026-10-15：CPU 为 **250.000 MHz**，Engine、核心 AXI 与外设为 **200.000 MHz**。PLL_TL0 的 VCO 为 3000 MHz，输出 0/1/2/3 分别采用 C=30/80/15/12，提供 DDR 控制器 100 MHz、HDMI 参考 37.5 MHz、图形核心与 CPU 时钟。
PLL_BR0 使用 37.5 MHz 参考、M=N=O=1、反馈 C=99，VCO 为 3712.5 MHz；像素输出 C=50 得到 74.25 MHz，串行器 C=10 得到 371.25 MHz，phase_setting=5 对应 90°。PLL_TR0 的 DDR PHY/校准时钟保持 400 MHz，PLL_BL0 未使用。
三缓冲改造前的配置保留 4096 对象池、48 KiB CPU 本地 RAM、8 KiB 双路指令/数据缓存。在已完成的 CPU 等价改写基础上，本轮进一步重排 DDR 写数据接收条件和场景读地址计算，将核心提升至 230.769 MHz，流水级及传输周期保持不变。布线后核心建立余量 +0.089 ns、CPU +0.121 ns，全设计最小保持余量 +0.008 ns；XLR 50,756、RAM 220、DSP 49。时钟、缓存参数由本目录 `board.json` 管理，经 `scripts/configure_board.py` 和 `scripts/generate_cpu.py --efinity E:/Efinity/2026.1 --install` 生成；两个脚本均需传入 `--efinity E:/Efinity/2026.1`，CPU 等价改写自动保留。该轮匹配硬件与短实板证据见[Engine 与共享总线等价优化](../../docs/core_timing_20261015.md)。此前 CPU 优化见[272.727 MHz 记录](../../docs/cpu_timing_20261015.md)。

2026-09-26：正式入口是Engine根目录的ti60_board_top.xml和同名peri.xml，本目录保留board.json、板级顶层及board_timing.sdc。
九路输入已分配；2026-10-13按照片位置实测SW2后，确认旧N13暂停输入无按键响应，现按官方01_Ti60F225_key_demo改为KEY1=P14/GPIOR_22、KEY2=N14/GPIOR_21。新位流已通过时序检查并下载，空闲输入0，SW3重开、SW2暂停/恢复和SW1技能均经用户观察及按键事件记录确认，最新显示下溢、读取错误0。六路外接按键尚未接线验收。详见docs/board_bringup.md与results/2026-10-13/game_button_recovery/。更新命令为configure_board.py；综合后用prepare_board_constraints.py按实际映射端点生成SDC。
当前连接、固件与调试步骤见[上板说明](../../docs/board_bringup.md)，工具结果见[本轮核验](../../docs/verification_20260926.md)。

以下是2026-09-21生成式工程的历史说明，其待办、文件入口和权限状态不代表当前版本。

新增时序整理命令：先运行源工程生成器，再运行`python -X utf8 scripts/prepare_board_timing.py --efinity E:/Efinity/2026.1`。此命令会运行接口工具并生成独立SDC；未知参数保留为明确待办，不执行综合、布局或下载。详见[当前时序状态](../../docs/board_timing_20260921.md)。

日期：2026-09-21。最新实际检查：Interface Designer生成通过，修正Bank 3A为板端实际1.8 V，并拆开两个PLL复位端口；存在HDMI/DDR相邻引脚警告。完整证据及未完成的时序条件见[五项推进记录](../../docs/followup_20260921.md)。以下生成器自身仍只生成文件。

这里将已有逻辑系统接到原厂DDR接口、硬JTAG、UART/SPI/GPIO和四路TMDS串行器配置。生成器只复制和改写工程源文件，没有启动仿真、综合、布局布线、Interface Designer检查或下载。

在Engine目录运行：

```powershell
python -X utf8 scripts/prepare_board.py
```

输出在`build/board_source/`，入口为`ti60_board_top.xml`，对应接口文件为`ti60_board_top.peri.xml`；`manifest.json`记录来源哈希、实际生成配置和待办。所有工程源路径相对于输出目录，厂商源文件原样复制并保留声明。启动ROM仍为原厂四个RAM符号文件，不是新的游戏固件，也不是已打包的下载镜像。

## 连接与时钟

`ti60_board_top.v`是板级接口包装，复用`ti60_graphics_top`。原逻辑顶层的像素调试输出与状态信号留在内部，不把它们误分配成额外外部引脚。DDR地址接口统一为14位，删除原接口配置中多出的A14/A15；DDR数据/选通信号和校准相移连接沿用原厂参数。外部软JTAG GPIO不再占用引脚，CPU继续使用原来的JTAG_USER1。

四路TMDS保留原示例的10位、半速DDR串行配置和差分资源，分别接独立的OE/RESET包装端口；它们由现有编码器预热状态共同控制。P/N补偿已经由`hdmi_tx.v`完成，包装和接口配置没有再反相。导入HDMI的PLL及四路LVDS节点；按V4硬件供电将Bank 3A设为1.8 V，DDR的3B/4A/4B仍为1.5 V。接口生成已通过，邻近引脚噪声警告保留。

25 MHz直接合成目标74.25 MHz时，不能照搬原HDMI示例的148.75 MHz设置。此次采用两级PLL的精确整数比：

| PLL | 来源 | 参数及输出 |
|---|---|---|
| PLL_TL0 | 原25 MHz | 保持M=4、N=1、O=2、反馈C=27；核心100 MHz不变；新增输出C=80得到33.75 MHz |
| PLL_TR0 | 原25 MHz | 保持原DDR/校准配置 |
| PLL_BR0 | 新33.75 MHz | M=N=O=1、反馈C=88，VCO按公式为2970 MHz；C=40得到74.25 MHz，C=8得到371.25 MHz |

本机Efinity 2026.1的官方帮助`pt/doc/topics/titanium-pll-1.html`给出
`Fout = Fin × M × Cfeedback / (N × Coutput)`；上述分频满足这个算式。串行快钟保持原示例90度相移：输出分频从4变为8后，半VCO周期相移步数由2变为4。源PLL跟随外部低有效复位；HDMI PLL等源PLL锁定才解除复位。像素PLL失锁复位图形系统，不反过来复位提供其参考时钟的源PLL，避免锁定依赖环。

**算式精确不等于PLL已验收。** 尚未做接口工具的VCO/输入范围、全局时钟路由、电压组和串行相位检查；抖动、布线延迟与板端信号仍须后续评估。本文没有用近似像素时钟代替目标时钟。

## 控制器配置

`board.json`列出9个逻辑按键位，每位需要实际的`resource`、`io_standard`和`active_low`。它们目前全部为null，因为没有确认控制器接线。生成器不会猜测引脚、自动分配或把按键绑成常数；输出清单明确标记`SOURCE_PREPARED_INPUTS_PENDING`。

填入完整的9位配置后再次生成，才会得到对应GPIO节点及有效电平掩码。包装层先转换成有效高，再交给原有同步/消抖模块。生成器拒绝重复位、已有资源占用及P/N差分对重叠，但这不能代替器件工具对封装可用性和电压的检查。按键输入未配置内部上拉/下拉，控制器应提供定义清楚的电平；实际需要的偏置必须结合硬件确认。

不要在未指定按键或电气关系时将此工程作为下载版本。缺少接线信息不会阻碍审阅DDR、显示和复位部分的源连接。

## 约束边界

`clocks.sdc`给出25 MHz主时钟和当前固定派生频率，保留时钟之间的数学关系。它只是源约束，不是完整的时序约束：

- DDR校准钟具有运行期相移，DDR/HSIO的IO时序必须从本工程接口配置重新生成；不能复制旧例程的Ti60F100/C4层级和`USER_PERIOD`占位符。
- 串行器快钟在接口内部使用，不能伪造一个无RTL连接的输入端口来掩盖约束问题。
- 多位CDC载荷依赖既有握手/缓冲所有权。应根据后续工具实际保留的层级约束同步器、数据稳定窗口与复位，不添加覆盖整个核心/像素域的宽泛假路径。
- 硬JTAG时钟、异步输入与真实板端延迟仍待补齐。接口自动生成约束与源约束合并时应处理同名时钟，不能简单重复创建。

后续依次需要确认控制器接线、完成接口资源检查/生成、补齐有效时序约束，再由用户允许后进行综合和布局布线。当前没有新的位流、下载包或720p实测数据。
