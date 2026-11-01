# 11.01 新背景替换与上板记录

2026-11-01。已将正式游戏地板替换为用户指定目录里的灰绿色裂纹石材，并更新到开发板。实际GPU画面已查看，测试状态已清理，当前回到正常封面。

## 素材来源

使用 `11.01_960x540/11.01_960x540/starport/assets/map/floor_tile_512.png`。该PNG为RGB、512×512像素，源文件SHA256为 `2feffd3d2d01efbc2ecaaa9f8977d9a195a83bd32f62db87279bf3a583e5151f`。

原文件直接复制到正式工程 `assets/map/floor_tile_512.png`，通过已有 `build_infinite_map_header.py` 转为RGB565；原生尺寸循环铺设，无缩放或重新绘制。发布流程读取此正式PNG，不依赖外部目录继续存在。

新旧资源包逐项比较，仅 `floor` 的解码像素发生变化，其余49项纹理相同，见 [asset_comparison.json](asset_comparison.json)。新包3773126字节（约3.60MiB），解码占用11044736字节。

应用BIN与上一版逐字节相同；`game.c`、`game.h`、`game_view.c`均与本轮开始前相同。因此刚加入的3秒脱伤回血、每秒5点恢复、冲击波8点基础伤害/6秒基础冷却，以及现有封面和B/Xbox行为继续使用原实现。

## 必要检查

- 素材/头文件115项哈希清单检查通过。
- `infinite_map_view`通过，覆盖地图全屏铺设、裁剪、平移连续性和正式板端指令编码的像素一致性，耗时0.51秒，见 [map_check.log](map_check.log)。
- 用现有原生绘制程序生成新背景下的实际游戏预览，菜单和硬件指令编码检查通过，见 [native_preview.log](native_preview.log)。
- PC/RV32编译及完整交付打包通过，390个源码/输出哈希检查通过，见 [artifact_hashes.json](artifact_hashes.json)。本轮没有新增测试，也没有重跑玩法压力测试。

## 板端更新

先完整备份0x400000起的4MiB素材区，并与上一版资源核对。仅写入素材区，应用区及Flash位流区未改写。厂商工具首轮校验失败后自动重写，最终校验、写保护状态恢复均成功，退出码0；错误及重试记录保留在 `flash/write.log`。

随后重新连接桥接，独立完整读回3773126字节并逐字节比较，通过后用原正式位流重新配置启动。备份为 `flash/before.hex`，读回为 `flash/readback.hex`，见 [flash/summary.json](flash/summary.json)。

运行身份核验确认资源来自Flash、包大小正确、画面持续刷新，显示欠载/读取错误/固件错误均为0，见 [runtime/runtime_summary.json](runtime/runtime_summary.json)。没有重新测FPS，没有进行物理断电冷启动。

实际GPU画面如下。抓图使用临时无敌状态避免读取画面时结束对局；抓图后回封面清空该状态并关闭调试服务。

![实际板端新背景](previews/board_playfield.png)

## 交付

- [pc/starport_game.exe](pc/starport_game.exe)：PC入口，与旁边 `starport.spak` 一起使用。
- `firmware/`：板端正式包，`firmware/flash_package/` 为完整Flash包。
- [delivery_summary.json](delivery_summary.json)：本次汇总。
- `before/`、`before_manifest.json`：修改前文件及哈希。
