# 版本演进与历史性能（截至 2026-10-18）

以下按原始记录保留各阶段的设计变更和性能结果；其中“当前”“最新”均指相应记录日期。现行配置以根目录 README 为准。构建产物路径用于定位对应版本的实验归档。

# Ti60二维图形加速系统

当前板端入口为 `soc_controller`：Demo 与游戏使用同一固件，网页选择控制页可切换 HDMI 画面。显示接口为 v8，新画面绘制完成后，画面、显示高度和 HDMI 状态在帧间一起切换；软件板按状态自动拼接或放大。见 [切换重影修正记录](../../SoftwareBoard/docs/atomic_switch_20261018.md)。下列旧版构建与实测按日期保留。

2026-10-18 网页上位机已合并：双击 [统一控制台启动入口](../web/controller/启动控制台.cmd)，在同一浅色页面切换“渲染Demo”和“像素游戏”，共用一次串口连接。使用说明见 [统一网页控制台](../docs/xbox_serial_control.md)。

2026-10-18 当前方案：基础与粒子 Demo 每板原生绘制 **960×1080**，由软件板左右拼满屏幕；游戏维持 **960×540 → 1920×1080**。纯 CPU 绘图算法未优化。最新硬件、固件、实测与资源见 [原生分辨率试验](../../SoftwareBoard/docs/native1080_20261018.md)。

2026-10-18 复核：敌人生成与活动边界已跟随 960×540 画布，空间索引从 984 格缩至 558 格，游戏静态内存减少 1,704 字节。新固件已上板，纯 CPU 渲染器和显示 RTL 未改动。检查结果与性能比较限制见 [复核记录](../../SoftwareBoard/docs/review_20261018.md)。

2026-10-18 首次双板实现采用 **960×540 渲染、1080p60 HDMI 输出**，现已由上面的全屏方案更新。新建 [SoftwareBoard](../../SoftwareBoard/README.md)，负责纯 CPU Demo 渲染、左右拼接和像素风游戏 2 倍放大。CPU 250 MHz、核心 200 MHz 保持不变。当前入口为 `soc_bitblt_demo` / `soc_survivor`；首次实板证据见 [历史验证记录](../../SoftwareBoard/docs/validation.md)。下列按日期保留的 FPS 和资源是对应历史版本的测量。

2026-10-17 自动攻击：当前 `soc_survivor` 的近战、远程和冲击波已全部按冷却自动释放；远程自动选敌，近战与冲击波沿角色朝向，无需 LT / RT / X。网页和 HDMI 操作提示已同步。慢帧保留攻击时点与冷却余量，暂停期间不补发。实现与板端检查见[自动攻击记录](../results/2026-10-17/auto_attack/report.md)。

2026-10-17最新：按用户接受的轨迹变化，将敌人避让改为两侧切向候选、32px空间网格和整段扫掠检查，并根据失败缓存是否有效选择首段长度。相同1952人起点的实际时间移动战斗实板测试为 **12.6→31.3 FPS**，CPU逻辑 **73.334→26.598 ms**；测量末尾实际人数1947→1822，因此不是严格同工作量加速比。真实静止场景为52.0 FPS，密集战斗仍未达到60 FPS。RTL、时钟和FPGA资源不变，BSS减少11,480字节。实现、被淘汰方案、功能边界和原始记录见[避让优化报告](../results/2026-10-17/steering_sampling/report.md)。

2026-10-17：完成当前 soc_survivor 的可变时长接口迁移，并通过减少空对象槽扫描改善实际帧率。4096目标、实际925/752敌人的同输入短测为 **39.5→53.8 / 41.6→60.0 FPS**，CPU耗时下降30.8%/44.7%；状态哈希一致。低负载均维持60 FPS，但其中一组CPU耗时有所增加。RTL、时钟及资源不变；不是4096实体稳态60 FPS。回退实验、时序核验和证据见 [本轮优化报告](../results/2026-10-17/system_optimization/report.md)。

2026-10-16：新增 **Xbox 本机网页串口控制**（现统一从 `web/controller/启动控制台.cmd` 启动）。当时 COM14 的真实串口移动、组合键、暂停、技能和重开检查通过，实体手柄经网页的完整控制及新增 CPU 耗时尚未验收。该旧游戏记录见 `results/2026-10-16/xbox_serial/board_check_final/summary.json`。

2026-10-15 的 720p 基线采用 **三缓冲、绘制与显示独立推进、按顺序显示、最多两帧在途**。上一帧等待显示时即可绘制下一帧，第三张 720p 图面增加约 **1.76 MiB 外部 DDR**。短栅格联合仿真在 1.2 倍刷新周期的绘制耗时下达到折算 **50 FPS**；这不代表实板游戏容量。当时硬件 XLR **51,483**、RAM **220**、DSP **49**，时序及短游戏检查通过。见 [实施记录](../docs/triple_buffer_20261015.md)。

正式整机工程：**ti60_board_top.xml**。在Efinity 2026.1.132.4.5中打开此文件。
工程根目录是本README所在的Engine目录。它直接引用唯一自有源码，不引用build内的副本。

CPU 运行于 **250.000 MHz**，图形引擎、核心 AXI 与外设运行于 **200.000 MHz**。DDR 控制器为 100 MHz、PHY 为 400 MHz，当前视频为 148.5 MHz 像素时钟的 1080p60；加速板扫描 Demo 的原生 960×1080 或游戏的 960×540 图面，软件板拼接 Demo 并放大游戏。
三缓冲改造前的一轮等价改写 DDR 写数据接收条件和场景读地址计算，保持原有队列、背压、流水级和执行周期，将 Engine 从 214.286 MHz 统一提升至 **230.769 MHz（约 +7.69%）**。CPU 核心与缓存逻辑不变，软件计时、按键消抖、复位计数和 UART 分频按新核心频率同步。布线后核心建立余量 **+0.089 ns**、CPU **+0.121 ns**，全设计最小保持余量 **+0.008 ns**；XLR **50,756**（比上一版少 160）、RAM **220/256 块**、DSP **49 个**。详见 [Engine 与共享总线等价优化](../docs/core_timing_20261015.md)；该轮匹配硬件为 `results/2026-10-15/core_timing/hardware/`。本轮未重跑性能矩阵或测量新 FPS 极限。

上一轮 CPU 从 250 MHz 提升到 272.727 MHz，集中改写了地址译码、乘法高位、整数加减法和取指增量控制；当时核心频率为 214.286 MHz。记录见 [CPU 等价结构优化与 272.727 MHz 上板](../docs/cpu_timing_20261015.md)。

正式游戏已默认对四种敌方弹幕开启 **硬件 Alpha＋颜色键**，Alpha 为 128/255；两个场景槽读回确认通过，固定 **4000 个在场粒子**的无敌游戏正在运行，离屏或消失后自动补齐。无需测试注入开关。最新加载及短运行记录见 [4000 粒子游戏状态](../results/2026-10-15/game_4000/game_running_summary.json)。

此前 250 MHz 版将暂停条件改为并行计算，8192 种控制组合等价检查通过；相比 230.769 MHz、8 KiB 双路缓存版，2048 对象的 CPU 并行导出与构表从 **5.922 ms 降至 5.424 ms**，48 条输出一致。这些属于旧版测量，见 [CPU 控制路径与 250 MHz 上板](../docs/cpu_control_20261015.md)；更早的缓存优化见 [历史记录](../docs/cpu_cache_20261015.md)。

对象池保持 **4096**，CPU 本地 RAM 为 **48 KiB**，其中构表工作区为 44 KiB。缓存优化之前的扩容基线为 XLR **49,985**、RAM **208 块**、DSP **49 个**，通过布线后时序和上板读回。该基线的 [粒子极限测量](../results/2026-10-15/particle_limit/summary.json) 使用颜色键、未启用弹幕 Alpha，不能作为当前 Alpha＋Color Key 的承载量结论；其历史匹配位流位于 `hardware_jtag/`，加载记录为 `game_load_v2/`。

2026-10-15 的 2048 对象优化基线通过时序及短实板检查：XLR **50,004**、RAM **188 块**、DSP **49 个**。2048 对象的 CPU 导出与构表从 6.14 ms 降到 4.74 ms，并行渲染时从 7.86 ms 降到 6.75 ms；48 条场景状态与输出哈希一致。这不是游戏呈现 FPS。该基线已完成 **2000% 密度、无敌交互游戏**短检查，未跑长测。详见[CPU、本地工作区与资源优化](../docs/cpu_pipeline_20261015.md)。此前 200 MHz 版见[结构优化记录](../docs/structure_resources_20261015.md)与[200 MHz 重构记录](../results/2026-10-14/core_200mhz/README.md)；下方数字仍属于各自注明的历史版本。

2026-10-13：当前交互游戏默认开启永久无敌和加密弹幕。保持720p与现有时钟，按实际呈现时间测量60帧边界；参数、实板数据与加载入口见[游戏弹幕密度实测](../docs/game_density_limit.md)。

2026-10-14：完成命令队列存储、四组瓦片存储和 DDR 复位释放重构，并加入不依赖 CPU 的启动状态读取。新版通过 RTL 检查、整板时序、实板启动与固件读回；同一 ELF 的六个 720p 固定场景连续渲染由约 80–127 FPS 提升到 103–202 FPS，逐场景提升 1.29–1.66 倍。游戏的 CPU 场景构建仍限制高负载呈现帧率，不能把渲染吞吐等同于显示帧率。数据和证据边界见[本轮优化记录](../results/2026-10-14/architecture_optimization/README.md)，复现方法见[启动与连续渲染测试](../docs/startup_and_native_throughput.md)。

2026-10-14 后续：完成冻结状态的 CPU／DDR 并发对照，并在构表中复用同帧已通过的素材校验。2048 对象并发场景生产由 9.26 ms 降到 8.64 ms；1800% 游戏短窗口的构表耗时下降，但呈现帧率尚未改善。最终 720p、64 对象 CPU／FPGA 对照得到 11.48／184.84 render FPS，约 16.10 倍，屏幕呈现为 10／60 FPS。长测与耗时联合仿真已按用户要求取消，实体按键、HDMI 目视及断电冷启动待用户到板旁验收。见[CPU 后续优化与实板对照](../results/2026-10-14/cpu_scene_followup/README.md)。

2026-10-14 帧交接重构完成：游戏与 CPU／FPGA 对照已接入两槽硬件帧接口，硬件自动完成绘制、发布、换帧确认及下一帧启动。短检查、最终时序和上板回读通过。Alpha＋颜色键、1800% 发射密度的短窗口呈现为 59.70 FPS（基线 57.23，游戏阶段不同，仍有 5 次错过刷新）；固定 64 实例对照得到 CPU／FPGA 11.47／187.31 render FPS，约 16.32 倍。最后一帧 921600 像素一致。已恢复 1000% 无敌交互游戏并开启 Alpha＋颜色键，未运行长测。结果与剩余 CPU 瓶颈见[帧交接推进记录](../results/2026-10-14/frame_handoff/README.md)。

## 文件归属

| 位置 | 用途 |
|---|---|
| ti60_board_top.xml | 正式加速板整机入口 |
| Engine.v、rtl/ | 自有绘图核心、总线、显示和系统RTL |
| ti60_board_top.peri.xml | 正式工程唯一接口XML |
| board/ti60f225/ | 板级顶层、引脚配置和时序SDC |
| vendor/ | 厂商CPU、DDR、HDMI依赖及来源清单 |
| software/ | C驱动、游戏和应用程序 |
| sim/、tests/、tools/ | 测试台、软件检查和参考数据工具 |
| scripts/ | 构建与验证入口 |
| build/ | 可重新生成的输出和历史验证产物 |
| results/ | 保留的历史结果，不代表当前版本验收 |
| Engine.xml | 绘图核心专项工程，不是整机入口 |

根目录四个 EfxSapphireSoc*.bin 是 CPU 启动 RAM 初始化文件，由 generate_cpu.py 生成；游戏 ELF 通过 JTAG 加载到 DDR。
日常编辑原始RTL即可，无须同步源码副本。不要编辑build下的历史源码快照。

## 打开与构建

关闭旧的board_current工程，通过File/Open打开根目录ti60_board_top.xml。
原先build/board_current、build/system_source等入口保留为历史产物，不再用于日常开发。

为将输出统一放入build/board，在本目录按以下顺序构建：

```powershell
# 仅在board.json改变后先重新生成并审查接口配置
# python -X utf8 scripts/configure_board.py --efinity E:/Efinity/2026.1
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow interface
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow map
python -X utf8 scripts/prepare_board_constraints.py
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pnr
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pgm
```

位流生成要求当前源码与约束的布局后建立/保持时间全部通过；工具返回0而时序为负时，构建脚本仍判失败。
IDE直接运行流程可能按软件默认规则生成outflow；统一输出时使用上述脚本。

## 仿真和软件

核心测试入口：scripts/run_checks.py；场景：scripts/simulate_scene.py。
CPU系统测试：scripts/simulate_soc.py，需要先通过scripts/build_platform_software.py构建对应固件。
已有仿真与软件工具仍依赖上级Ti60F225_DemoBoard_v4资料包，以及ModelSim和RISC-V编译器。
完整系统仿真使用CPU仿真模型和行为内存，不直接仿真板级引脚工程。
真实CPU交互游戏与软硬件对照使用 `scripts/simulate_application.py --app soc_game_live` 或 `--app soc_render_benchmark`。
这两个入口先构建同名应用的 `--simulation` 固件；生产固件与仿真固件分目录存放。
各专项入口见[入口说明](../docs/project_entries.md)。

## 历史验收状态（当前结果见文首）

2026-09-30完成索引/描述复用、双行读取绘制流水、连续写回打包，并将游戏池扩至2048。当前结果与边界见[吞吐优化记录](../docs/throughput_optimization_20260930.md)；最新交付包为`build/delivery/Ti60_optimized_delivery_20260930.zip`。此前无板报告和封存包保留为该轮优化前的历史记录。

2026-09-30重新执行CPU应用仿真及功能回归，新增16配置/576帧压力回放，进行独立无缓存重建和全文件封存。
当前证据见[无板交付](../docs/no_board_delivery_20260930.md)，完整命令见[复现步骤](../docs/reproduce_no_board.md)。
最终状态由 `scripts/verify_delivery.py` 生成；ZIP内校验用 `scripts/verify_package.py`。
该历史阶段尚无开发板；当时的[物理验收模板](../docs/board_acceptance_template.md)保留原始状态，当前实板证据见上方 2026-10-14 记录。

2026-09-26 的工作覆盖九路输入配置、整板构建、真实CPU交互仿真、固件加载包以及纯软件/FPGA渲染对照。
该阶段结果和限制见[2026-09-26记录](../docs/verification_20260926.md)，接线与加载见[上板说明](../docs/board_bringup.md)，测速定义见[渲染对照](../docs/render_benchmark.md)。
该历史阶段的仿真 FPS 和工具时序通过不能替代当前的 720p 实板测量。
画面由CPU软件或FPGA引擎写入DDR后台帧，显示控制器在换帧点切换后，经DDR扫描、RGB565展开、TMDS编码和板级串行器送到HDMI接口。

修改board.json后运行configure_board.py并传入--efinity；接口改变后重新生成并审查SDC。
旧prepare_board.py/prepare_board_timing.py仅生成历史形式的快照，不更新根目录正式工程。

历史阶段说明与证据链接保留在[历史记录](../docs/project_history_20260923.md)，其中current等名称仅对应当时阶段。
