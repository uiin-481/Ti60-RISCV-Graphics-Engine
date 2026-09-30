# 矩形复制与硬件裁剪

日期：2026-09-21。完成电脑侧功能验证，未进行实板、DDR带宽或HDMI验收。

本文保留版本2阶段的实现和验证记录，以下旧版C示例仅对应本阶段归档源码。当前接口为版本4，调用规则见[协议](protocol.md)；最新直接复制改为256字节分组和连续写突发，见[连续写合并与DDR队列](throughput_tuning.md)。

## 实现

`Engine.v`现在通过`rect_engine.v`锁存命令、验证图面和源/目标窗口、计算联合裁剪，然后选择填充或复制通路。填充仍使用原有16拍突发模块。新增`copy_axi128.v`每块先读取最多8个RGB565像素，再以128位写拍和字节掩码写入目标；按源页边界和目标拍边界拆分。

源、目标行跨度独立。负坐标、超出图面右/下边界、零尺寸和完全不可见矩形均按半开区间处理。裁剪发生在RTL中，C驱动只提交原始图面和坐标。

同一行跨度的重叠复制按地址关系选择正向或反向行/块顺序，保持源快照结果。相交地址包围区使用不同跨度时返回`BAD_OVERLAP`，并且不发AXI请求；这是完整方案7.5和任务T048已允许的支持边界。本轮没有实现DDR临时区或CPU代做路径。

共享互连扩展为CPU和Engine两个读写主口，读、写各自轮询仲裁，各允许一笔在途事务。AR归属一直保持到最后一拍R完成，CPU与Engine的完整ID分别恢复。显示DMA尚未加入。

当前是功能基线。复制采用窄读，每个R拍有效载荷为2字节，尚未实现连续128位读取后的重排流水线；不能以128位端口宽度推断复制吞吐率。

原厂DDR控制器声明了ARSIZE端口，但实际总线控制逻辑是加密RTL。本轮使用行为从端；接入物理控制器前仍需确认其ARSIZE=1窄读及返回字节通道行为，不能仅凭端口存在就认定已验证。

## 接口

寄存器版本升为`0x00020000`，CAPS为`0x13`。新增源窗口、源/目标图面宽高、32位有符号源/目标坐标；原SRC/DST现在指图面左上角。详见[接口与渲染语义](protocol.md)。旧寄存器语义不再使用，正式驱动会检查版本。

```c
engine_surface_t src = {source_address, source_width, source_height, source_stride};
engine_surface_t dst = {destination_address, destination_width, destination_height, destination_stride};
engine_set_source_window(engine, source_first, source_limit);
engine_set_window(engine, destination_first, destination_limit);
engine_rect_submit(engine, ENGINE_OP_COPY, &dst, x, y, &src, sx, sy,
                   width, height, 0, &token);
```

调用方仍须检查各函数返回值和最终RESULT，并在系统定义的缓存发布/获取协议下使用源、目标内存。`engine_fill_submit`把给定矩形描述为一个图面，通过相同入口提交；需要填充裁剪时使用`engine_rect_submit`和`ENGINE_OP_FILL`。

## 测试结果

| 项目 | 结果与范围 |
|---|---|
| 软件参考 | 原10项测试通过 |
| 原填充回归 | 85组通过，接口按图面描述更新；634突发、8288写拍、633响应，31533测试台周期 |
| 复制/裁剪回归 | 121组通过，7587读拍、1199写拍；固定随机种子20260921，每例比较全部64KiB内存 |
| 共享互连 | 121项通过；覆盖双读/双写竞争、完整ID、背压、地址与错误处理、复位 |
| CPU联合仿真 | 三条命令：35×7填充、负坐标裁剪复制、同图面重叠搬运；C程序和测试台独立回读均通过 |
| CPU总线证据 | `SOC_PASS cycles=815872 reads=2316 cpu_write_beats=4850 engine_write_beats=115 contention_cycles=102 engine_read_beats=512 read_contention_cycles=77` |
| 加速器单模块综合 | Ti60F225/I3：4040 LUT4、2294 FF、1610 ADD、20 DSP、0 RAM |
| 共享互连单模块综合 | 647 LUT4、165 FF、92 ADD、0 DSP、0 RAM |

复制向量以原有`reference_renderer.draw`为结果来源，没有让参考结果调用RTL实现。覆盖源/目标不同字节偏移、跨4KiB、最小源授权窗口、独立跨度、上下左右/斜向重叠、源与目标联合裁剪、INT32_MIN/MAX、空矩形、错误图面/窗口/跨度、32位地址溢出、不支持的别名、R/B错误和错误ID。测试还检查背压时地址/数据稳定、忙时修改影子寄存器不影响执行，以及读突发中协调复位后重新提交。

R错误测试确认已发读突发被排空且本块未写，B错误测试确认只写当前块、没有继续发下一块。发生错误前已经完成的写入不会回滚。

CPU使用原厂Sapphire ModelSim导出模型执行RV32IM程序。裁剪复制从`0xa002`图面取像素，写入`0xb006`图面；提交的目标坐标为(-3,-1)、源坐标为(2,1)、请求35×9，实际复制32×8。之后把目标图面内32×8区域移动到(3,1)，验证重叠搬运。CPU另有连续内存读请求，与Engine产生77个周期的读竞争。串口报告`SOC_RENDER_PASS token=00000003`。

这些周期包含启动、CPU参考检查、缓存操作和串口传输，不是绘图性能基准。综合仅运行map；Engine保留2条工具/循环变量优化告警，互连保留9条函数局部信号优化告警。没有新的板级布局布线或时序通过结论。

## 复现与归档

在Engine目录执行：

```powershell
python -X utf8 scripts/run_checks.py
python -X utf8 scripts/simulate_copy.py
python -X utf8 scripts/simulate_shared_axi.py
$riscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $riscvCompiler --app soc_fill_smoke
python -X utf8 scripts/simulate_soc.py
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1 --top axi_ddr_shared
```

`soc_fill_smoke`程序现已扩展到填充、复制和重叠测试。产物分别位于`build/results/`、`build/copy_simulation/`、`build/shared_axi/`、`build/soc_simulation/`和两个综合目录。复制向量在`build/copy_fixtures/`，通过记录保存源码/向量/波形哈希。本轮归档目录为`results/2026-09-21/copy_clipping/`，保留此前阶段归档。

下一步补颜色键与全局Alpha；Alpha需要读取目标背景，应在现有读仲裁和块缓冲结构上扩展，并使用既有RGB565整数混合参考进行比对。显示、命令队列、系统帧协议和性能基线仍未完成，M5整体不能勾选通过。
