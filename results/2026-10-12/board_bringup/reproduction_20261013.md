# 2026-10-13 用户实机反馈与复现边界

以下物理结果来自本聊天中的用户日志和照片，不是本地模拟输出。

- 一次片内探针的寄存器和内存标记均为 0x13579246，RAW_CPU_EXEC_PASS。
- 随后的 benchmark 显示实机结果：CPU render/present 13.4/12.0 FPS；FPGA 108.2/60.0 FPS。
- 为收集 UART 日志重新配置相同 FPGA 位流后，ELF READBACK_PASS，发送启动请求后串口和 HDMI 均无输出。
- 停止后 PC=0x1000，SP=0xf9000434，GP=0xf9000b18，MEPC/MCAUSE/MTVAL=0。
- 再次片内探针：代码回读通过，运行前 MEPC=0，运行后 MCAUSE=1，MEPC=MTVAL=0xf9000800；标记仍为0；RAW_EXEC_T0=0x3860，RAW_EXEC_T1=0x1000。

结论：实机成功运行过，但重新配置后的下载启动复现尚未通过。不能把首次成功等同稳定启动，也没有证据把问题归因于 HDMI、UART 或 DDR 整体损坏。

脚本审查发现 raw_debug_probe.tcl 未检查 JTAG 响应完成/错误位。当前 RTL JtagBridgeNoTap 的响应格式为两位包装头后 valid/error/data；现已增加严格检查。此修改仅在本地解析检查，不是物理复测通过，也不构成根因已确定。

## 后续用户实机结果

增加响应检查后，状态读取有效且 CPU 暂停；片内探针再次通过，t0 和 marker 均为 0x13579246，运行前后 MEPC 都为0。

随后在同一次 FPGA 配置下重新发送 benchmark 启动请求，COM14 收到 CPU/FPGA 各四条 BENCH_METRIC 和 BENCH_PASS，用户报告屏幕正常。原始日志存于 benchmark_uart_20261013.log。这确认本次 benchmark 完成；不能据此将响应检查认定为全部故障根因，也不能认定重新配置后的启动稳定性已通过。

切换 soc_game_stress 并重新配置 FPGA 后，用户报告 READBACK_PASS、STRESS_ENTRY_OPERAND=0x1000、STRESS_RESUME_SENT，但串口/画面无反应。压力运行尚未验收。

对照上游 riscv_spinal OpenOCD vexriscv.c，正常 resume 会失效寄存器缓存并更新 target state，而原始 JTAG 启动不会执行这些操作。上游 get_core_reg/save_context 表明普通寄存器查询可能使用缓存；因此之前 monitor reg 返回的 PC/SP/GP 不能独立作为当时真实硬件位置的证据。尚未证明附带二进制与上游完全同版。新增 capture_raw_state.tcl 直接通过调试指令读 GPR/CSR 和 AUIPC x0,0 读 PC；只暂停 CPU，不重启、不刷新缓存、不改内存。需要用户保存当前现场并执行捕获后，才能区分启动失败与应用等待。

用户随后直接捕获：运行前 flags=4，暂停后 flags=2；RA=0x1000，SP=0x6638，GP=0x6abc，T0=0x3864，T1=0x4864，A0/A1=0；MCAUSE=1，MEPC/MTVAL/MTVEC/PC=0，MSTATUS=0x1800。

当前 ELF 直接反汇编核验：启动预期 GP=0x6e18、SP=0x1a870，与上述值不符。GP=数据段起点0x62bc+0x800，SP=数据段末尾最后一个字地址0x6638，与加载临时寄存器一致。不能宣称已执行压力程序初始化，也不能从重复异常后的 MEPC=0 确定首次出错地址。

RTL 的指令注入写入响应在译码接收后即可返回；缺少独立的执行完成检查。已修改 engine_raw_inject，在读结果前等待 HALT=1/BUSY=0/RESET=0，并在 stress 启动释放暂停前用 AUIPC x0,0 验证 PC=0x1000。不增加复位、探针或自动重试；检查失败直接停止。仅完成本地脚本加载检查，物理验证待用户执行。
