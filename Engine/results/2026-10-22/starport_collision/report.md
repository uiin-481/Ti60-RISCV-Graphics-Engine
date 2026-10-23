# Starport 敌人碰撞与绕行接入

本次将旧 survivor 的圆形阻挡和两侧绕行规则接入 Starport 共用核心。普通敌人统一直径 22 像素；保留 Starport 原有状态机、期望速度、攻击和冷却规则。主机检查和 RV32 编译链接通过，未下载开发板、未写 Flash、未测板端帧率。

## 实现

- 移除原先在靠近后附加推力的 `sp_enemy_separation_velocity`，位置提交改为整段路径检查；直行受阻时检查最近阻挡者的两个切向候选。沿用上次绕行侧处理平局，禁止背向玩家的候选，允许正交第一步；无可用候选则停下。
- 绕行使用 Starport 的最大轴分量速度规则，未移入旧版速度常量或可变时间步调度。坐标保持 Q16.16；点积使用 64 位，必要的平方乘积通过可移植 C11 双字精确比较，未使用浮点或减少坐标精度。
- 冲刺保持锁定方向和原 16 步计时，受阻时拒绝本步穿透位移；障碍消失后可沿锁定方向继续。蓄力、激光等静止阶段保持静止并作为阻挡物。
- 隐身闪现允许跨越其他敌人，只检测限制到地图边界后的落点。落点占用时不提交闪现位置、不播放成功闪现特效，仍按原规则消耗随机值和推进计时；其后普通追踪移动仍执行。
- 自然生成、控制台生成和演示补员共享空位检查。批量命令对每个请求候选尝试一次，返回实际生成数，未完成全部请求时返回 `SP_GAME_CAPACITY`，不强行重叠出生。
- 复用现有 32 像素网格；生成、普通移动、闪现和死亡立即维护成员关系。重开清空网格与绕行状态，槽位复用清除上次绕行侧。绕行侧纳入状态校验，不使用全局游戏状态缓存。

主要源码：[`game.c`](../../../software/Game-Starport/src/core/game.c)。Boss、玩家与武器伤害判定不加入普通敌人实体碰撞。正式 runtime 的普通敌人上限仍为 96。

## 验证

| 检查 | 结果 |
| --- | --- |
| 修改前完整 CTest | 53/53 通过 |
| 修改后完整 CTest | 55/55 通过，包含原有游戏流程、武器、Boss、渲染与 PC/板端命令传输检查 |
| 独立精确几何参考 | 24,060 组通过；Python 任意精度整数以最近点的有理数坐标计算距离，覆盖端点、路径内部相切、单个 Q16 单位内外、零长度、反向及长路径 |
| 无阻挡速度 | 四类敌人 × 八个方向，共 32 组；同时检查期望速度和实际位移 |
| 绕行与冲刺 | 孤立阻挡实际通过、贴墙单侧绕行、两侧堵塞停止、受阻冲刺不转向、途中移除障碍、原计时进入恢复、长路径不穿透 |
| 闪现 | 可跨过中间敌人、拒绝重叠落点、跨格即时更新、成功/失败特效和计时、隐身寻敌规则 |
| 密集移动 | 96 和 768 个混合敌人，各 240 步；两份独立游戏实例；每步对所有敌人两两间距检查，并检查全部网格成员 |
| 确定性与生命周期 | 第二份实例反转网格链表仍得到相同敌人状态；另运行 1,200 次真实游戏更新，含补员、战斗、暂停恢复、死亡、Boss 清场和重开 |
| 几何/网格不变量 | 合计 3,571 次全状态检查通过 |
| 整数未定义行为检查 | GCC `-fsanitize=undefined -fsanitize-undefined-trap-on-error` 下重跑行为与精确几何检查，通过 |
| RV32 固件 | 正式 `build_platform_software.py --app soc_controller` 编译、BSP 链接与 ELF/BIN 导出通过 |

新增测试为 [`test_enemy_collision.c`](../../../software/Game-Starport/tests/test_enemy_collision.c) 和 [`test_enemy_collision_math.py`](../../../software/Game-Starport/tests/test_enemy_collision_math.py)。批量生成相关测试改为检查返回状态、实际数量增量及独立两两间距；原武器效果断言仍保留。旧推开测试改为验证合法起点下持续不重叠，固定回放校验值随新轨迹和绕行状态更新。

主机工具链的动态 UBSan 库未安装；使用编译器的 trap 模式执行了同一组未定义行为检查，不依赖该运行库。该检查不等于内存 AddressSanitizer。

## 产物与复现

PC 游戏及同目录资源包：`build/starport_collision/starport_game.exe`、`starport.spak`。

RV32 固件：`build/platform_software/soc_controller/soc_controller.elf`、`soc_controller.bin`。未重新打包下载目录或 Flash 镜像，也未将编译产物加载到设备。

在 Engine 目录执行：

```powershell
cmake --build build/starport_collision -j 6
ctest --test-dir build/starport_collision --output-on-failure -j 6
```

`summary.json` 保存本次源码及产物哈希，`ctest.log` 和 `ctest_details.log` 保存通过记录，`firmware_summary.json` 保存完整 RV32 编译命令。

## 验证边界

22 像素圆小于部分 32/40 像素角色贴图，贴图边缘可遮挡。局部绕行仍可能受困于复杂包围；没有引入全局寻路。硬碰撞会改变路径、聚集与到达玩家的时刻，出生点占用也会影响实际生成数。本次 768 人检查是主机逻辑与容量检查，不是更改正式人数上限或板端性能承诺。实际板端帧率、手柄手感、HDMI 显示和冷启动尚未验证。
