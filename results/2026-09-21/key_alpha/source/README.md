# FPGA二维图形加速器 Engine

目标：在Ti60F225平台实现RISC-V控制的二维图形加速器，最终接入共享DDR、无撕裂显示和弹幕演示。完整范围见上级目录的方案与任务清单。

## 当前可运行内容

- `Engine.v`：APB3影子寄存器、原子提交、忙时拒绝、完成序号及错误状态。
- `rtl/render/fill_axi128.v`：RGB565纯色矩形填充，128位AXI4写主口，按行和4KiB边界拆分最多16拍突发，首尾字节掩码，等待B响应后完成。
- `rtl/render/rect_engine.v`、`copy_axi128.v`、`blend_rgb565.v`：硬件联合裁剪、独立行跨度复制、同跨度重叠、颜色键和全局Alpha；178组逐字节比对及1,048,576组混合算术穷举通过。
- `rtl/bus/axi_ddr_shared.v`：CPU与Engine的双读/双写仲裁、256MiB地址检查及完整事务ID恢复；读写各一笔在途事务，121项独立检查通过。
- `tools/reference_renderer.py`：填充、复制、颜色键、全局Alpha、联合裁剪、重叠复制的软件参考。
- `tools/convert_asset.py`：PNG到RGB565颜色键素材，保留来源和校验值，拒绝无法表达的半透明及颜色键碰撞。
- `software/drivers/engine.c`：RV32四种绘图操作驱动，提交原始图面、有符号坐标、颜色键和Alpha，检查版本3接口；由调用方设置源和目标授权窗口。
- 自动验证：10项软件测试、85组RTL向量及提交/响应/复位协议用例，全部生成物位于`build/`。
- Sapphire联合仿真：原厂CPU模型执行C驱动，经共享互连完成填充、负坐标裁剪复制、重叠搬运、颜色键和半透明图层叠加；5条命令的回读、UART报告和测试台独立比对均通过。
- 参考SoC重建：原厂工程已在Efinity 2026.1完成综合、布局布线和位流生成；仍有时序约束告警，未完成板级时序验收。

**当前已实现填充、复制、颜色键、全局Alpha、硬件裁剪和共享互连。板级Sapphire、物理DDR控制器和HDMI尚未接入，命令FIFO、显示扫描和双缓冲尚未实现。CPU联合仿真使用行为内存，不代表已经完成板级共享DDR或60FPS验收。**

## 运行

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

CPU并发访问的完整复现命令、地址/ID规则和验证范围见[共享AXI互连](docs/shared_axi.md)。

以下命令使用本机WCH RISC-V GCC单独检查驱动目标文件；与参考BSP的完整链接及CPU联合仿真命令见[电脑侧验证记录](docs/computer_validation.md)：

```powershell
python -X utf8 scripts/compile_driver.py --cc "C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe"
```

转换有明确授权来源的素材：

```powershell
python -X utf8 tools/convert_asset.py input.png build/assets/sprite --source "填写实际原创或授权来源"
```

## 工程说明

- [平台核实与接入问题](docs/platform.md)：现有资料的事实、源码证据和未解决项。
- [接口与渲染语义](docs/protocol.md)：寄存器、命令、保护范围、完成事件和复位约束。
- [进度与验证记录](docs/progress.md)：当前任务范围、验证证据和下一步。
- [无开发板阶段验证与复现](docs/computer_validation.md)：参考系统完整重建、BSP程序构建、CPU联合仿真，以及时序和硬件验收边界。
- [共享AXI互连](docs/shared_axi.md)：仲裁、地址/ID映射、错误响应、复位和并发验证。
- [矩形复制与硬件裁剪](docs/copy_clipping.md)：版本2命令、重叠支持范围、121组复制向量和三命令CPU联合仿真。
- [颜色键与全局Alpha](docs/key_alpha.md)：当前版本3接口、透明规则、算术穷举、178组渲染向量及五命令CPU联合仿真。

原计数器源码和旧测试台已替换/移除；旧ModelSim项目、波形、缓存及空目录共11项已移至上级目录的`待删除_Engine旧测试产物/`，可以手动删除整个待删除文件夹。移动后核对了正式工程的266个文件，内容保持一致。正式脚本显式使用`build/modelsim/modelsim.ini`和独立工作库，不依赖待删除文件夹。
