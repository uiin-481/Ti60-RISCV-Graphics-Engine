# 构建与加载

以下命令从 `FPGA/` 根目录运行。已有本次构建产物时，可直接执行加载。工程依赖相邻的 `Engine/` 和原有 `Ti60F225_DemoBoard_v4/` 资料目录。

## 构建固件

```powershell
$RiscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python Engine/scripts/build_platform_software.py --cc $RiscvCompiler --app soc_controller
python SoftwareBoard/scripts/build_firmware.py --cc $RiscvCompiler
python Engine/scripts/package_firmware.py --app soc_controller
python Engine/scripts/package_firmware.py --app software_board
```

打包目录分别为 `Engine/build/download/<应用>/` 和 `SoftwareBoard/build/download/software_board/`。包内含 ELF/BIN/HEX、调试配置和文件校验记录。

当前 Demo 为每侧原生 960×1080、游戏为 960×540；状态协议 v5、显示接口 v8，Demo 设置包为十二字节。两块板使用配套位流和固件。软件板直接拼接两侧 Demo，游戏放大 2 倍后全屏显示。

对于已装入 2026-10-27 Flash 启动位流的软件板，粒子压力尺寸同步只需要更新应用固件。完成上述编译、打包后，使用新的输出目录生成应用区包：

```powershell
python SoftwareBoard/scripts/package_flash.py --application-only --output SoftwareBoard/build/flash/software_board_stress_20261101
```

包内 `application.hex` 含长度头，写入软件板 Flash 的 `0x380000`。应用区包状态为 `FLASH_APPLICATION_READY`，不包含位流，不适用于要求完整位流包的 `program_starport_flash.py`。本次已生成的包及验收范围见 [粒子压力同步记录](particle_stress_20261101.md)。

## 构建硬件

软件板已有生成好的工程。仅在迁移目录或更改板级配置时重新生成：

```powershell
python SoftwareBoard/scripts/prepare.py
```

它会从当前加速板配置生成软件板的接口 XML，使用 RX 恢复时钟，并把 DDR PLL 移至 BL0。之后重新运行以下完整流程：

```powershell
python SoftwareBoard/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow interface
python SoftwareBoard/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow map
python SoftwareBoard/scripts/prepare_constraints.py
python SoftwareBoard/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pnr
python SoftwareBoard/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pgm
```

加速板对应命令：

```powershell
python Engine/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow interface
python Engine/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow map
python Engine/scripts/prepare_board_constraints.py
python Engine/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pnr
python Engine/scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pgm
```

`pgm` 只生成位流，要求当前源码的布线后建立/保持时序全部通过；这些构建命令不会下载到板上。

## 加载顺序

两块同型号开发板通过加载不同位流和固件承担不同角色。只有一块板时，可先加载 `soc_controller`，将本板 HDMI TX 直接接屏，验证加速渲染和控制；软件板的接收与拼接角色需要上游加速板提供 HDMI 时钟。2026-10-20 单板加载、UART、实际像素及短时帧率结果见 [新增 Demo 记录](../../Engine/docs/demo_controls_20261020.md)。

两板保持供电。依次连接目标板的**编程 USB**；加载脚本要求电脑只枚举到一个目标 FTDI，避免同时接两块相同板时选错。切换编程 USB 时保持板卡独立供电。

1. 加速板 TX 接软件板 RX，软件板 TX 接显示器。
2. 只连接加速板编程 USB，执行：

   ```powershell
   python SoftwareBoard/scripts/load_board.py --app soc_controller
   ```

3. 保持加速板运行和 HDMI 输出，编程 USB 切到软件板，执行：

   ```powershell
   python SoftwareBoard/scripts/load_board.py --app software_board
   ```

4. 启动统一网页控制台，连接加速板 UART，选择“渲染Demo”或“像素游戏”即可切换板端画面：

   ```powershell
   python -X utf8 Engine/scripts/serve_controller.py --open
   ```

加速板只加载一份 `soc_controller` 固件，软件板加载 `software_board`。以后切换网页控制页会发送模式命令；Demo“应用设置”也会进入 Demo。板端排空旧模式提交，保留旧完整画面，在后台准备新画面；新完整帧、显示高度和 HDMI 状态在垂直消隐期间一起切换。固定素材跨模式保留。无需重新配置 FPGA、重载固件或插拔 HDMI。当前构建与检查见 [切换重影修正记录](atomic_switch_20261018.md)。

软件板从 HDMI 状态字段自动识别 Demo / 游戏，不靠分辨率猜测。两条 HDMI 链路始终输出 1080p60；只改变加速板的渲染图面高度。软件板的纯 CPU 绘制代码未优化。

`load_board.py` 检查源码和构建输出、枚举目标、下载 SRAM 位流、检查 PLL/DDR/复位、加载 ELF、逐段读回、执行取指同步后启动。它不写 Flash。记录存入 `SoftwareBoard/build/loads/`；OpenOCD 留在后台供检查使用，绑定本机端口 16666/3333。

**软件板启动依赖加速板已输出有效 HDMI 时钟。** 不要先给软件板加载 CPU 程序再启动上游；RX 失锁会复位 CPU/DDR。加载失败时查看该次 `program.log`、`openocd.log`、`startup_status.json` 和 `load.log`。

## 只有一块板时测纯 CPU 速度

以下是独立的测量入口，会替换当前板上的 SRAM 配置和程序。它使用加速板位流中的同款 Sapphire CPU、DDR 和显示扫描器，加载**原封不动的软件板 ELF**，不调用绘图加速器。模式和相位由本板状态发送寄存器提供，内存仲裁偏好关闭。它不能代替含 HDMI 接收、捕获写入和第二路扫描读取的双板实测。

```powershell
python SoftwareBoard/scripts/load_board.py --app software_board --single-board-cpu --output SoftwareBoard/build/my_cpu_load
python SoftwareBoard/scripts/check_cpu_board.py --load SoftwareBoard/build/my_cpu_load --output SoftwareBoard/build/my_cpu_basic --case basic --seconds 20 --capture
python SoftwareBoard/scripts/check_cpu_board.py --load SoftwareBoard/build/my_cpu_load --output SoftwareBoard/build/my_cpu_particles --case particles1024 --seconds 20
```

可选测试项为 `basic`、`particles1024`、`particles4096`；两档粒子均为 16×16、分散分布、正常速度。每个输出目录必须是新目录。测量窗口内不做调试读取；端点读取保存并恢复 CPU 寄存器。`--capture` 在计时结束后读回完整图面，JTAG 读图可能耗时数分钟。统计使用原固件最近最多 120 帧的窗口，另保存本轮完成帧数和原始寄存器日志。测试后可使用普通加载命令恢复 Demo 或游戏。

## 有针对性的检查

```powershell
python SoftwareBoard/scripts/check_cpu.py
python SoftwareBoard/scripts/check_rtl.py
```

前者编译实际 CPU 渲染函数并检查已知像素；后者使用本机 Xsim，检查状态包、跨时钟接收/完整帧发布、2 倍缩放和显示高度配置。它们是短功能检查，不是完整 1080p HDMI 带宽或双板实测。ModelSim 已由用户修复；本次已通过的测试不重复运行。

完整栅格系统检查为 `python SoftwareBoard/scripts/check_video_system.py`，覆盖共享 AXI 竞争、1080p 逐像素拼接及 Demo→游戏→Demo。默认使用 Xsim；也支持 `--simulator modelsim`。当前原生 960×1080 方案的覆盖范围与实际运行工具见 [原生分辨率试验](native1080_20261018.md)。
