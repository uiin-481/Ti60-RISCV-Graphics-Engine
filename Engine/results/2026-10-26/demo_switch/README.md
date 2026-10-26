# 基础 Demo 与模式来回切换短测（2026-10-26）

对象：与 Flash 中相同的 `soc_controller` 固件。重新编译打包后，`soc_controller.bin` 与 `starport.spak` 和此前逐字节一致；源文件哈希不符只是 git 合并后的换行符差异。用 `usb_uart_20261026` 测试位流（UART 改到板载 USB 串口 COM14）以 JTAG 加载，`load/`。本次没有写 Flash。

关注点：游戏的敌人网格已移入 CPU 片上工作区，与 Demo 的分块临时区及测试信箱共用同一块片上 RAM。

| 步骤 | 结果 |
| --- | --- |
| Demo 五场景 10 组参数像素检查（`check_demo_board.py`，切换前） | 全部通过，每组 184 像素，`demo_before/` |
| Demo 默认合成场景运行 | 60 FPS，绘制 9.2 ms，错误 0 |
| 切到游戏 → 标题 | 60 FPS，错误/下溢/读错误 0 |
| 开局 + 256 敌人演示，约 4 秒 | 213 敌人（仍在补员），60 FPS，错误 0 |
| 战斗中直接切回 Demo | 60 FPS，绘制 9.1 ms，错误 0 |
| 再次进入游戏 | 回到标题，60 FPS；开局后 60 FPS，错误 0 |
| 再切回 Demo | 60 FPS，错误 0 |
| Demo 10 组参数像素检查（切换后） | 全部通过，`demo_after/` |

样本见 `switch/samples.json`，串口记录见 `switch/uart.log`（`switch.py` 仅保留在本地）。

测后恢复：用 JTAG 重新配置正式位流 `build/flash/soc_controller/ti60_board_top.bit`，固件从 Flash 启动。只读探测结果：资源来源 FLASH，3,196,650 字节，标题 60 FPS，错误/下溢/读错误 0，见 `probe_flash_boot.json`。

未覆盖：第二块板与双板 HDMI、物理手柄、断电冷启动、Demo 长时间运行。
