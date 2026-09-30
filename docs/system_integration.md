# 系统顶层与DDR集成

日期：2026-09-21。当前完成CPU、绘图、显示扫描、共享总线与原厂DDR控制器的RTL集成。尚未形成可烧录的整板工程。

最新已增加[板级包装及源工程生成](../board/ti60f225/README.md)，将DDR/硬JTAG/串口与四路TMDS配置合并，并补入级联PLL和基础时钟关系。仅生成源码，外围资源、实际控制器引脚和完整时序仍未验收。本页后文的仿真/综合记录均为此前逻辑集成节点。

**后续更新**：独立74.25MHz显示域、APB/读数据跨域连接及TMDS编码已完成仿真与系统综合，最新接口和结果见[独立像素时钟与TMDS](display_clock_hdmi.md)。文末保留初次集成的验证记录和资源数字。

版本4已接入命令队列、批量场景、缓存及分块，之后又完成连续写合并与4项DDR队列并重新通过系统综合；当前资源见[进度](progress.md)，最新改动见[吞吐优化记录](throughput_tuning.md)，此前CPU场景运行证据见[场景流水线](scene_pipeline.md)。下文资源数字是较早集成节点的记录。

## 唯一连接与模块边界

- `rtl/system/graphics_soc.v`：实例化Sapphire、Engine、显示寄存器/扫描器和共享互连。CPU、Engine、显示占用读端口0/1/2，CPU和Engine占用写端口0/1。
- `rtl/system/ti60_graphics_top.v`：连接上述系统与原厂`ddr3_top`。DDR接口为28位地址、128位数据、4位ID；CPU的32位地址和8位ID先经过范围检查和ID保存，不直接截断。
- `rtl/system/system_reset.v`：管理DDR校准与系统启动，运行期复位覆盖整个共享存储通路。

APB地址为Engine `0xf8100000`、显示 `0xf8101000`、版本5新增输入/调度/计数平台区`0xf8102000`。B/R响应、AXI属性、UART、SPI、GPIO和硬JTAG信号全部显式连接；未使用的CPU输入具有确定值。新顶层使用`default_nettype none`。

`soc_display_tb.sv`直接实例化`graphics_soc`，不再另外维护一套CPU/绘图/显示连接。仿真使用该IP的ModelSim网表和行为内存；综合使用同一IP的综合网表和原厂DDR控制器。

## 时钟与启动

DDR保持原厂`ASYN_AXI_CLK=0`配置，CPU、Engine与共享AXI使用100MHz `core_clk`；显示使用独立74.25MHz像素域。DDR和校准时钟由接口层提供，沿用参考工程的400MHz配置及相位要求。

启动顺序：

1. 外部复位有效或任一系统/像素PLL未锁定时，立即关闭总线并复位CPU、DDR控制器和显示域。
2. 外部复位解除经过两个`core_clk`边沿同步，再保持DDR复位300000周期，即100MHz下3ms。此保持时间沿用原参考顶层的计数值。
3. DDR控制器退出复位并自行校准；CPU继续保持复位。
4. `cal_done`经过两级采样后释放CPU异步复位；等待Sapphire的系统和内存复位输出均解除，再开放图形系统和共享总线。

运行中，CPU/JTAG引起的系统复位、内存域复位或校准状态丢失会重新复位DDR、CPU和图形系统，然后走完整启动顺序。不能仅清空仲裁器而保留DDR在途事务。校准丢失在同步后响应，PLL失锁通过异步复位立即响应。

这属于整系统重启：软件必须重新初始化图面、素材和寄存器，旧完成令牌与帧号失效，不承诺保留DDR内容或继续未完成命令。CPU固件仍采用参考系统的启动方式；本轮没有制作SPI下载包。

## 显示与约束边界

顶层接收独立`pixel_clk`及`pixel_pll_locked`，导出RGB、DE、HSYNC、VSYNC以及四路TMDS并行字。内部扫描器的pixel_ce固定为1，每个像素时钟前进一步。

像素域与存储域的握手、数据缓冲和TMDS编码已完成。下一步接入Efinity高速IO接口层并建立对应PLL、管脚和时序约束。当前综合没有套用旧参考工程中已发现问题的SDC，也没有通过设置宽泛假路径掩盖跨域路径。

AXI模型验证仍不覆盖物理DDR训练、窄读字节通道、缓存同步、电气时序和显示器兼容性。当前缩小图面的仿真内存布局不能直接作为板级帧缓存布局。

## 复现

在`Engine`目录执行：

```powershell
# 已存在与源码一致的soc_display_smoke固件时可直接运行；否则按frame_ownership.md先构建固件。
python -X utf8 scripts/simulate_soc.py --app soc_display_smoke
python -X utf8 scripts/build_system.py --efinity E:/Efinity/2026.1
```

第一条命令检查新增启动/联动复位边界，并在正式系统连接上运行原有两次绘图、发布和呈现程序。它不重跑Alpha穷举或全部绘图向量。

第二条只执行map综合。它在`build/system_synthesis/source/`建立必要源码副本，保留原厂DDR和Sapphire实现不变；使用原厂引导ROM，记录输入SHA-256。它不会下载开发板，也不生成可用的整板位流。

结果集中在`build/soc_display_simulation/`和`build/system_synthesis/`，包含日志、波形或综合报告及`summary.json`，不另建完整工程归档。

## 初次集成结果（增加独立像素域之前）

- 启动与复位检查通过：`SYSTEM_RESET_PASS checks=80`，覆盖校准延迟、CPU/内存复位不同步解除、运行期CPU或内存复位、校准丢失及异步复位。80为各阶段采样检查次数，不是80次完整CPU运行。
- 正式系统内核上的CPU联合仿真通过：`SOC_DISPLAY_PASS cycles=224948 publishes=2 pixels=26624 frames=1/2/23 engine_reads=1024 display_reads=3408 cpu_reads=240`。验证两次绘图/发布、输出像素、后台写入范围和行尾保护区；帧计数包含重复显示，不是FPS。
- ModelSim编译及上述仿真均为零错误、零告警。
- Efinity 2026.1完整系统map通过，约102秒；输入源码在构建期间未变。资源为15531 LUT4、12627 FF、3153 ADD、30 DSP48、4 DSP24、78 RAM10和716 SRL8。

综合输出含165条`WARNING`记录（含告警汇总行），涉及原厂参数声明、截断、未连接/未驱动信号与优化等，未屏蔽或修改原厂实现。另有顶层`jtag_update`综合后无负载告警：源码已明确连接到Sapphire的`jtagCtrl_update`，本轮没有做硬JTAG实测。详细信息保留在`ti60_graphics_top.map.out`和`ti60_graphics_top.warn.log`。

本结果证明这些模块可以一起综合，未证明原厂IP告警全部无影响，也未进行布局布线、约束完整性或实板验收。原有渲染算术、裁剪向量及独立仲裁回归本轮没有重跑。
