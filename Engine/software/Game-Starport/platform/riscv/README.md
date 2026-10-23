# Ti60 RISC-V 平台

正式入口：`Engine/software/apps/soc_controller/game_mode.c`。该文件使用原厂 Sapphire BSP、现有 Engine 的矩形绘制 / 帧提交 / 显示驱动和共享 Starport 运行代码。

`memory.c` 提供裸机需要的内存和字符串函数。PC 与板端共用 `src/core/game.c`、`src/core/demo_console.c`、`src/view/`、`src/render/assets.c` 和资源包；板端不编译 Win32 或软件像素渲染器。网页将下拉选择转换为原版开发指令，经 UART 传入共用解析器，板端返回带请求编号的执行结果。

资源包位于 Flash `0x400000`，启动时读入 DDR `0x07000000` 并校验、展开至 `0x06000000`。命令存储从 `0x07400000` 开始。既有帧缓冲、Demo 数据和 CPU 栈不重叠。完整构建、启动与验证见 `Engine/docs/starport.md`。
