# 渲染吞吐与2048粒子容量优化（2026-09-30）

正式源码为Engine根目录。以下性能来自100MHz RTL与行为内存仿真；没有开发板，显示输出仍为1280×720@60Hz。

## 实现

1. 索引按完整128位读拍复用，连续四个32位索引共用一次读取。素材描述使用32项直接映射RAM，完整ID用于标签比较；仅在描述校验成功后写入，每次接受新命令清空有效位。保持引用顺序、描述校验和AXI错误处理。
2. 纹理使用两个交替行缓冲。读取下一行与绘制当前行重叠；一行只有收到全部成功响应才可绘制，最后一次混合排空后才能回收。前景错误和预取错误仍在完成之前报告。
3. 分块RAM写回每周期读取一对像素，连续打包128位写拍。同步RAM首拍预热，最后一拍排空；部分块保留字节掩码，4KiB边界拆分和最后B响应仍决定命令完成。
4. 游戏池从1024扩至2048。对象句柄改为11位槽位、21位代次，仍保留无效句柄。实例容量为2096；场景slot的实例/分块头/引用偏移为0x400/0x9000/0xc000，每slot仍为256KiB，32768引用。编译期检查实例、分块头、引用和两份历史快照互不重叠。游戏发射、碰撞、透明度和绘制顺序没有改变。

## 320×180同输入对照

旧版本源码、汇总、CSV和位流保存在`build/throughput_optimization/before`。新旧初始内存与独立期望像素文件逐文件SHA-256一致，背景写拍数相同。默认矩阵保持64/256/512/1024、分散/重叠、两种停顿、3次重复×12帧，共576次渲染；每配置统计33热帧。

集中重叠且额外暂停AW/W/AR/R时：

| 实例数 | 优化前平均ms | 优化后平均ms |
|---:|---:|---:|
| 64 | 1.853 | 1.339 |
| 256 | 3.109 | 2.124 |
| 512 | 4.783 | 3.170 |
| 1024 | 8.133 | 5.265 |

1024重叠＋停顿平均耗时减少约35.3%，渲染吞吐提高约1.54倍。新增2048矩阵144次渲染、8,294,400像素及保护区核对通过；集中重叠＋停顿平均9.454ms。该时间不含CPU构表、游戏逻辑、显示竞争和呈现等待。

## 720p同输入对照

对保留的旧引擎和新引擎分别运行1280×720、1024/2048实例、分散/集中、两种停顿；每配置3帧，第一帧冷启动、另外2帧统计。两版各24次渲染、22,118,400像素及保护区核对。新旧初始内存和期望文件也必须完全一致。

| 实例数与布局 | 停顿 | 优化前平均ms | 优化后平均ms |
|---|---|---:|---:|
| 1024集中 | 常规 | 25.191 | 18.460 |
| 1024集中 | 额外停顿 | 29.412 | 21.128 |
| 2048集中 | 常规 | 31.585 | 22.471 |
| 2048集中 | 额外停顿 | 36.043 | 25.256 |

这些场景仍超过60FPS的16.67ms预算。2048是已实现并验证的软件容量，不是720p实板稳定60FPS容量。此测试的四类图元尺寸为8×8、16×12、24×16、32×24，不代表任意面积/重叠/纹理工作集。720p每配置只有2个热样本，不能据此估计长期尾延迟。

## 实际CPU模型对照

相同Sapphire CPU、64实例、320×180画面、素材和双缓冲协议。CPU后三帧平均7.46516ms；FPGA优化后1.31848ms，对应758.45渲染FPS，旧版622.25。CPU/FPGA加速约5.66倍；呈现仍为CPU30、FPGA60FPS。8帧460800像素独立核对。这个短样本对照不用于代替压力矩阵或实板结论。

## 检查与复现

正式整板interface/map/PNR/PGM已通过并生成新位流。布局后最差建立/保持余量为+0.132/+0.026ns；XLR56836/60800（93.48%），RAM183/256，DSP61/160。保持核心100MHz和像素74.25MHz。逻辑资源增加，后续扩展必须重新检查资源和时序。

32/64两种分块配置各10个原场景、30检查；新增素材ID0/32冲突和跨命令描述变化检查。计数证明读下一行与绘制重叠、连续打包、索引和描述复用确实发生。游戏池满/高槽位/失效句柄、1800输入回放、40帧2048实例运行时构表与slot所有权检查通过。

```powershell
python -X utf8 scripts/simulate_scene.py
python -X utf8 scripts/simulate_scene.py --tile-size 64
python -X utf8 scripts/simulate_render_stress.py
python -X utf8 scripts/simulate_render_stress.py --profile expanded
python -X utf8 scripts/simulate_render_stress.py --profile native
python -X utf8 scripts/check_game.py
```

2048生产压力固件：

```powershell
$compiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $compiler --app soc_game_stress --stress-count 2048
python -X utf8 scripts/package_firmware.py --app soc_game_stress
```

完整压力/像素原始记录在`build/render_stress*`，对照审计由`scripts/summarize_throughput_optimization.py`生成`build/throughput_optimization/summary.json`。板级时序和位流状态以`build/board/pnr_summary.json`、`pgm_summary.json`为准；干净重建以`build/rebuild/latest.json`为准。总核验必须由`scripts/verify_delivery.py`重新生成PASS后再封存。

最新封存名为`build/delivery/Ti60_optimized_delivery_20260930.zip`，先前无板交付包保留为历史版本。物理验收项目仍未测，见`board_acceptance_template.md`。
