# CPU与Engine共享AXI互连

日期：2026-09-21。本轮完成可综合互连、独立协议仿真及真实Sapphire CPU模型联合仿真；没有接入物理DDR控制器或开发板。

本页验证表保留两读两写及复制阶段的记录。当前CPU程序已增加颜色键和Alpha，互连源码未改；最新五命令执行结果见[颜色键与全局Alpha](key_alpha.md)。

## 接口与范围

`rtl/bus/axi_ddr_shared.v`接收CPU和Engine的两个128位写主口，以及CPU和Engine的两个128位读主口，输出一个完整AXI从端接口。读写可并行，每个方向最多一笔在途事务。Engine复制读口已接入独立的轮询读仲裁，归属保持至RLAST握手。显示DMA尚未接入。

| 接口 | 地址 | ID | 数据 | 连接约定 |
|---|---|---|---|---|
| CPU写 | 32位 | 8位 | 128位 | 打包输入的低位端口0 |
| Engine写 | 原28位，接入时零扩展为32位 | 原4位，接入时零扩展为8位 | 128位 | 打包输入的高位端口1 |
| CPU读 | 32位 | 8位 | 128位 | 打包输入的低位端口0 |
| Engine读 | 原28位，零扩展为32位 | 原4位，零扩展为8位 | 128位 | 打包输入的高位端口1 |
| DDR | 28位 | 4位 | 128位 | 一个AW/W/B和一个AR/R接口 |

地址使用直接映射：CPU的`0x8000`和Engine的`0x8000`都表示DDR本地字节地址`0x8000`，没有减去BSP中的程序起始地址`0x1000`。互连接受范围是`[0x00000000, 0x10000000)`，即资料中的256MiB物理容量。更大的Sapphire解码窗口不意味着存在更大内存；超出本地窗口的请求返回DECERR，不会截取低28位访问其他位置。Engine自身的窗口寄存器继续限制每条绘图命令的可写区域。

## 事务规则

1. **写仲裁**：空闲时按轮询选择AW，锁存地址、属性、原始ID和主口编号。DDR接受AW后才传输该主口的W；直到该主口接受B才释放写通道。一个主口等待B时，另一个主口的W不会穿插进来。此策略不按QoS抢占，也不承诺硬实时带宽。
2. **ID映射**：每个方向只有一个在途事务，因此DDR侧ID固定为0。响应返回时恢复锁存的完整8位ID并只发送给原请求主口。原ID的高4位不会丢失。DDR响应ID不为0时，向原请求方返回SLVERR。
3. **响应与属性**：正常响应保留DDR的BRESP/RRESP，包括SLVERR和DECERR。锁存并转发cache/prot/qos；当前仅接受非独占INCR事务，支持1—256拍、每拍1—16字节及非对齐首地址。当前模块不支持FIXED、WRAP或独占事务，这些请求在本地以DECERR终止。
4. **范围检查**：使用33位末地址计算，同时检查物理窗口和4KiB边界。非对齐首拍按AxSIZE对齐后的地址计算突发末界，避免把合法的页末窄传输错误拒绝。拒绝的写请求消费AWLEN+1拍W后返回B；拒绝的读请求返回ARLEN+1拍零数据及DECERR。
5. **背压与复位**：地址一经接收就锁存，停顿期间保持载荷。W/B/R通道随握手传递。复位要求CPU、Engine、互连和DDR接口协调复位，不能只清互连却保留DDR旧响应。已完成的内存写入不会因复位回滚；没有事务超时或独立取消机制。

主口必须遵守AXI握手、WSTRB和WLAST规则；下游必须按约定返回完整R突发。本模块不是任意故障主从设备的协议修复器。事务级仲裁也不自动解决CPU缓存一致性和同一区域的数据所有权。

协议依据：[Arm AMBA AXI/ACE规范IHI0022H](https://developer.arm.com/-/media/Arm%20Developer%20Community/PDF/IHI0022H_amba_axi_protocol_spec.pdf)。平台位宽与容量依据见[平台核实记录](platform.md)。

## 验证与复现

在Engine目录执行：

```powershell
python -X utf8 scripts/simulate_shared_axi.py
$riscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $riscvCompiler --app soc_fill_smoke
python -X utf8 scripts/simulate_soc.py
python -X utf8 scripts/run_checks.py
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1 --top axi_ddr_shared
```

独立测试使用`sim/axi_ddr_shared_tb.sv`；联合测试使用`sim/soc_fill_tb.sv`。两者通过同一个`sim/axi_shared_bus.svh`实例化互连与单AXI从端内存模型。模型使用稀疏字节内存，允许检查物理窗口末端；联合测试把程序加载到低64KiB初始区。模型会检查突发边界、WLAST和字节写掩码，但不模拟DDR校准或物理时序。

| 检查 | 本轮结果 |
|---|---|
| 互连独立测试 | `SHARED_AXI_PASS checks=121 grants=54 simultaneous_requests=1 read_write_overlap=313 read_contentions=1` |
| 覆盖内容 | 两路写竞争、并行读写、完整ID恢复、AW/AR属性、五通道背压、稀疏字节掩码、非对齐窄传输、256拍、物理末端、越界别名/回绕/跨页、拒绝不支持属性、B/R错误及错误ID、AW/W/B/R阶段联动复位 |
| CPU联合仿真 | `SOC_PASS cycles=815872 reads=2316 cpu_write_beats=4850 engine_write_beats=115 contention_cycles=102 engine_read_beats=512 read_contention_cycles=77` |
| CPU运行内容 | C驱动提交填充、裁剪复制和重叠搬运；CPU并发读写及缓存失效后回读；UART与测试台分别确认结果 |
| 原有回归 | 10项软件测试、85组填充RTL向量通过；634个突发、8288个数据拍、633个响应，差一笔响应来自原测试中的在途复位 |
| 仿真诊断 | 独立互连与CPU联合仿真编译、运行均为0错误、0告警 |
| 互连单模块综合 | Efinity 2026.1、Ti60F225/I3：647 LUT4、165 FF、92 ADD、0 RAM、0 DSP |
| 综合告警 | 9条EFX-0200，列出`request_valid`函数及局部信号被移除；保留原始报告，不宣称零告警或已完成布局布线 |

`checks`是已完成的读/写请求校验及指定复位检查数量，不是随机种子数量。`simultaneous_requests`统计授予AW时两路同时有效的次数；`read_write_overlap`与`contention_cycles`是各自测试台的周期统计。CPU周期数包含启动、程序和串口输出，不能当作绘图带宽。

工作结果分别位于`build/shared_axi/`、`build/soc_simulation/`、`build/shared_axi_synthesis/`和`build/results/`。两写一读阶段归档在`results/2026-09-21/shared_axi/`；当前两读两写及复制版本归档在`results/2026-09-21/copy_clipping/`。

## 下一步

矩形复制、硬件联合裁剪、同跨度重叠搬运、颜色键与全局Alpha已完成，详见[颜色键与全局Alpha](key_alpha.md)。下一步接入显示读取并验证双缓冲。当前单在途互连是功能基线；显示带宽和后续并发优化需要用实际负载测量，不能由本轮通过结果推断已满足60FPS。

正式板级顶层、DDR校准后的复位释放、约束完整性、下载启动、实际缓存维护和HDMI仍待后续集成与实板验证。原厂参考工程保持原样，本轮没有产生可上板验收的新系统位流。
