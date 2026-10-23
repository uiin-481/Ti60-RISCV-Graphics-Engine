# 平台核实记录

日期：2026-09-21。证据来自当前资料包的文档与源码；未确认实物型号、连接状态或上板结果。厂商资料保持原样，不把历史生成物当成本机重建结果。

**当前集成进展**：原厂参考顶层仍保持原样。新建的`rtl/system/ti60_graphics_top.v`已通过显式位宽、共享仲裁、完整响应/属性连接和校准后启动处理下文第1—5项中的系统连接问题；CPU仿真复用该系统内核。独立像素域、跨域握手与TMDS并行输出已实现，下一步为HDMI高速IO接口、PLL/管脚和整板约束，见[独立像素时钟与TMDS](display_clock_hdmi.md)。物理DDR、窄读、缓存同步及板级时序仍待验收。下文的“当前顶层”指本节审查的原厂参考顶层。

## 已查阅的资料

资料包根目录为`../../Ti60F225_DemoBoard_v4/`。

| 项目 | 本地证据 | 当前结论 |
|---|---|---|
| FPGA | `TI60F225I3-V4 DEMO板软硬件设计说明-260813-1.pdf`，实际PDF第7页；SoC工程XML | 文档为Ti60F225I3；Engine使用Ti60F225/I3，仍需核对实物 |
| DDR器件 | 同一PDF第24—26页 | MT41J128M16JT-125，16位，2Gb，即256MiB；不是SoC配置中的大地址解码窗口容量 |
| DDR实现 | PDF第26页；SoC例程`rtl/ddr3_controller/` | 使用软核控制器；文档给出此板控制器最高800Mbps数据率，不能把器件1600Mbps额定值当项目实测 |
| DDR本地AXI | SoC例程`rtl/ddr3_controller/ddr3_parameter.vh` | 128位数据、28位地址、4位ID，单rank、14位行、10位列、3位bank |
| 参考时钟 | 同一参数文件、顶层及`sdc/ddr3.sdc` | `ASYN_AXI_CLK=0`，用户总线随core_clk；约束core_clk为100MHz、SDRAM为400MHz，属于工程配置 |
| 控制接口 | 顶层`soc u_sapphire_soc`和`ip/soc/soc.v` | 开放APB3用户接口；PADDR为16位，PWDATA/PRDATA为32位，带PREADY/PSLVERROR |
| CPU配置 | `ip/soc/settings.json`、BSP `include/soc.h` | 单核，指令/数据缓存各4KiB；BSP给出100MHz、64字节缓存行；尚未验证缓存同步 |
| APB地址 | BSP `include/soc.h` | 用户APB窗口为0xf8100000，长度0x10000；这是参考系统映射，Engine驱动通过参数接收基址 |
| CPU链接 | BSP `linker/default.ld` | 程序从0x1000开始，124KiB RAM布局；最终帧缓存分配必须避开程序、栈、素材和状态区 |
| HDMI | PDF第23—24页；`03_hdmi_tx_demo/hdmi_tx_demo_v2/` | 高速IO实现TMDS，资料说明差分P/N对调及Common Mode Driver设置；所查示例时序模型为C4，需要按实板I3与管脚核实 |

SoC参考工程：`08_ti60f225_soc_demo/09_Ti60F225_hardjtag_demo/par/ddr_demo_ti60/ddr_demo_ti60.xml`。它记录Efinity 2025.2.288.3.8、Sapphire 3.3.0；现已在Efinity 2026.1.132.4.5的独立工作副本完成综合、布局布线和位流生成。原厂文件保持不变，未重新生成Sapphire IP。重建发现67条时序约束告警，不能视为完整时序验收，详见[电脑侧验证记录](computer_validation.md)。

## 必须处理的集成问题

1. **APB连接位宽**：`rtl/ddr3_example_top.v`第438—446、466—479行连接了`apb_paddr/apb_pwdata/apb_prdata`等名字，但本文件没有显式声明这些总线。按Verilog隐式网络规则会形成标量连接。正式顶层应显式声明与端口一致的位宽，并使用`default_nettype none`。
2. **AXI地址和ID映射**：`ip/soc/soc.v`导出32位地址、8位ID，DDR参数为28位地址、4位ID。当前顶层直接相连。必须查明CPU有效地址范围、ID使用和映射规则，不能依赖隐式截断接入多个主端口。
3. **响应和属性连接**：CPU的`io_ddrA_b_payload_resp`在顶层第401行悬空；部分控制器cache/prot网络也未见有效驱动。集成时必须明确响应及属性值，错误不能在CPU侧丢失。
4. **共享DDR尚未实现**：当前顶层直接把CPU DDR口接到控制器；虽然工程列表包含`Axi_Mux.v`，该顶层没有实例化它。存在源文件不表示已经具备CPU、渲染、显示三主端口仲裁。
5. **启动与复位**：DDR侧有延迟复位和`cal_done`，CPU释放复位使用另一条件。需要确定DDR校准完成前CPU执行与访存路径，统一系统复位和在途事务处理。
6. **缓存与地址保护**：BSP有`data_cache_invalidate_address/all`示例，但尚未在实板验证共享区域的发布/回读语义。`SYSTEM_DDR_BMB_SIZE=0xe0000000`是解码窗口，不能证明物理DDR具有该容量。
7. **时序约束完整性**：本次布局布线报告确认部分时钟、JTAG和IO约束未生效，并有未替换的时钟周期占位符。有效约束内裕量为正不能说明未约束路径通过，正式顶层需要重建完整约束。
8. **复制窄读接入**：当前复制通路使用ARSIZE=1、每拍一个RGB565像素。原厂`axi4_bus_ctl.v`有ARSIZE端口，但实现为加密RTL；本轮行为从端验证不能替代实际控制器对窄读和返回字节通道的验证。

后续CPU联合仿真已改为通过`axi_ddr_shared`访问单AXI行为内存，验证固定填充、CPU并发写、完整ID恢复以及BSP缓存失效/回读通路。上述第2—4项在独立互连与仿真布线中已处理，原厂板级顶层仍保持原样；尚未形成适用于实板共享DDR的通用缓存维护接口。参考SoC另导出32位的`io_ddrMasters_0`用户主口，在现有板级顶层未连接；不能把它误认为Engine已有的128位DDR直连主口。

以上是源码审查发现，不等于已定位所有参考工程问题，也不表示厂商历史位流在其原环境中不能运行。

## 本次确定的模块边界

- Engine控制口采用APB3，地址为窗口内偏移；数据口采用DDR本地128位AXI4读写口，28位字节地址、4位ID。
- Engine填充主口固定ID为0；共享互连分别保存CPU/Engine请求的完整ID，向DDR使用ID0，返回时恢复原ID，详见[共享AXI互连](shared_axi.md)。
- 模块没有地址别名转换，也没有CPU地址到DDR偏移的隐式映射。驱动目的地址必须由最终内存图计算，仿真中的0x100等地址不得用于板级分配。
- 当前已接入CPU、Engine、显示三路读仲裁及原厂DDR控制器，已有系统RTL顶层、独立像素域和TMDS编码；HDMI高速IO接口、通用缓存维护和整板接口约束尚未完成。不存在已可烧录的本项目位流。
- 原厂文件未复制到新RTL中。接口布局依据上述本地资料确定；DDR、Sapphire及其他第三方IP的授权与最终复用清单待板级集成确认。

无板阶段已完成四种绘图操作、独立像素域扫描、CPU跨域帧发布、TMDS编码以及共享DDR的系统RTL连接。后续重点为高速IO接口、PLL/管脚、时序约束以及CPU/硬件双向实板校验。
