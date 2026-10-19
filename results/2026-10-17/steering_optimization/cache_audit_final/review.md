# 前置失败查询专项检查

冻结正式源码 SHA-256：`515e703b835f44e05945eeb35a6387d50c776ac9d8574c6ef4fccaa1baa34af2`。本目录只保存测试及副本，不改正式源；旧 cache_audit、cache_audit_gated 记录保留。

测试先调用最终 `cached_steering_failure(e,i,vx,vy,SV_Q)`，只有未命中时才执行 `steer_enemy`。所有旧失效边界继续覆盖，包括 epoch 回绕、owner 切换、同地址恢复、同格几何变化、成员进入/离开、死亡补员、step/turn、禁用期间尾部缩小/高槽新增、全局快捷命中、工作区覆写。

另将原 baseline 独立编译为一个翻译单元，在四向紧邻包围的同一起点上，分别运行 `advance_enemy` 的 256、1024、30720 时长。最终候选必须确实命中 predicate 且不调用 steer，同时整个游戏状态与执行前及原 baseline 逐字节一致，包含位置和 turn。

前置路径依赖的生产不变量：失败记录只来自原直线移动受阻后调用的 steer。其阻挡体与起点距离严格小于 `22 + sqrt(2)*288/256 < 24` 像素；path_clear 使用的起点相对坐标向零取整只会缩短该距离，因此该阻挡体同样证明长步的 path_clear 必为假。查询区域包含原第一步的阻挡体；完整 step 键及局部几何未变时，原首步受阻、绕行失败、立即停止的结果保持不变。只对初始未转向步使用此快捷路径。

插桩现在位于最终 predicate，分别统计 predicate 调用、命中、未命中、全局命中、实际 steer 调用与 sv_step 调用。1952 人快照 120 步中，前两步为禁用/建立缓存；后 118 步每步 1952 次全局命中、实际 steer 调用为零。完整统计见 summary.json。这是主机执行统计，不等同于板端时间收益。

复现命令：`python results/2026-10-17/steering_optimization/cache_audit_final/run_cache_checks.py`。未重复运行此前已通过的 312/848 差分。
