# 呼吸回血与冲击波调整

2026-11-01。已更新正式共享核心 `Engine/software/Game-Starport`，PC与FPGA使用相同规则，并已更新板端应用。测试完成后回到正常封面，调试服务已关闭。

| 项目 | 当前规则 |
|---|---|
| 自动恢复 | 连续3秒未受伤后，每0.2秒恢复1点生命，即每秒5点 |
| 恢复中受伤 | 中断回血，重新等待3秒 |
| 暂停、升级、结算 | 不推进回血计时；死亡不会复活，满血停止 |
| 冲击波基础伤害 | 2→8 |
| 冲击波基础冷却 | 10→6秒 |
| 每次冲击波升级 | 伤害+1、冷却减少0.4秒，共10次 |
| 冲击波满级 | 伤害18、冷却2秒 |

回血由统一的实际受伤路径重置，未造成伤害的无敌期碰撞不重置等待。每帧先处理伤害，再处理恢复，避免回血掩盖同帧伤害/擦弹判定或救回已死亡角色。生命恢复同时写入角色生命与快照，HUD直接显示真实值。

冲击波冷却计数、升级选项、升级效果与HUD读取同一组常量，每次升级都继续缩短冷却。现有手动释放、范围、素材、封面动效及B/Xbox按键沿用当前正式版。

## 必要验证

四个相关CTest通过，共1.70秒，见 [targeted_tests.log](targeted_tests.log)：

- `player_regeneration`：延迟、每秒5点、重复受伤重置、暂停/升级冻结、无敌期、生命上限、死亡和新对局重置。
- `burst_skill_contract`：范围内实际伤害8、范围外不受伤、一次施放只伤害一次、手动释放、冷却及10次升级后的2秒下限。
- `console_upgrades_contract`：升级数值与确定性。
- `v56_board_controls_and_native_menus`：共享运行时的按键及原生菜单。

PC与RV32正式编译通过。新BIN166842字节，Flash应用载荷166846字节，素材包与上版逐字节相同。本轮仅写应用区0x380000，保留应用区写前备份 `flash/before.hex`。

厂商工具内部重试后验证写入一致，但恢复写保护状态寄存器时超时并以1退出。保留错误记录，随后重新连接桥接，仅执行独立完整读回；读回与最终应用逐字节相同，再重新配置原正式位流并核验Flash运行来源。未以厂商错误退出认定成功；实际证据见 [flash/summary.json](flash/summary.json)、[flash/progress.json](flash/progress.json) 和 [runtime/runtime_summary.json](runtime/runtime_summary.json)。原写保护寄存器的恢复未单独核验。

只做一次5秒板端窗口：384敌人目标、满技能、爆裂进化与追猎神鸟，有效295帧，平均/1%低帧率均60，窗口内游戏速度100%，无显示欠载、读取或固件错误。JTAG控制/读取位于采样窗口外；累计游戏速度包含调试停顿，不能当作窗口速度。见 [board_summary.json](board_summary.json)。本次没有重复四段Boss压力检查，也未进行物理断电冷启动或人工手柄验收。

最终源码与包内输出390个哈希检查通过，见 [artifact_hashes.json](artifact_hashes.json)。汇总见 [delivery_summary.json](delivery_summary.json)。

## 交付位置

- `firmware/`：完整板端应用包，`firmware/flash_package/` 为正式Flash包。
- [pc/starport_game.exe](pc/starport_game.exe)：PC入口，需保留旁边 `starport.spak`。
- `before/`：本轮更改前文件；`before_manifest.json` 保存哈希。
- ESP32、RTL和Flash位流区未改写，本轮素材未重制。
