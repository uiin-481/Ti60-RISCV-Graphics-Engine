# 上板连接与程序加载

2026-10-12 实板初次连接：FT4232H 与 Ti60 JTAG ID `0x10660A79` 已识别，但位流传输出现 USB 写入超时，配置尚未完成，DDR、程序加载和显示尚未验收。原始记录见 `results/2026-10-12/board_bringup/status.md`。Efinity 2026.1 命令行 JTAG 模式要求 `.bit`，不能使用 `.hex`；实际 JTAG 文件为 `build/board/ti60_board_top.bit`。

2026-09-30：以下接线、下载和验收流程已准备，当前尚无开发板，物理步骤全部未测。使用[验收模板](board_acceptance_template.md)记录实际值与原始日志。

正式工程为根目录 `ti60_board_top.xml`，唯一接口源为同目录 `ti60_board_top.peri.xml`。
Efinity 2026.1 的命令行接口流程按工程同名文件读取接口；不能把子目录接口存在或流程返回0单独当作接口验收。
应同时核查接口报告中3个PLL、1个JTAG、4路LVDS发送器和实际GPIO。

## 九路输入

依据 `Ti60F225A_V4_SCH.pdf` 第6、8、11页，所有下列信号为3.3V、按下接地、低有效。
旧手册/项目记录中KEY1=P14、KEY2=N14是错误的：P14/N14连接LED1/LED0；原理图的KEY1=P15、KEY2=N13。

| 动作 | 接点 | FPGA资源 | 封装脚 |
|---|---|---|---|
| 左 | J7-32 | GPIOL_11 | C5 |
| 右 | J7-34 | GPIOL_09 | A4 |
| 上 | J7-37 | GPIOL_04 | B3 |
| 下 | J7-38 | GPIOL_10 | B5 |
| 慢速 | J7-39 | GPIOL_06 | C3 |
| 射击 | J7-40 | GPIOR_13 | A12 |
| 技能 | SW1（原理图网络KEY1） | GPIOR_25 | P15 |
| 暂停/恢复 | SW2（原理图网络KEY2） | GPIOR_24 | N13 |
| 重开 | SW3（原理图网络KEY3） | GPIOL_03 | A3 |
| 整机复位，需要重新加载应用 | SW0（原理图网络KEY0） | GPIOL_07 | C4 |

六个外接按键各用10kΩ电阻上拉到板端3.3V，开关另一端接公共GND；板载键已有上拉。
原理图J7-35及G1—G4接地。不要把J7整排当作3.3V接口；其他脚包含不同电压和高速信号。
软件没有增加组合键、长按代替动作或减少动作数量。原厂通用GPIO占用已从板级包装移除，CPU内未使用的GPIO输入接0。
这是待实施的接线设计，尚未实际接线测量。首次连接须核对板卡丝印、连接器方向和实际板卡版本。

配置更新顺序：`configure_board.py` → `build_board.py --flow interface` → `--flow map` → `prepare_board_constraints.py` → `--flow pnr` → `--flow pgm`。
构建脚本的 `--efinity E:/Efinity/2026.1` 参数用于各工具阶段；生成约束必须检查映射后的实际端点。

## 游戏程序加载

采用原厂Sapphire USER1调试连接，将完整ELF加载到DDR的0x1000，再启动程序。
根目录四个启动ROM文件保留原厂版本。它们不含新游戏；配置FPGA位流不等于已经加载游戏。

1. 使用Efinity Programmer的JTAG模式配置经过时序验收的整机位流 `build/board/ti60_board_top.bit`，等待DDR校准与CPU复位释放。
2. 在所选下载包目录执行 `./start_debug.ps1`，使用Efinity附带且支持vexriscv的OpenOCD；脚本默认E:/Efinity/2026.1，可用 `-EfinityRoot` 指定安装位置。配置沿用原厂FT4232HL通道B、Ti60 TAP ID、USER1映射与cpu0.yaml，GDB端口3333，采用原厂debug_ti的800kHz，低于SDC的6MHz上限。
3. 在 `build/download/soc_game_live` 或 `build/download/soc_render_benchmark` 目录启动对应RISC-V GDB，执行 `source load.gdb`。
4. 脚本暂停CPU、加载ELF、回读比较段内容，然后从0x1000执行；加载后不要再次复位DDR。
5. 串口按BSP配置115200、8N1观察启动或错误日志，HDMI连接显示器。

每次更换应用先重新配置FPGA，再加载程序，以清除上个应用的显示所有权、缓存和外设状态。
`package_firmware.py`校验源文件及ELF/BIN哈希，只准备文件，不连接板卡。
仿真采用跳转ROM和预加载行为内存，不能证明此硬件下载路径已经成功；实际加载、串口与显示仍须到板验证。
本机OpenOCD已在不初始化适配器的条件下完成配置解析；这只验证命令与CPU配置可被工具接受。

## 首次验收顺序

先核对上电/复位、DDR校准和串口，再运行渲染对照，检查完整帧、无下溢及软硬件像素一致，最后运行交互游戏。
完成九个动作验证后，测试连续显示、重复帧数、输入响应和高负载帧时间。
板级HDMI时钟对与DDR时钟对相邻的工具告警须保留，最终用实板信号稳定性验证。

## 到板前准备的物料

| 物料 | 数量/用途 |
|---|---|
| 与实物板卡配套的电源 | 1；按收到的板卡标签/手册核实电压与极性，本记录不指定尚未核实的电源型号 |
| 可传数据的调试USB线 | 1；连接板载FT4232HL，核实实际USB接口形式 |
| 匹配板端接口的HDMI线和显示器 | 各1；显示器支持1280×720@60Hz |
| 常开瞬时按键 | 6；左/右/上/下/慢速/射击 |
| 10kΩ上拉电阻 | 6；各输入上拉到板端3.3V |
| 连接线、接线板或制作好的控制器 | 按六路信号、3.3V和公共GND准备 |
| 串口观察工具 | 115200、8N1；先按原理图/板卡标识确认UART对应通道 |

收到板卡先核对PCB版本、KEY1=P15/KEY2=N13与J7方向，再按前面的表接六路外键。3.3V供电点按实物资料确认，不能从未标注的J7脚推断。

## 可复制的首次加载命令

先用Efinity Programmer的JTAG模式加载 `build/board/ti60_board_top.bit`；确认DDR校准和启动状态，再打开两个终端。

终端1，在所选下载包目录：

```powershell
./start_debug.ps1 -EfinityRoot E:/Efinity/2026.1
```

终端2，在同一包目录，游戏示例：

```powershell
& 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gdb.exe' -x load.gdb
```

记录OpenOCD识别的TAP、CPU halt、load和compare-sections输出。若该工具链的实际GDB文件名不同，以工具安装目录中确认存在的RISC-V GDB为准。测速切到 `build/download/soc_render_benchmark`，先重新配置FPGA，再执行同样两条命令。

两份程序均由ELF加载启动。板载KEY0复位会重置CPU、DDR控制器和显示所有权；复位后按完整流程重新加载，不能只按continue假定原程序仍处于可执行状态。

测速时记录屏幕显示的RENDER/PRESENT FPS和串口原始日志；当前程序只有四帧/后续三帧统计，适用于初次链路和对照核验。最终长时间性能、容量与尾部帧时间仍需按原测试配置做专项板上实验，不能把初次结果当作长期验收。

## 2026-10-13 实板压力程序状态

2048对象压力场景的显示下溢已修复：空闲行缓冲开始预取时即保持显示读取优先级，覆盖行间消隐。原参数1280×720、核心158823529Hz及CPU并发保持不变。120秒记录3589帧，累计下溢/读取错误0，用户确认画面持续运动；取证后已恢复运行并再次确认帧号增长、错误为0。实测渲染51.218FPS、呈现30FPS，此结果不代表60FPS压力性能验收。

通过的BIT、ELF、硬件源输入、时序、读回和帧记录固定在[实板修复记录](../results/2026-10-13/display_underflow_fix/README.md)。此前本手册的“待实板验证”是历史准备阶段状态；六路外接按键与交互游戏仍不在本次压力程序验收范围内。
