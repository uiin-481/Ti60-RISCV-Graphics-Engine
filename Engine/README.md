# Ti60 二维图形加速系统

基于 Ti60F225 的二维图形加速工程，包含 FPGA 绘图核心、RISC-V 固件、DDR 显示通路和本机网页控制台。支持矩形填充、图像复制、颜色键、Alpha 混合及场景批量绘制。

## 工程入口

- **整板工程**：根目录 `ti60_board_top.xml`，使用 Efinity 2026.1.132.4.5 打开。
- **板端固件**：`soc_controller`，在同一固件内切换渲染 Demo 和 Starport 游戏。
- **电脑控制台**：双击 [启动控制台](web/controller/启动控制台.cmd)，或运行 `python -X utf8 scripts/serve_controller.py --open`，用 Chrome / Edge 打开 `http://127.0.0.1:18765/`。
- **核心专项工程**：`Engine.xml`，用于绘图核心综合和仿真。

渲染 Demo 当前为多窗口合成、昼夜山湖、色彩律动、星河精灵、粒子压力。前四场景保持原效果；[粒子压力](docs/particle_stress_20261022.md) 支持最多 32,768 个粒子整屏连续流动，以逐帧整数坐标和引用列表复用控制 CPU 开销，前四种的实现见 [四场景记录](docs/four_scenes_20261022.md)。

通用矩形透明混合已改为八像素并行。昼夜山湖的移动日月与颜色过渡版本实测为 60 FPS，多窗口大图叠层也有收益；范围与数据见[通用核心及山湖优化](docs/landscape_opt_20261022.md)。

当前 CPU 为 250 MHz，绘图核心及核心 AXI 为 200 MHz；DDR 控制器为 100 MHz、PHY 为 400 MHz，HDMI 输出为 1080p60。Demo 原生绘制 960×1080，游戏原生绘制 960×540。显示接口 v8 在帧间同步切换前台图面、显示高度和模式。

完整双板展示使用同仓库的 [SoftwareBoard](../SoftwareBoard/README.md) 配套工程：它负责纯 CPU 对照绘图与左右拼接；Starport 在单加速板上已经可以 2 倍放大全屏输出。[ESP32S3](../ESP32S3/README.md) 提供无线网页控制与 Xbox BLE 手柄输入。官方演示板资料包需另行取得。

## 目录结构

| 路径 | 内容 |
| --- | --- |
| `Engine.v`、`rtl/` | 绘图核心、总线、显示及系统逻辑 |
| `board/ti60f225/` | 板级顶层、引脚、时序约束和启动程序 |
| `software/` | 驱动、统一控制固件、Demo、游戏及软件检查 |
| `web/controller/` | 网页、串口协议和协议检查 |
| `vendor/` | 厂商 CPU、DDR、TMDS 依赖，见[来源说明](vendor/README.md) |
| `spec/` | 寄存器定义；对应 C / Verilog 头文件由脚本生成 |
| `scripts/`、`sim/`、`tests/`、`tools/` | 构建、仿真、参考模型及检查入口 |
| `docs/` | 使用说明、设计说明和历史记录 |
| `results/` | 按日期保存的报告、数据摘要和日志，见[归档说明](results/README.md) |
| `build/` | 本地构建输出，不纳入 Git |

根目录四个 `EfxSapphireSoc*.bin` 与 `board/ti60f225/flash_boot.hex` 是 CPU 启动输入，与 `vendor/cpu/` 配套。CPU 网表按相对文件名加载这些数据，构建时需保留文件名和位置。上电启动程序从 Flash 读取统一固件，固化步骤见 [Flash 自动启动](docs/flash_boot.md)。

## 环境准备

在 Engine 根目录安装 Python 依赖：

```powershell
python -m pip install -r requirements.txt
```

| 工具 / 资料 | 用途 |
| --- | --- |
| Python 3.12 | 构建脚本、参考模型和本机控制台 |
| Efinity 2026.1 | 整板构建；示例安装路径 `E:/Efinity/2026.1` 按本机修改 |
| ModelSim，`vlib/vmap/vlog/vsim` 加入 PATH | RTL 仿真 |
| 本机 GCC、Node.js，加入 PATH | C 软件检查、网页协议检查 |
| RISC-V GCC，明确传入 `--cc` | RV32IM / ILP32 固件构建 |
| `Ti60F225_DemoBoard_v4` 官方配套资料 | BSP、启动代码、链接脚本及部分仿真 / 生成工具输入 |

脚本默认使用以下相邻目录布局；资料包需自行取得并解压，不能用历史 `build/` 快照替代：

```text
仓库根目录/
├─ Engine/                         # 本工程
├─ ESP32S3/                        # 无线控制台
├─ Ti60F225_DemoBoard_v4/           # 外部资料包
│  └─ 08_ti60f225_soc_demo/
│     └─ 09_Ti60F225_hardjtag_demo/
└─ SoftwareBoard/                  # 完整双板展示所需的配套工程
```

固件构建可用 `--reference` 指定上述 `09_Ti60F225_hardjtag_demo` 的实际路径。部分历史工具还使用资料包中的 HDMI 示例。CPU 重新生成需要 Efinity 的 Sapphire 生成器和 Java；通常直接使用仓库已配套的 CPU 输入即可。

## 构建硬件与固件

```powershell
# 依次构建接口、综合、布局布线和位流
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow interface
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow map
python -X utf8 scripts/prepare_board_constraints.py
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pnr
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pgm

# 将编译器路径替换为本机实际路径
python -X utf8 scripts/build_platform_software.py --app soc_controller --cc "C:/工具链/bin/riscv-none-embed-gcc.exe"
python -X utf8 scripts/package_firmware.py --app soc_controller
```

硬件输出在 `build/board/`，固件输出在 `build/platform_software/soc_controller/`，下载包在 `build/download/soc_controller/`。修改 `board.json` 后先运行 `configure_board.py --efinity <安装路径>` 并审查生成的接口和约束。

布局布线必须检查建立 / 保持时间，不能只看工具退出码；生成位流也不等于完成实板验收。接线和下载见[上板说明](docs/board_bringup.md)，统一固件与控制协议见[网页控制台](docs/xbox_serial_control.md)。

## 验证

```powershell
# 参考模型、寄存器定义与核心 APB / AXI 仿真
python -X utf8 scripts/run_checks.py
# 网页编码与统一固件模式解析
python -X utf8 scripts/check_controller.py
# 游戏控制协议与固件输入解析
python -X utf8 scripts/check_gamepad.py
```

以上检查不连接开发板。更多入口见[工程与仿真入口](docs/project_entries.md)。仿真、渲染 FPS、显示 FPS 和实板结果需分别理解；历史结果不代表当前版本的性能。

## 技术文档

- [版本配置与验证状态](docs/current_validation.md)
- [BitBlt Demo](docs/bitblt_demo.md)、[Starport 游戏](docs/starport.md)
- [新游戏开发与电脑测试交接](docs/新游戏开发与电脑测试交接要求.md)
- [帧交接](docs/frame_dispatch.md)、[三缓冲改造](docs/triple_buffer_20261015.md)
- [版本演进与历史性能](docs/project_history_20261018.md)

第三方组件的来源及版权声明见[厂商依赖](vendor/README.md)。
