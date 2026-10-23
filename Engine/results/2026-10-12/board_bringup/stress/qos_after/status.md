# 显示行截止时间修复：已通过实板连续运行，过程及最终结果见下文

2026-10-13，原2048压力对象（2049渲染实例）、1280×720、158823529Hz核心、74250000Hz像素；CPU下一场景构建保持并发。

只保护待发AR的版本通过最终STA并已加载实板，但仍触发GAME_RUNTIME_ERROR 0x0c。现场实际PC=0x439c、RA=0x4398、A1=0x0c，呈现日志serial=0，显示累计下溢2、读错误0。失败配置和日志已保存到pending_only_failure/。

对该版本重新配置，在首次engine_frame_submit入口0x18fc暂停，显示计数repeat=4、underflow=0、read_errors=0；初始化和首次CPU构建没有复现故障。该断点只用于定位，当前板卡保持暂停，不是性能验收。

新增针对性仿真分别复现：原版写方向阻塞紧急读；只保护待发AR时，数据返回前新写放行；只保护在途读时，显示CDC两个突发间新写放行。整段紧急行预取期间暂停新AW、保持已有AW及W/B正常完成的版本通过同一回归。AXI完整回归及显示回归均通过。

当前正在重新生成包含整段行预取仲裁和消隐期首两行优先预取的配置。实板尚未测试该版本；不得将仿真PASS或前一版STA PASS称为本轮物理验收通过。

## 后续实板结果：整段预取版本仍失败

BIT SHA256=3d348a32df145e246cb2a7be8e3ad63ccb553c051fa1d4a5845ca559b9ca0229；ELF仍为5a9f46b4a6514e675207e3943282a0264ce500829a58e5951c4041e24e2ff6cf。连续观察120秒后，实际呈现日志serial=3、实例2049、三帧render平均56.428FPS、present=30FPS；累计硬件下溢1、读错误0，程序stop(12)。不能称为持续性能或功能验收通过。失败配置/STA/完整输出/三帧记录保存到whole_line_failure/。

## 正在进行：首个故障现场测量

增加FAULT_SCAN/FETCH/DMA/FRAME_ID四个只读寄存器0x6c~0x78，记录首次下溢的坐标、缓冲有效状态、DMA状态、预取行/字偏移、单突发等待时间和前台帧ID。没有改变仲裁策略或应用，尚无实板现场结果。

新增锁存及保持测试、48项显示APB读写权限/复位测试、显示CDC回归通过。记录版seed1最终核心setup最小+0.089ns，但core->JTAG的hold最小-0.029ns，拒绝生成/加载该配置。只将place_and_route种子改为2（XML），逻辑、时钟、SDC不变，当前正在重新PNR。故障捕获脚本capture_line_fault.tcl和diagnose_line_fault.py已准备。记录版通过STA后应PGM、reconfigure_and_load.py、engine_start_stress、约1秒后diagnose_line_fault.py，先读取真实首故障再修改。当前板卡仍为旧整段预取版本，CPU在stop(12)暂停。

## 2026-10-13 18:10 首次故障已锁存

记录版 seed2 STA PASS，PGM/重新配置/ELF读回通过。实板首次故障：frame=c0000004、y=388、x=0、fetch_row=388、word_offset=144/160、DMA=DATA、received=0/16、单突发等待330像素周期=4.444us；累计下溢1、读错误0，日志serial=4。原始配置/STA/锁存值已保存fault_capture_failure/。

确认代码缺口：active条件在行间消隐撤销优先级，而前一行缓冲恰在有效区结束释放，新预取此时开始。针对性回归在原逻辑51295ns报horizontal blank prefetch lost deadline priority；修改urgent为存在空闲且待填充行时持续有效后，同一回归及显示功能仿真通过，日志hblank_before.log、hblank_after.log。当前只修改frame_scanout优先级条件，不改变CPU并发、对象数、分辨率、时钟、固件。综合正在进行，尚未实板验收。

## 最终结果：消隐预取优先级修复已通过实板连续运行

第二轮PNR(seed2)最终PASS，最小setup +0.093ns、hold +0.026ns。BIT SHA256=3fb6108425cfaf116ef218cfbf7b2581c3304d5cd33d669ddaa40f03d94ecf84；ELF保持5a9f46b4a6514e675207e3943282a0264ce500829a58e5951c4041e24e2ff6cf。

重新配置与三段程序读回通过。30秒serial=897，120秒serial=3589；硬件累计下溢0、读错误0。保存最后2048帧，序号完整、实例均2049；渲染51.218FPS、呈现30FPS，全部记录未达16.67ms期限，因此只确认功能连续性，不宣称720p60压力性能通过。用户已确认画面持续运动。

抓取完成恢复CPU后再次读取，serial=7683，下溢/读错误仍0，首故障寄存器全0；CPU再次恢复，保持运行。最终位流、ELF、当前完整硬件源输入、STA、读回数据、帧记录和哈希归档至Engine/results/2026-10-13/display_underflow_fix/。前面的失败记录保留用于追溯，不能当作当前状态。
