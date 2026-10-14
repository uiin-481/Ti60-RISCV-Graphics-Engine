# 当前游戏的弹幕密度与无敌

用户要求在实际游戏中增加弹幕、寻找当前60帧边界，并让玩家飞机无敌。本轮优化包明确以 `--bullet-density 1000 --god-mode` 构建；构建脚本未指定参数时的默认发射密度仍为199%。SW3重开后保留设置；SW2暂停/恢复和SW1技能不变。

无敌保留弹幕运动、扫掠碰撞及擦弹计分，只阻止生命扣减，不让飞机持续闪烁。发射密度作用于原来的直线、扇形、环形和螺旋四种弹型，保留原有速度和存活规则。每波发射数量取整数，因此199%并不等于每一时刻恰好有1.99倍弹幕；200%会使直线和螺旋单次发射从1发变成2发，负载有台阶变化。

## 实测方法与结论边界

使用当前实板、1280×720、158823529Hz核心、74250000Hz像素时钟、原生游戏帧、现有纹理和数据栏。测量时飞机停在初始位置，不操作技能或按键。每档先让旧弹幕退场，再从帧日志取已完成帧，通过硬件呈现时间计算帧率和漏刷次数；CPU与渲染阶段有重叠，不把两者耗时简单相加当作FPS。

`OBJECTS`及记录中的`objects`表示活动弹幕池数量，包含退出画面后尚未超过回收边界的弹幕；`instances`另含玩家、Boss、数字与标签。所有已通过取样均要求每个显示刷新都有新的原生逻辑帧，并且下溢、读错误为0。具体档位、窗口长度和最终复核见[实板结果](../results/2026-10-13/game_density_limit/README.md)。

此前将199%通过、200%某个窗口漏刷推断为性能边界，证据不足，已撤回。更高档位见[500个左右弹幕实测](../results/2026-10-13/game_500_trial/README.md)。不同位置、波次重叠、纹理、射击和技能会改变负载，不能据此给出适用于所有场景的固定粒子极限。2048是对象池容量，也不等于当前游戏能以2048个弹幕稳定60帧。

后续按用户要求测试约1000个弹幕：平均999.20个、范围871～1126个，1503个有效帧覆盖50.067秒，实际呈现30.00 FPS；无敌正常、显示下溢及读错误均为0，输入日志未满。原始数据与条件见[1000个左右弹幕实测](../results/2026-10-13/game_1000_trial/README.md)。板上暂时保留1000%发射密度，固件构建默认值仍为199%。

上段30 FPS属于优化前结果。2026-10-14完成本轮优化后的各档实板数据、匹配硬件与固件、检查记录见[游戏优化结果](../results/2026-10-13/game_1000_optimization/README.md)。

## 构建和加载

在FPGA目录运行，构建本轮1000%密度、无敌的游戏。最新硬件与平台工作区接口一起升级，软件必须使用匹配的硬件归档：

```powershell
& C:/Python312/python.exe Engine/scripts/build_platform_software.py --cc 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe' --app soc_game_live --bullet-density 1000 --god-mode
& C:/Python312/python.exe Engine/scripts/package_firmware.py --app soc_game_live
& C:/Python312/python.exe Engine/results/2026-10-13/game_1000_optimization/load_live.py --hardware-archive Engine/results/2026-10-13/game_1000_optimization/hardware_v3 --ftdi-url 'ftdi://0x0403:0x6011:2:6/2' --output Engine/results/new_game_load
```

已有当前下载包时只运行最后一条，输出目录必须不存在。加载脚本检查归档位流来源、时序、当前固件哈希和平台版本，完成JTAG配置、片内工作区及ELF逐段读回，再启动游戏。示例FTDI地址2:6/2于2026-10-14确认，重新枚举后须先核对地址；不写Flash。本次OpenOCD使用TCL端口16666，GDB仍为3333。

构建时可用`--bullet-density 200`指定100..6400%的发射密度，`--no-god-mode`关闭永久无敌。其他应用默认仍为100%和普通受伤规则。原始游戏配置可明确指定`--bullet-density 100 --no-god-mode`。

## 复测

加载无敌版后，暂停手动操作，在FPGA目录执行：

```powershell
& C:/Python312/python.exe Engine/scripts/measure_game_density.py --tcl-port 16666 --readback Engine/results/new_game_load/readback.json --density 1000 --seconds 40 --samples 2048 --output Engine/results/new_game_measurement
```

输出目录必须不存在。1000是发射密度百分比，本场景产生约1000个活动弹幕，瞬时数量随生成与退场变化。脚本临时暂停CPU调整密度，恢复运行、预热，再暂停读取帧记录，最后恢复全部寄存器和CPU执行。预热同时要求新帧后经过10秒硬件呈现时间及600个逻辑步，防止调试暂停后的追赶计算混入稳态结果。环形日志仅保留最近2048帧，报告以实际有效窗口为准。密度写入只影响本次运行，重新加载以构建参数为准。

当前日志为FRM7、每帧256字节，增加导出、视觉处理、分块、发布耗时；历史格式的证据保留在各自结果目录。复测保存输入日志容量、起止记录数和满标志。屏幕的RENDER FPS来自硬件渲染忙周期，PRESENT FPS来自实际呈现时间戳，两者含义不同。
