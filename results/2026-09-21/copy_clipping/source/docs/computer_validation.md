# 无开发板阶段：参考系统重建与CPU联合仿真

日期：2026-09-21。参考系统重建记录来自2026-09-20，CPU联合仿真已更新为共享AXI填充/复制版本。用户目前没有开发板，本阶段只验收电脑侧结果。

## 1. 参考SoC完整重建

入口：`scripts/build_board_reference.py`。每次将原厂例程的624个源码、配置、IP与软件文件复制到新的`build/board_reference/<时间>/source/`，校验内容，不带入旧网表、布局布线结果或位流。

原厂工程含自动插入的调试核。命令行构建需要先调用Efinity自带的`efx_dbg.DbgWizard`，从原有`debug_profile.wizard.json`生成调试RTL，再运行完整编译。脚本设置工具安装所需的环境变量，不修改Efinity安装文件，也不使用旧调试网表替代生成步骤。

```powershell
python -X utf8 scripts/build_board_reference.py --efinity E:/Efinity/2026.1
```

本次有效构建目录：`build/board_reference/20260920_221624_735936/`。

| 检查 | 结果 |
|---|---|
| Efinity | 2026.1.132.4.5，Ti60F225，I3 |
| 综合、调试核生成、接口生成、布局布线、位流生成 | 工具均返回通过，总编译耗时198.23秒 |
| 原厂源文件 | 构建后624项SHA-256未变 |
| 放置资源报告 | XLR 16141/60800，RAM 66/256，DSP 4/160；包含参考系统调试核，不包含Engine |
| 输出 | 工作副本`par/ddr_demo_ti60/outflow/ddr_demo_ti60.bit`及日志、资源、时序报告 |
| 时序验收 | 未通过完整性审查，原因如下 |

`ddr_demo_ti60.route.out`记录67条WARNING。包括未匹配的`clk_in`、`axi_clk`、`peripheralClk`，未定义的JTAG时钟，SDC第57行`<USER_PERIOD>`占位符，以及实际14位地址总线上不存在的`ddr_addr[14:15]`。部分`set_clock_groups`省略关系类型，工具采用默认exclusive。接口报告还列出未匹配的软JTAG/复位等端口。

报告中的有效约束显示：`core_clk`的建立/保持裕量为4.001/0.026ns；`sdram_clk`为0.335/0.079ns。**这些数值只覆盖实际生效的约束，不能证明全部跨时钟、JTAG和板级IO时序已正确约束。**没有通过删掉告警或放宽时钟来宣布时序收敛。正式板级工程需要依据真实时钟关系、管脚和接口重新建立约束。

这是原厂生成RTL在当前工具下的重建，不是重新生成Sapphire 3.3.0 IP；也不是接入Engine后的系统位流，不应作为本项目可直接上板验收的版本。

## 2. RISC-V软件构建

入口：`scripts/build_platform_software.py`。复用同一例程的BSP头文件、`start.S`和`default.ld`，入口地址0x1000，链接区域124KiB。编译为RV32IM/ILP32，检查最终ELF的指令集和ABI，不以链接成功代替目标指令集检查。

本机WCH GCC12带有RV32IM的编译器支持库，但默认`libc.a`使链接产物声明了A/C扩展，反汇编也确认引入了压缩指令，不能直接用于该CPU配置。当前两个最小程序只使用BSP内联函数，没有C库或构造函数依赖，因此使用BSP已有的`NO_LIBC_INIT_ARRAY`启动选项与`-nostdlib -lgcc`。后续若需要C标准库，必须选择与RV32IM匹配的完整运行库，不能继续使用当前不匹配的默认库。

```powershell
$riscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $riscvCompiler --app platform_probe
python -X utf8 scripts/build_platform_software.py --cc $riscvCompiler --app soc_fill_smoke
```

- `platform_probe`：串口输出配置值、CLINT和周期计数增量。已编译链接，未运行验收；打印的100MHz是BSP配置值，不是外部频率测量。
- `soc_fill_smoke`：下面的CPU联合仿真程序，包含正式`engine.c`驱动。测试地址图仅用于该仿真，不能直接照搬到开发板。

每个程序在`build/platform_software/<程序名>/`输出ELF、BIN、HEX、反汇编、链接映射、构建日志、ELF属性及源文件校验记录。构建记录中的`runtime_tested=false`表示该记录仅负责编译；运行结果另见联合仿真记录。

## 3. Sapphire CPU与Engine联合仿真

```powershell
python -X utf8 scripts/simulate_soc.py
```

仿真使用同一Sapphire IP随附的`source/hardware/netlist/source_modelsim/EfxSapphireSoc.v`。供Efinity综合的`soc.v`包含面向综合工具的加密模块，不能直接替代ModelSim导出文件。

`sim/soc_fill_tb.sv`把CPU的APB接口连接到现有Engine；CPU的AXI口和Engine的AXI写口经过`axi_ddr_shared`，访问一个AXI行为内存从端，并施加确定性的停顿。所有CPU输入均明确连接，未使用的输出显式留空。模型使用稀疏字节内存，低64KiB加载初始内容，不模拟物理DDR控制器。互连的地址/ID和错误规则见[共享AXI互连](shared_axi.md)。

仿真加载方式：在0x1000放入编译的BIN，在仿真专用片内RAM初始化文件放入跳转到0x1000的两条指令。没有修改原厂启动文件或RTL，也不声称已经模拟SPI加载和JTAG下载。

C程序实际执行：

1. 将`[0x8000, 0x9000)`的4096字节初始化为RGB565值0xa55a，执行BSP缓存失效指令并读回，使目的区被CPU读取。
2. 调用正式驱动，在APB基址0xf8100000提交填充：目的0x8012，35×7像素，行跨度96字节，颜色0x39e7。
3. CPU向0x9012开始的独立区域写64个半字，制造与Engine的写竞争；随后等待完成序号，检查结果码，再执行缓存失效和顺序屏障。
4. CPU逐像素验证整块4096字节，检查245个填充像素以及其余哨兵，在全部三条命令验证结束后，串口输出`SOC_RENDER_PASS token=00000003`。
5. CPU同时回读并发写区域。测试台解码UART输出，独立检查填充/保护区、CPU并发写区域、命令接收/完成序号和AXI竞争证据。

以上为保留的首条填充测试。当前程序还执行负坐标裁剪复制和同图面重叠搬运，详见[复制与裁剪](copy_clipping.md)。当前通过记录：`SOC_PASS cycles=815872 reads=2316 cpu_write_beats=4850 engine_write_beats=115 contention_cycles=102 engine_read_beats=512 read_contention_cycles=77`。这些周期包含启动、CPU程序和串口传输，不是填充性能基准或真实DDR带宽。固件哈希、仿真源哈希、日志与关键波形位于`build/soc_simulation/`；本轮归档见`results/2026-09-21/copy_clipping/`，原双端口模型阶段的记录保留在`results/2026-09-20/computer/`。

波形输出由实际加载模型的ModelSim脚本指定，并在结束时检查文件存在：联合仿真为`build/soc_simulation/soc_fill.wlf`，原有填充回归为`build/results/engine.wlf`。不在Engine根目录生成`vsim.wlf`。

此结果验证了一组固定输入下的CPU驱动、APB提交、填充、共享AXI竞争与缓存失效指令通路；原有85组边界/随机填充向量仍由`run_checks.py`单独负责。互连另有121项独立检查，验证完整ID恢复、声明的256MiB地址窗口、背压、错误和复位。未验证物理DDR、实际板级地址连接、通用缓存维护或显示。

## 4. 下一步

无板阶段的复制、裁剪及读仲裁已完成，下一步扩展颜色键与全局Alpha。显示扫描与双缓冲状态机也可做模块仿真。原厂工程的APB隐式位宽、缺失B响应、未连接主端口和时序约束问题，需要在正式系统顶层集成时一并解决。

实板型号、授权、下载启动、DDR校准、真实带宽、缓存一致性及HDMI验收留待有开发板后进行，不因电脑侧构建通过而勾选。
