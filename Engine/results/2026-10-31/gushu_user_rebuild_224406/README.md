# 用户修改后的编译与上板

2026-10-31，按当前工作区源码编译并烧写完成，没有修改游戏源代码。

上次构建后变动的三个输入为 `game_view.c`、`runtime.c` 和 `game_view.h`，本次输入备份位于 `source/`，清单位于 `changed_sources.json`。正式 RV32IM 编译、链接、固件及 Flash 封装通过，应用 BIN 为 155,170 字节。封面相关的既有 `title_animation_contract` 检查通过，没有新增测试或重跑战斗压力测试。

仅更新 Flash 应用区（0x380000），载荷为 155,174 字节；素材包与上一版逐字节相同，未改写素材区或 Flash 位流区。更新前应用区备份为 `firmware/flash/before.hex`。厂商工具首次内部校验发现不一致后自动重写并校验成功，本次随后完整、独立读回也与新载荷逐字节一致，见 `firmware/flash/summary.json` 和完整操作日志。

使用现有生产位流重新配置后，已核验运行代码与新固件一致、素材来自 Flash、画面帧计数持续前进，显示下溢、读错误及固件错误均为 0。见 `board_summary.json` 和 `firmware/runtime/runtime_summary.json`。调试服务已关闭，开发板留在正常封面。未做物理断电冷启动或完整战斗性能验收。

本次正式封装保存在 `firmware/flash_package/`，历史版本未覆盖，未提交或推送。
