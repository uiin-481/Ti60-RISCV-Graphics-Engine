# 板级时序约束整理

后续资料核对已补齐JTAG：采用配套参考工程6 MHz配置，重新生成接口通过，现有12个时钟，无缺失引用。四个板载按键引脚与极性也已确认，见[资料核对](board_manual_findings.md)。下文11时钟/JTAG未知描述保留为此前节点记录。

日期：2026-09-21。当前状态为约束草稿，不是布局后时序通过。

## 本轮完成

新增`scripts/prepare_board_timing.py`。对当前源工程重新执行Interface Designer，接口生成通过；从本次`.pt.sdc`整理出独立`board_timing.sdc`，工程只引用这一份SDC，移除先前单独源时钟SDC的引用，避免同名时钟叠加。原厂目录没有修改。

生成器保留工具给出的全部有效输入/输出延迟，以及PLL时钟周期和串行快钟相位；将已知物理25 MHz输入的周期明确设为40 ns。已定义11个时钟，有效语句中的占位符为零。JTAG延迟引用的`jtag_tck`仍未定义，清楚记录为阻塞项，没有假设它的频率。生成SDC尚未经过PNR/STA解析验收。

依据本机Efinity 2026.1官方文档`gloss-pt.sdc.html`及`tim-get-pt-sdc.html`：`.pt.sdc`是会被工具覆盖的模板，应将其有效同步接口约束复制到自己的SDC，并填写实际非同步接口参数。现有`board/ti60f225/clocks.sdc`仅是源工程初始约束；运行本脚本后不再叠加它。自动PLL周期保留工具精度，不由脚本重新推导或擅自引入PLL间相位假设。

## 复现

在Engine目录运行：

```powershell
python -X utf8 scripts/prepare_board.py
python -X utf8 scripts/prepare_board_timing.py --efinity E:/Efinity/2026.1
```

当前默认读取board.json中有来源的6 MHz配置；改变调试速度时，第二条命令加`--jtag-hz 实际频率Hz`并同步调整调试器。重新运行源工程生成器会重新生成工程配置，因此需随后重新整理时序。脚本检查源文件哈希，拒绝处理已过期的源工程。

输出位于`build/board_source/`：`interface_summary.json`记录工具返回码，`board_timing.sdc`为独立约束，`timing_summary.json`记录时钟、未知外部IO模板、缺失时钟、阻塞项和哈希。`manifest.json`同步标记接口已检查、时序未完成。

## 不能省略的下一步

1. 确定9路控制器的物理引脚、输入电平和有效极性，以及实际JTAG时钟上限。当前全部按钮配置仍为空。
2. 按实际使用关系审查异步输入和外部GPIO/UART/DDR复位端口，不能将模板中的未知外部延迟统一填零。
3. 板级顶层综合后核对CDC寄存器的实际名称和端点，再添加有依据的例外/数据稳定窗口约束。需要审查的自有跨域结构如下。

| RTL位置 | 跨域结构 | 约束注意事项 |
|---|---|---|
| graphics_soc/display_control | request_sync、response_sync两级事件同步；request_hold/response_hold在握手期间保持 | 只处理实际跨域入口；保持载荷需要单独限制到达时间，不可整域切断 |
| graphics_soc/display_memory | request_sync、complete_sync及整突发双时钟RAM | 控制同步链后级应保留时序；RAM在完成交接后才读，需检查映射后存储与控制路径 |
| graphics_soc/urgency_sync | 显示紧急信号两级同步到核心 | 仅首级是异步入口 |
| graphics_soc/platform | 按钮sync1/sync2 | 根据外部异步输入处理首级；消抖不代替同步时序审查 |
| graphics_soc/pixel_reset_release、startup | 异步置位/同步释放及校准同步 | 单独审查复位恢复/撤销及同步器连接 |

表中是RTL实例路径，板级包装还带`graphics/`前缀，不能未经工具匹配就作为SDC端点。Sapphire与DDR原厂跨域结构也需纳入最终检查；本表不是全设计CDC验收报告。

4. 解决上述条件后，运行板级综合、布局布线、约束覆盖检查及关键路径报告。目前没有新的WNS/TNS结论。已有HDMI/DDR邻近引脚噪声警告仍需硬件确认。

本轮没有修改功能RTL，没有重复渲染仿真或系统综合，也没有通过虚构引脚/频率启动不可信的布局布线。
