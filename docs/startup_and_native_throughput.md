# 启动诊断与原生连续渲染测试

## 启动诊断

`scripts/load_game_board.py` 先核对硬件归档、时序和固件哈希，再通过 JTAG 配置 FPGA。
它读取 Ti60_MP 的配置状态寄存器（指令 `0x0c`），检查用户模式、配置完成和 CRC，
随后读取独立启动监视器，最后才尝试停止 CPU、加载 ELF、逐节读回和启动。
全过程不写 Flash。

USER1 子通道 0、1 保留 Sapphire 原协议；子通道 2 是只读启动快照。
发送两位子通道编号 `2`，随后读取 64 位；高 32 位为 `0x53544154`，
低字的 31:24 位为版本 `1`。监视器只依赖 TCK，各状态经过两级同步。
运行中状态可能在相邻采样间改变，因此这是诊断快照，不用于控制复位。

|低字位|含义|
|---|---|
|0|外部复位已释放|
|1|DDR PLL 已锁定|
|2|用户 PLL 已锁定|
|3|像素 PLL 已锁定|
|4|DDR 控制器复位已释放|
|5|DDR 校准完成|
|6|系统就绪|
|7|SoC 异步复位有效|
|8|CPU 复位有效|
|9|CPU 内存接口复位有效|
|10–12|核心、DDR、像素时钟计数器的第 15 位|

时钟位需要多次采样观察变化；一次取值为零不代表时钟停止。
启动监视器不会释放任何复位，也不改变原有启动顺序。

## 连续渲染

`soc_scene_throughput` 使用 1280×720、固定资源、64/1000/2048 个对象，
分别测试分散和集中重叠场景。显示端持续扫描固定前缓冲，渲染器反复写另一缓冲。
每个场景在冷启动帧之后连续完成 32 帧，计时包含提交、等待完成和回收，
不等待垂直同步，也不执行画面发布。该 FPS 是实板连续渲染吞吐，不是显示 FPS。

场景构表、CPU 参考绘图和检查都在计时之外；冷启动帧及连续运行后的最后一帧
分别逐像素与 CPU 参考图比较。保留每帧耗时、总耗时、32 项硬件计数器和显示错误。
固定场景测试适合新旧硬件使用同一 ELF 对照，不能替代包含逻辑与输入的完整游戏测试。

构建入口：`build_platform_software.py --app soc_scene_throughput --cc <编译器>`，
随后 `package_firmware.py --app soc_scene_throughput`。
加载入口：`load_game_board.py --app soc_scene_throughput --hardware-archive <归档> --ftdi-url <设备> --output <加载记录>`。
程序结束后使用 `capture_scene_throughput.py --load <加载记录> --output <结果>` 读取报告。
读取会暂停该基准程序；游戏应使用游戏固件重新加载。

2026-10-14 新旧实板结果分别在 `results/2026-10-14/architecture_optimization/throughput_new/`
和 `throughput_old/`。同一 ELF 的六个场景均通过，每版检查 11059200 个像素；
新版吞吐约为 103–202 FPS，旧版约为 80–127 FPS，逐场景提升 1.29–1.66 倍。
游戏同时运行逻辑与场景构建，其呈现帧率单独记录在本轮报告中。

当前已验证硬件归档为 `results/2026-10-14/architecture_optimization/reset_registered/hardware/`。
游戏的最终加载记录为同一结果目录下的 `final_new_game/`；恢复游戏时使用默认 `--app soc_game_live`。
`measure_game_density.py --schedule CONTROL BATCH DISPLAY WAIT` 可在实验中设置已有调度寄存器，
并在暖机前和采集时读回核对。省略该参数不会改变当前调度；重新加载原游戏会设置默认值 `3 4 2 256`。
