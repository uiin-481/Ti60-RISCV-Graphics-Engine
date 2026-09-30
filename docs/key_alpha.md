# 颜色键与全局Alpha

日期：2026-09-21。本文保留颜色键与全局Alpha接入时的版本3阶段记录，彼时接口为`0x00030000`、CAPS为`0x1f`。当前接口已为版本4，见[协议](protocol.md)；最新连续写合并及182组向量结果见[连续写合并与DDR队列](throughput_tuning.md)。下文旧资源和事务数量不代表当前构建。

## 绘图规则

| 操作 | 处理规则 |
|---|---|
| FILL | 使用COLOR填充裁剪后的目标矩形 |
| COPY | 复制裁剪后的源像素 |
| KEY | 源像素等于KEY时保留目标，其余直接复制；FLAGS必须为0 |
| ALPHA | 使用0—255全局Alpha；FLAGS bit0为1时先按KEY跳过透明像素 |

KEY按完整16位RGB565值比较。每个颜色分量计算`floor((src*a + dst*(255-a) + 127)/255)`，R/B使用5位、G使用6位，每层混合后写回RGB565。图层顺序由命令提交顺序决定。

Alpha=0在操作、标志和尺寸验证后直接成功，不访问内存，也不校验不再使用的地址、窗口和跨度。Alpha=255直接复制未被颜色键跳过的像素，不读取背景。Alpha=1—254只读取需要混合的目标像素。单个块全部命中颜色键时，只读源，不发出背景读或写请求。

所有源读取、背景读取、计算和写回沿用同一块缓冲，每块最多8个像素。源采用ARSIZE=1的1—8拍突发，背景采用ARSIZE=1的单拍请求，写入采用128位对齐单拍和精确WSTRB。坐标裁剪、独立跨度与同跨度重叠的支持范围沿用[复制阶段](copy_clipping.md)的规则；相交包围区采用不同跨度仍明确报BAD_OVERLAP。

源或背景读错误时排空已接收的读突发，当前块不写；写响应错误时停止后续块。此前已经完成的写入不回滚。命令期间，外部不得改写源或目标图面。

## 接口与调用

在原图面、坐标和授权窗口寄存器之外新增KEY=0x70、ALPHA=0x74、FLAGS=0x78，全部在提交时锁存。KEY高16位、ALPHA高24位和FLAGS除bit0外必须为0，否则APB写入被拒绝。非ALPHA操作带FLAGS bit0则在执行前返回BAD_OP。详见[接口协议](protocol.md)。

当前`engine_rect_submit`在COLOR后依次接收`key, alpha, use_key, token`，驱动检查版本3接口。以下仅展示参数，实际程序必须检查提交返回值、等待令牌并检查RESULT：

```c
/* 颜色键复制。 */
engine_rect_submit(engine, ENGINE_OP_KEY, &dst, x, y, &src, sx, sy,
                   width, height, 0, 0xf81f, 255, 0, &token);
/* 全局半透明，颜色键仍保留透明区域。 */
engine_rect_submit(engine, ENGINE_OP_ALPHA, &dst, x, y, &src, sx, sy,
                   width, height, 0, 0xf81f, 128, 1, &token);
```

每次命令前应完成源数据的缓存发布；CPU读取目标前按平台要求失效缓存。驱动内的I/O顺序屏障不能代替这些操作。背景读取受目标窗口约束，当前目标窗口代表允许引擎读写的后台图面。

## 验证结果

| 项目 | 本轮结果 |
|---|---|
| RGB565混合算术 | 1,048,576组通过：64×64种分量输入与256个Alpha，覆盖全部绿色组合及所有红/蓝组合 |
| 渲染通路 | 178组通过；每例比较全部64KiB内存，包括透明区域、行填充和范围外保护字节 |
| 渲染总线统计 | 25095读拍、2573写拍，包含成功、错误注入和复位用例 |
| 原填充回归 | 85组通过；634突发、8288写拍、633响应，31533测试台周期，包含一次在途复位 |
| 原软件参考与素材 | 10项通过 |
| Sapphire CPU联合仿真 | 实际执行RV32IM程序，5条命令通过，UART报告`SOC_RENDER_PASS token=00000005` |
| 加速器单模块综合 | Efinity 2026.1，Ti60F225/I3，map通过；4561 LUT4、2367 FF、1705 ADD、22 DSP48、4 DSP24，无RAM |

算术测试直接按整数乘加后除以255计算期望值；RTL采用等价的加法与移位实现除法。对分子合法范围内的全部输入完成了穷举，不以RTL中的位运算生成期望值。

渲染测试使用既有Python参考渲染器生成图像，覆盖部分/全部颜色键命中、Alpha=0/1/2/63/127/128/192/254/255、颜色键先于混合、裁剪、重叠、随机矩形、背景RRESP/RID错误和混合写响应错误。端点用例还核对源读、背景读和写拍数量，确认透明像素确实跳过了相应访问。原复制的边界、4KiB拆分、地址错误、背压稳定和联动复位检查仍在同一套向量中。

CPU程序保留原来的填充、负坐标复制和重叠搬运，随后把两张不同素材依次绘制到同一目标。第一次颜色键复制后回读，第二次启用颜色键并以Alpha=128叠加后再次回读；偶数像素透明、奇数像素发生可观察的颜色变化，并检查目标前后的保护区。测试台再次从行为内存独立计算最终像素。

```text
SOC_PASS cycles=820192 reads=2424 cpu_write_beats=4948 engine_write_beats=117
contention_cycles=52 engine_read_beats=532 read_contention_cycles=26
```

编译与仿真均零错误、零告警。综合本次有8条告警：1条使用XML文件列表的工具提示，1条原填充循环变量移除，以及6条混合函数局部信号移除；未出现位宽截断或锁存器告警。`Engine.warn.log`会累积历史运行，判断本轮告警应读取最后一个启动段。

共享互连源码未改，178组渲染和CPU联合仿真均经过该互连；本轮没有重复其已经通过的121项独立检查或单模块综合。通过检查后没有额外增加随机种子或重复运行。

## 复现和产物

在Engine目录执行。综合会由工具更新工程XML，因此放在记录最终源码哈希的`run_checks.py`之前：

```powershell
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1
python -X utf8 scripts/run_checks.py
python -X utf8 scripts/simulate_copy.py
$riscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $riscvCompiler --app soc_fill_smoke
python -X utf8 scripts/simulate_soc.py
```

`simulate_copy.py`保留原脚本入口，现同时执行混合算术穷举与178组渲染回归。`soc_fill_smoke`现执行5条命令。生成物在`build/copy_simulation/`、`build/copy_fixtures/`、`build/results/`、`build/platform_software/soc_fill_smoke/`、`build/soc_simulation/`和`build/synthesis/`。

本轮源码、向量、固件、日志、波形和综合报告归档于`results/2026-09-21/key_alpha/`，`validation.json`记录文件SHA-256及验证范围。此前阶段归档保留原样。

## 后续边界

当前是功能实现，窄读与逐像素背景请求尚未优化。原厂DDR控制器的窄读行为仍需接入后核实，模块map通过不等于整板时序通过。以上周期包含CPU检查、缓存操作及UART输出，不能作为绘图加速比或60FPS证据。

下一步优先补显示扫描、显示读仲裁和双缓冲换帧的电脑侧仿真，验证完整帧的发布与呈现。命令队列、系统时间戳、实际DDR、HDMI和性能验收仍未完成，不能据本轮结果勾选整个M5/M6里程碑。
