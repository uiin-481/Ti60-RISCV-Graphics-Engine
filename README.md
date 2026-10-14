# Ti60二维图形加速系统

正式整机工程：**ti60_board_top.xml**。在Efinity 2026.1.132.4.5中打开此文件。
工程根目录是本README所在的Engine目录。它直接引用唯一自有源码，不引用build内的副本。

CPU 与图形引擎的共用核心时钟为约 **158.824 MHz**。DDR 控制器保持 100 MHz、PHY 保持 400 MHz，视频保持 720p60。
本轮修改、时序和仿真结果见[频率优化记录](docs/frequency_optimization_20260930.md)。历史验证文件不能代替本轮源码的验证。

2026-10-13：当前交互游戏默认开启永久无敌和加密弹幕。保持720p与现有时钟，按实际呈现时间测量60帧边界；参数、实板数据与加载入口见[游戏弹幕密度实测](docs/game_density_limit.md)。

2026-10-14：完成命令队列存储、四组瓦片存储和 DDR 复位释放重构，并加入不依赖 CPU 的启动状态读取。新版通过 RTL 检查、整板时序、实板启动与固件读回；同一 ELF 的六个 720p 固定场景连续渲染由约 80–127 FPS 提升到 103–202 FPS，逐场景提升 1.29–1.66 倍。游戏的 CPU 场景构建仍限制高负载呈现帧率，不能把渲染吞吐等同于显示帧率。数据和证据边界见[本轮优化记录](results/2026-10-14/architecture_optimization/README.md)，复现方法见[启动与连续渲染测试](docs/startup_and_native_throughput.md)。

2026-10-14 后续：完成冻结状态的 CPU／DDR 并发对照，并在构表中复用同帧已通过的素材校验。2048 对象并发场景生产由 9.26 ms 降到 8.64 ms；1800% 游戏短窗口的构表耗时下降，但呈现帧率尚未改善。最终 720p、64 对象 CPU／FPGA 对照得到 11.48／184.84 render FPS，约 16.10 倍，屏幕呈现为 10／60 FPS。长测与耗时联合仿真已按用户要求取消，实体按键、HDMI 目视及断电冷启动待用户到板旁验收。见[CPU 后续优化与实板对照](results/2026-10-14/cpu_scene_followup/README.md)。

2026-10-14 帧交接重构完成：游戏与 CPU／FPGA 对照已接入两槽硬件帧接口，硬件自动完成绘制、发布、换帧确认及下一帧启动。短检查、最终时序和上板回读通过。Alpha＋颜色键、1800% 发射密度的短窗口呈现为 59.70 FPS（基线 57.23，游戏阶段不同，仍有 5 次错过刷新）；固定 64 实例对照得到 CPU／FPGA 11.47／187.31 render FPS，约 16.32 倍。最后一帧 921600 像素一致。已恢复 1000% 无敌交互游戏并开启 Alpha＋颜色键，未运行长测。结果与剩余 CPU 瓶颈见[帧交接推进记录](results/2026-10-14/frame_handoff/README.md)。

## 文件归属

| 位置 | 用途 |
|---|---|
| ti60_board_top.xml | 正式整机入口，40个设计文件 |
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

根目录四个EfxSapphireSoc*.bin是厂商启动ROM输入，其位置由CPU网表相对引用决定。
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
各专项入口见[入口说明](docs/project_entries.md)。

## 当前验收状态

2026-09-30完成索引/描述复用、双行读取绘制流水、连续写回打包，并将游戏池扩至2048。当前结果与边界见[吞吐优化记录](docs/throughput_optimization_20260930.md)；最新交付包为`build/delivery/Ti60_optimized_delivery_20260930.zip`。此前无板报告和封存包保留为该轮优化前的历史记录。

2026-09-30重新执行CPU应用仿真及功能回归，新增16配置/576帧压力回放，进行独立无缓存重建和全文件封存。
当前证据见[无板交付](docs/no_board_delivery_20260930.md)，完整命令见[复现步骤](docs/reproduce_no_board.md)。
最终状态由 `scripts/verify_delivery.py` 生成；ZIP内校验用 `scripts/verify_package.py`。
该历史阶段尚无开发板；当时的[物理验收模板](docs/board_acceptance_template.md)保留原始状态，当前实板证据见上方 2026-10-14 记录。

2026-09-26 的工作覆盖九路输入配置、整板构建、真实CPU交互仿真、固件加载包以及纯软件/FPGA渲染对照。
该阶段结果和限制见[2026-09-26记录](docs/verification_20260926.md)，接线与加载见[上板说明](docs/board_bringup.md)，测速定义见[渲染对照](docs/render_benchmark.md)。
该历史阶段的仿真 FPS 和工具时序通过不能替代当前的 720p 实板测量。
画面由CPU软件或FPGA引擎写入DDR后台帧，显示控制器在换帧点切换后，经DDR扫描、RGB565展开、TMDS编码和板级串行器送到HDMI接口。

修改board.json后运行configure_board.py并传入--efinity；接口改变后重新生成并审查SDC。
旧prepare_board.py/prepare_board_timing.py仅生成历史形式的快照，不更新根目录正式工程。

历史阶段说明与证据链接保留在[历史记录](docs/project_history_20260923.md)，其中current等名称仅对应当时阶段。
