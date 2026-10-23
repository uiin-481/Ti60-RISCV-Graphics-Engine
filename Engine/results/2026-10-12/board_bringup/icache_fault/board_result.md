# 2026-10-13 直接接管调试结果

## 已完成的源头修正

正式工程 vendor/soc_ddr/par/ddr_demo_ti60/ip/soc/source/hardware/netlist/EfxSapphireSoc.v 的 InstructionCache 在最后一拍报错时，同周期的置错覆盖清错，造成下一条正常缓存行也被标成取指故障。调整为最后一拍结束时清除本次累计错误；当前缓存行的错误仍通过累计错误或当前响应错误写入标签，没有隐藏故障。

直接通过现有 OpenOCD Tcl 服务捕获旧位流首次异常：入口 PC=0x1000，MEPC=MTVAL=0x1000，MCAUSE=1，临时异常入口为已经核对的 ROM 循环0xf9000050。原始记录 first_trap_hardware.log。

隔离 RTL 仿真：原版首拍/中间拍故障后可恢复，但末拍故障污染下一次正常取指；修正版三个用例都通过，且真正故障都被报告。原版对照 original_regression.log，修正版 fixed_simulation.log，汇总 summary.json。这是仿真证据，不是物理 DDR 波形证据。

新版 MAP、PNR、PGM 的最终检查通过。布局后最小 setup/hold slack 为 +0.080/+0.001 ns。修正版 .bit 已实际经厂商 JTAG 工具下载成功，不写 Flash；旧位流与报告备份在 previous_board。

工程 XML 的源文件校验增加完整结构/参数比较，只允许格式和属性排列变化，不忽略配置值、设备或设计文件变化；保存重写后哈希用于后续构建校验。

## 实板启动与固件

修正版两次重新配置后，未运行片内探针，均直接启动 soc_game_stress 并进入主程序。第一轮旧固件 UART 按100MHz计算造成乱码；已使用当前158823529Hz重新编译并打包2048对象压力固件，用户随后确认收到正常 COM14 日志：

```
GAME_RUNTIME mode=00000001 visual=00000000 count=00000800 tiled=00000001 prefetch=00000040 lock=00000001 schedule=00000003 inject=00000000 delay=00000000
GAME_RUNTIME_ERROR 0000000c
```

第二轮实际 CPU：GP=0x6e18，SP=0x1a740，PC=0x4398，与当前 ELF 的 stop 循环吻合；A1=0x0c。旧 MCAUSE=1、MEPC=0 是启动前残留，不能当作本次新的 CPU 异常。

## 压力测试：未通过

两轮运行均触发 display_poll 返回错误，程序进入 stop(12)。第二轮直接读到：

```
STRESS_HEADER = 0x46524d35 0xe8 0x800 0x0 0x9777469 0x500 0x2d0 0x46cf710
0xf8101058: 0000428d 00000001 00000000
```

header 显示1280x720、当前时钟、已完成压力帧数0；显示下溢累计1次、读错误0。用户看到画面但没有变化，符合程序主动停止。不能报告持续渲染、60FPS或2048对象上板验收通过。下溢究竟发生在初始化、场景构建还是渲染阶段，仍需独立定位，不能仅凭此结果断言 DDR 总带宽不足。

板子当前保持供电，CPU暂停于错误循环，后台 OpenOCD仍运行，日志 openocd_current_stress.err.log。用户 GDB旧连接已因重新配置断开。原来的串口监听仍可使用 COM14。

两次首次启动成功是有限重复验证，不等于所有电源/USB/重配置条件下长期稳定性已验收。
