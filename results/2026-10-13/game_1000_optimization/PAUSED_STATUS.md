# 2026-10-13 用户要求停止，明天继续

> 此为历史暂停点。2026-10-14已按用户“继续”完成硬件、上板及三档测量，最终状态见同目录README.md与final_result.json。

用户最后指令：不要验证了，明天再说。已停止正在运行的硬件编译；未下载最新修改，未继续实板测试。停止后的进程检查未发现本轮 build_board / Efinity 编译残留。

## 板上状态与文件边界

- 板上仍为 `hardware_v2` + `stage6_load` 的游戏，最后测量密度为 1600%。这是发射密度，不是固定活动弹幕数。
- `stage6_load/readback.json` 对应 ELF SHA256：`d2c2235a23763e342edb331650bff253f68d6e4c5528a1bccd0afdd95c2fff72`。
- 现有 OpenOCD TCL 端口 16666，GDB 3333，poll off；FTDI 本次地址 `ftdi://0x0403:0x6011:2:1/2`。重新枚举后须核对，不猜地址。
- `stage6_d1600`：1493 帧 / 27.7 秒，平均 1581.399 个活动弹幕，呈现 53.8628 FPS，渲染 11.8970 ms，CPU 15.7449 ms，显示错误、下溢和对象丢弃为零。
- `hardware_v2` 已归档并校验：setup +0.097 ns，hold +0.024 ns，XLR 54737/60800，RAM 221/256。
- `stage5_d1000` 是同一硬件配非 LTO 固件的有效物理测量：平均 997.195 个活动弹幕，1209 帧 / 20.133 秒，呈现 60 FPS，渲染 10.5944 ms，CPU 9.4726 ms，零漏刷、零显示错误。不要将其当作最新未上板版本的结果。

## 最新修改已保存，但尚未完成硬件编译 / 上板

- 20 KiB CPU 分块工作区移至 APB 片内 RAM（0xf8108000），平台版本升为 0x00010001。
- 合并分块阶段的裁剪面积统计，减少独立遍历。
- 更新 platform_apb、地址译码、软件平台检查和加载前的平台版本 / RAM 大小核对。
- 已完成平台 RAM + APB 译码回归（5120 words，两种数据极性，10265 checks）；游戏核心、运行时、回放和 HUD 检查已通过。
- soc_scene_smoke、soc_render_benchmark、soc_game_replay、soc_game_live 已编译通过；soc_game_live 已打包（1000% 发射密度，无敌）。
- **当前 build/download/soc_game_live 是新平台固件，尚未上板，不可与旧 hardware_v2 混用。** 重新加载上一版应使用 stage6_load 归档的对应软件与 hardware_v2。
- 硬件 map / pnr / pgm 流程已由用户指令中断，不能把 build/board 当前文件当作新版本通过证据。hardware_v3 尚不存在，load_live.py 默认指向该待生成目录。

## 明天接续范围

用户要求只完成本轮后结束，不再扩展优化项。继续时完成最新源代码的硬件编译、时序检查、hardware_v3 归档、固件读回与上板测量，整理最终结果并留下游戏与数据栏。此前完整逐像素矩阵、优化前后源码与各阶段数据保存在本目录，勿覆盖历史证据。

ModelSim 使用 `LM_LICENSE_FILE=C:/modeltech64_2020.4/LICENSE.TXT`；Python 为 `C:/Python312/python.exe`；Efinity 为 `E:/Efinity/2026.1`。不写 Flash。
