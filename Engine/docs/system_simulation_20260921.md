# 资源优化后的系统联合仿真

日期：2026-09-21。本轮在复制缓冲和场景行缓冲资源优化后，重新编译soc_game_replay固件，并运行真实Sapphire CPU RTL、C程序、Engine、共享AXI、显示跨时钟链路及TMDS编码联合仿真。没有新增功能RTL或重复模块仿真。

## 结果

四个320×180游戏帧均由CPU实际生成，权威游戏状态与参考一致，DDR图像逐像素及SHA256全部匹配。完整扫描过程中检查了安全换帧、后台写入所有权、首次呈现时间稳定性、显示欠载与读错误；全部通过。TMDS检查为编码字解码，不含物理高速串行器。

`SOC_GAME_PASS cycles=5650868 publishes=4 pixels=3159168 engine_reads=1580 display_reads=394960 cpu_reads=15204 tmds_pixels=3159165`

上述计数与资源优化前记录完全一致。四帧GAME_METRICS也与此前记录一致：资源减少没有改变该固定用例的周期行为，不宣称提高帧率。扫描像素数包含多次扫描同一已呈现画面，不代表生成了更多独立游戏帧。

## 复现与证据

在Engine目录先用scripts/build_platform_software.py构建--app soc_game_replay，再执行：

```powershell
python -X utf8 scripts/simulate_soc.py --app soc_game_replay
```

固件编译、BIN及源文件哈希由运行器核对；本次参考沿用仍有效的build/game_replay结果，没有重新运行未改动的游戏逻辑测试。

- `build/soc_game_simulation/summary.json`：本次PASS、固件与RTL哈希、CPU统计、四帧哈希和波形哈希。
- `build/soc_game_simulation/simulation.log`：CPU输出与结束标志。
- `build/soc_game_simulation/soc_display.wlf`：本次波形。
- `build/soc_game_simulation/frame_1.bin`至`frame_4.bin`：本次实际DDR帧数据。

## 适用范围

核心/像素时钟模型为100 MHz/74.25 MHz，图面为320×180，DDR为AXI行为模型。结果证明当前资源优化后的固定回放集成用例通过，不等同物理DDR时序、720p实测性能、实时输入/补帧固件全系统验收或布局后时序通过。实时控制和补帧此前的电脑侧证据仍是各自定向检查，不与此四帧回放混为一项。
