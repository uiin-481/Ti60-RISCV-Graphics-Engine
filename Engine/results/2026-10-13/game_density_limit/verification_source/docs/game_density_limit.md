# 当前游戏的弹幕密度与无敌

用户要求在实际游戏中增加弹幕、寻找当前60帧边界，并让玩家飞机无敌。当前默认 `soc_game_live` 开启永久无敌，发射密度参数为199%。SW3重开后保留设置；SW2暂停/恢复和SW1技能不变。

无敌保留弹幕运动、扫掠碰撞及擦弹计分，只阻止生命扣减，不让飞机持续闪烁。发射密度作用于原来的直线、扇形、环形和螺旋四种弹型，保留原有速度和存活规则。每波发射数量取整数，因此199%并不等于每一时刻恰好有1.99倍弹幕；200%会使直线和螺旋单次发射从1发变成2发，负载有台阶变化。

## 实测方法与结论边界

使用当前实板、1280×720、158823529Hz核心、74250000Hz像素时钟、原生游戏帧、现有纹理和数据栏。测量时飞机停在初始位置，不操作技能或按键。每档先让旧弹幕退场，再从帧日志取已完成帧，通过硬件呈现时间计算帧率和漏刷次数；CPU与渲染阶段有重叠，不把两者耗时简单相加当作FPS。

`OBJECTS`及记录中的`objects`表示活动弹幕池数量，包含退出画面后尚未超过回收边界的弹幕；`instances`另含玩家、Boss、数字与标签。所有已通过取样均要求每个显示刷新都有新的原生逻辑帧，并且下溢、读错误为0。具体档位、窗口长度和最终复核见[实板结果](../results/2026-10-13/game_density_limit/README.md)。

当前结果用于给出这个游戏场景的实测边界；不同位置、波次重叠、纹理、射击和技能会改变负载，不能据此给出适用于所有场景的固定粒子极限。2048是对象池容量，也不等于当前游戏能以2048个弹幕稳定60帧。

## 构建和加载

在FPGA目录运行，默认即加密弹幕与无敌：

```powershell
& C:/Python312/python.exe Engine/scripts/build_platform_software.py --cc 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe' --app soc_game_live
& C:/Python312/python.exe Engine/scripts/package_firmware.py --app soc_game_live
& C:/Python312/python.exe Engine/results/2026-10-13/game_density_limit/load_live.py
```

已有当前下载包时只运行最后一条。加载脚本检查当前位流来源、时序和固件哈希，完成JTAG配置、ELF逐段读回，再启动游戏。它使用本次会话FTDI地址2:6/2，重新枚举后须先核对地址；不写Flash。

构建时可用`--bullet-density 200`指定100..6400%的发射密度，`--no-god-mode`关闭永久无敌。其他应用默认仍为100%和普通受伤规则。原始游戏配置可明确指定`--bullet-density 100 --no-god-mode`。

## 复测

加载无敌版后，暂停手动操作，在FPGA目录执行：

```powershell
& C:/Python312/python.exe Engine/scripts/measure_game_density.py --density 199 --seconds 60 --samples 2048 --output Engine/results/2026-10-13/game_density_limit/new_measurement
```

输出目录必须不存在。脚本临时暂停CPU调整密度，恢复运行、预热，再暂停读取帧记录，最后恢复全部寄存器和CPU执行。取样前的调试停顿不计入有效帧率窗口。密度写入只影响本次运行，重新加载以构建参数为准。日志格式已升级为FRM6、每帧240字节，新增活动对象数和密度字段；历史FRM5证据保留在原结果目录。
