# FPGA二维图形加速器 Engine

工程入口与文件清单见[工程与仿真入口](../docs/project_entries.md)。`Engine.xml`包含绘图核心的7个设计文件；核心仿真脚本与IDE共用这份清单。完整系统、板级工程和专项测试分别使用该文档列出的入口。

2026-09-23整理后的整机IDE入口是 `build/board_current/ti60_board_top.xml`（38个设计文件）；逻辑系统入口为 `build/system_source/ti60_graphics_top.xml`（37个设计文件）。本次同步源工程并生成接口，不运行仿真、综合或布局布线；按键映射与完整时序仍待完成。生成目录为源码快照，更新命令见上面的入口说明。

最新系统验证：两轮资源优化后，Sapphire执行四帧游戏回放的联合仿真通过，状态、像素、TMDS及帧所有权检查通过，总周期5650868与优化前一致。见[联合仿真记录](../docs/system_simulation_20260921.md)。

板级时序最新进展：核对V4手册、原理图及配套JTAG工程后，已补入6 MHz调试配置和四个板载按键资料；独立SDC现含12个时钟，无缺失时钟引用。九路游戏输入映射及外部IO/CDC约束仍待完成。见[板卡资料核对](../docs/board_manual_findings.md)。

最新资源优化：复制及场景行缓冲改为固定像素通道。复制182组、场景32/64配置检查和默认32系统综合通过；系统LUT为39196，相比两轮优化前54112减少27.6%。本轮细节见[场景资源优化](../docs/scene_resource_optimization_20260921.md)。布局后时序仍未完成。

目标：在Ti60F225平台实现RISC-V控制的二维图形加速器，最终接入共享DDR、无撕裂显示和弹幕演示。完整范围见上级目录的方案与任务清单。

## 当前源码与验证边界

当前工作区为**版本5，前四项定向工作已完成，系统综合和板级接口生成通过，布局后时序及上板未完成**。最新结果见[五项推进记录](../docs/followup_20260921.md)。本轮修复显示发布重试、读仲裁饥饿、预测调度及工具链失配，具体结果与未覆盖范围见[调试记录](../docs/debug_20260921.md)。配置、内存图、日志工具和O01—O42状态见[版本5源码交付](../docs/source_delivery_v5.md)。下列通过数字均为各自历史节点，不能视为当前源码整体通过。

板级源工程现可用`python -X utf8 scripts/prepare_board.py`生成：合并DDR/硬JTAG/UART与四路TMDS接口，加入精确分频的级联PLL、复位连接及源时钟约束。该命令只生成文件。真实控制器9位引脚仍待配置，接口和完整时序尚未验收，见[板级工程说明](../board/ti60f225/README.md)。

- `Engine.v`：APB3影子寄存器、8项命令队列、原子快照、完成序号及整帧累计错误状态。
- `rtl/render/fill_axi128.v`：RGB565纯色矩形填充，128位AXI4写主口，按行和4KiB边界拆分最多16拍突发，首尾字节掩码，等待B响应后完成。
- `rtl/render/rect_engine.v`、`copy_axi128.v`、`blend_rgb565.v`：硬件联合裁剪、独立行跨度复制、同跨度重叠、颜色键和全局Alpha；256字节分组、连续有效拍合并为最多16拍写突发。写合并节点182组逐字节比对通过；其后新增的源宽读、Alpha背景批量读取已编码、尚未验证。未改动的混合公式此前已通过1,048,576组算术穷举。
- `rtl/render/scene_engine.v`、`texture_cache.v`：模板与批量实例、32 KiB素材缓存和预取、双像素处理、32×32片内分块合成；C侧稳定构表、A/B场景回收及完整帧直接路径。新功能与证据见[场景流水线](../docs/scene_pipeline.md)。
- `software/game/`：固定60 Hz逻辑、1024槽弹幕池、四种发射器、连续碰撞/擦弹、玩家射击/技能/暂停/重开、原创几何素材与记录回放；运行入口和验证边界见[游戏与回放](../docs/game.md)。
- `rtl/bus/axi_ddr_shared.v`：CPU、Engine和显示三路读仲裁，CPU与Engine两路写仲裁，256MiB地址检查及完整事务ID恢复；读写各4项请求队列、独立B响应缓冲。121项协议检查及4笔下游在途、满队列、响应归属检查通过。
- `rtl/display/`：RGB565双行预取、720p/VGA扫描时序、完成令牌发布与消隐期安全换帧；显示配置增加第三路读仲裁，256×4图面联合仿真通过，详见[帧所有权](../docs/frame_ownership.md)。
- `tools/reference_renderer.py`：填充、复制、颜色键、全局Alpha、联合裁剪、重叠复制的软件参考。
- `tools/convert_asset.py`：PNG到RGB565颜色键素材，保留来源和校验值，拒绝无法表达的半透明及颜色键碰撞。
- `software/drivers/engine.c`：RV32绘图驱动，提交原始图面、有符号坐标、颜色键和Alpha，检查版本5接口；由调用方设置源和目标授权窗口及缓存策略。
- `rtl/display/display_apb.v`、`software/drivers/display.c`：CPU显示配置、后台取得、帧发布及首次呈现查询；Sapphire模型已执行两次完整绘制/发布流程，接口与复现命令见[帧所有权](../docs/frame_ownership.md)。
- `rtl/system/`：CPU、Engine、显示与原厂DDR控制器的集成顶层，增加校准后启动及运行期联动复位；CPU显示仿真复用正式系统连接，见[系统集成](../docs/system_integration.md)。
- `rtl/bus/display_*_cdc.v`、`rtl/display/hdmi_tx.v`：100MHz系统与74.25MHz像素域跨域连接、TMDS并行输出；CPU联合仿真包含逐像素及TMDS反解检查，见[独立像素时钟与TMDS](../docs/display_clock_hdmi.md)。
- 自动验证：10项软件测试、85组RTL向量及提交/响应/复位协议用例，全部生成物位于`build/`。
- Sapphire联合仿真：原厂CPU模型执行C驱动，经共享互连完成填充、负坐标裁剪复制、重叠搬运、颜色键和半透明图层叠加；5条命令的回读、UART报告和测试台独立比对均通过。
- 参考SoC重建：原厂工程已在Efinity 2026.1完成综合、布局布线和位流生成；仍有时序约束告警，未完成板级时序验收。

**此前版本已在Sapphire CPU模型中跑通绘图、跨域发布、独立像素时钟扫描及TMDS编码，并通过系统map。版本5尚未运行这些检查。HDMI高速IO、PLL/管脚、整板时序和实板验收仍未完成，见[板级清单](../docs/board_manifest.md)。**

## 运行

新实时入口为`soc_game_live`，固定压力入口为`soc_game_stress`，插值/预测入口为`soc_game_visual`。live、stress和visual/predict已编译链接，实时主循环另有外设替身检查；720p实板运行尚未验收，真实控制器接线尚未确定。纯软件渲染性能对照继续暂停。

连续写合并和DDR请求队列已通过针对性绘图、总线、显示竞争仿真及系统综合；随后新增的源宽读、Alpha背景批量读取按用户要求暂不启动验证。已有结果对应各自记录的源码哈希，见[吞吐优化记录](../docs/throughput_tuning.md)。此前完整CPU游戏回放对应旧RTL，本轮没有重复运行。

实时入口和工具用法见[版本5源码交付](../docs/source_delivery_v5.md)。以下保留后续恢复验证时的手动命令，本轮没有执行；无须默认全量运行。旧固定回放流程见[游戏与回放](../docs/game.md)。

最新场景入口：

```powershell
python -X utf8 scripts/simulate_scene.py
python -X utf8 scripts/build_platform_software.py --cc "C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe" --app soc_scene_smoke
python -X utf8 scripts/simulate_soc.py --app soc_scene_smoke
```

场景输入打包使用`tools/pack_scene.py`，素材对齐和JSON格式见[场景流水线](../docs/scene_pipeline.md)。按改动选择验证入口，无需每次执行全部检查。

在PowerShell中进入本目录，Python需要3.10或以上，ModelSim的`vlib`、`vmap`、`vlog`、`vsim`需在PATH中。

```powershell
python -m pip install -r requirements.txt
python -X utf8 scripts/run_checks.py
```

结果与复现输入：

- `build/results/reference.log`：软件测试。
- `build/results/compile.log`、`simulation_seed_20260920.log`：RTL编译和仿真。
- `build/results/summary_seed_20260920.json`：结果、种子与源文件SHA-256。
- `build/results/engine.wlf`：APB与AXI关键波形。
- `build/fixtures/`：确定性命令、期望内存和参考图像；`reference_scene.ppm`可以直接查看。

需要针对新改动改变总线停顿序列时：

```powershell
python -X utf8 scripts/run_checks.py --seed 20260921
```

寄存器修改只改`spec/engine.json`，随后运行`python -X utf8 scripts/generate_interface.py`。检查脚本会验证生成的C/RTL常量一致。

仅综合模块，使用当前已发现的Efinity安装路径：

```powershell
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1
```

日志与报告位于`build/synthesis/`。该命令只运行map；`Engine.xml`没有整板管脚与时钟约束，不能据此生成可用的开发板位流。

共享互连测试与单模块综合：

```powershell
python -X utf8 scripts/simulate_shared_axi.py
python -X utf8 scripts/simulate_copy.py
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1 --top axi_ddr_shared
```

CPU并发访问的完整复现命令、地址/ID规则和验证范围见[共享AXI互连](../docs/shared_axi.md)。

以下命令使用本机WCH RISC-V GCC单独检查驱动目标文件；与参考BSP的完整链接及CPU联合仿真命令见[电脑侧验证记录](../docs/computer_validation.md)：

```powershell
python -X utf8 scripts/compile_driver.py --cc "C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe"
```

转换有明确授权来源的素材：

```powershell
python -X utf8 tools/convert_asset.py input.png build/assets/sprite --source "填写实际原创或授权来源"
```

## 工程说明

- [平台核实与接入问题](../docs/platform.md)：现有资料的事实、源码证据和未解决项。
- [系统顶层与DDR集成](../docs/system_integration.md)：正式系统连接、启动/复位、构建方法和当前显示时钟边界。
- [独立像素时钟与TMDS输出](../docs/display_clock_hdmi.md)：跨域握手、读缓冲、时间戳频率、视频编码及接口层待办。
- [接口与渲染语义](../docs/protocol.md)：寄存器、命令、保护范围、完成事件和复位约束。
- [进度与验证记录](../docs/progress.md)：当前任务范围、验证证据和下一步。
- [无开发板阶段验证与复现](../docs/computer_validation.md)：参考系统完整重建、BSP程序构建、CPU联合仿真，以及时序和硬件验收边界。
- [共享AXI互连](../docs/shared_axi.md)：仲裁、地址/ID映射、错误响应、复位和并发验证。
- [连续写合并与DDR队列](../docs/throughput_tuning.md)：本轮实现、事务数量、资源代价和剩余优化。
- [矩形复制与硬件裁剪](../docs/copy_clipping.md)：版本2命令、重叠支持范围、121组复制向量和三命令CPU联合仿真。
- [颜色键与全局Alpha](../docs/key_alpha.md)：原版本3阶段接口、透明规则、算术穷举、178组渲染向量及五命令CPU联合仿真。

原计数器源码和旧测试台已替换/移除；旧ModelSim项目、波形、缓存及空目录共11项已移至上级目录的`待删除_Engine旧测试产物/`，可以手动删除整个待删除文件夹。移动后核对了正式工程的266个文件，内容保持一致。正式脚本显式使用`build/modelsim/modelsim.ini`和独立工作库，不依赖待删除文件夹。
