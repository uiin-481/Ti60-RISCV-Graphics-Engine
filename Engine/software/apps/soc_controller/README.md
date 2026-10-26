# Demo 与 Starport 统一固件

当前正式构建入口为 `scripts/build_platform_software.py --app soc_controller`。`main.c` 处理 UART 与模式调度，`demo_mode.c` 运行基础 Demo，`game_mode.c` 将 Starport 的游戏逻辑、素材和绘制命令接到 FPGA。有效游戏核心位于 [`software/Game-Starport`](../../Game-Starport/)。

Xbox 震动由游戏核心的实际事件触发：菜单确认、冲刺、爆发、受伤、失败和胜利分别产生一次反馈。`sp_runtime_step()` 在命中停顿时清空当步反馈；`game_mode.c` 每帧最多运行 1 个逻辑步，把当步事件通过 UART 输出 `HAP <mask>`，交给电脑串口网页或 ESP32 驱动各自连接的手柄。切离游戏输出 `HAP 0` 停止震动。此路径不修改战斗判定、技能冷却或状态哈希。

基础 Demo 的多窗口合成、昼夜山湖、色彩律动把命令写入 DDR 双槽命令表（`0x5400000`/`0x5500000`），整帧交给帧调度器执行，CPU 不再逐条写引擎寄存器；超过 16384 条时退回寄存器提交。星河精灵与相位无关的量预计算于 `0x5600000`。实测与剩余的 GPU 访存瓶颈见 [Demo 性能优化记录](../../../results/2026-10-26/demo_perf/README.md)。

切换模式先完成在途帧，再切换显示配置；`APP 0/1` 在新模式首帧实际呈现后回复。Demo 素材启动时准备，Starport 素材首次进入时解包并跨模式保留。重新进入游戏模式会回到标题页。

## 游戏与操作

Starport 原生画面为 960 × 540，顶部 HUD 高 64 像素，地图为 1024 × 768，镜头跟随玩家。正常流程为标题 → 生存战斗/升级选择 → 五分钟后的 Boss → 结算。普通局没有永久无敌，也不按指定人数自动补员。当前共享 PC/FPGA runtime 的普通敌人上限为 256；Boss 弹幕有独立容量，256 不代表全部绘制对象数量。

通过 [统一控制台](../../../web/controller/启动控制台.cmd) 选择“像素游戏”，连接开发板 UART，等待模式确认后启用手柄。游戏由开发板 HDMI 输出。

| 手柄 | 当前动作 |
| --- | --- |
| 左摇杆/十字键 | 移动；升级界面左右选择 |
| A | 标题开始、确认升级 |
| B | 从暂停恢复 |
| X | 主动冲击波，按下触发，受冷却限制 |
| Y | 向移动方向或当前朝向冲刺 |
| Menu | 战斗暂停/恢复 |
| View | 结算后回到标题页 |

普通射击与无人机自动攻击。LB/RB 当前不调整游戏人数。开发者控制台提供 `help`、`spawn`、`demo`、`god`、`weapon`、`upgrade`、`evolve`、`boss` 等命令，命令是否可用由真实游戏阶段检查。

呼吸回血：连续 5 秒游戏时间未受到实际伤害后，按每秒最大生命的 5% 逐步恢复，满血停止；再次扣血会清除恢复余量并重新等待。暂停、升级选择、结算和命中停顿期间不推进回血。PC 与 FPGA 共用此规则，生命上限升级会相应提高恢复速度。

主动冲击波：基础伤害 4，初始充能时间 5 秒；每次升级伤害 +2、充能时间缩短 0.5 秒，最快 3 秒。伤害范围半径 160 像素，对 Boss 保留额外 3 点伤害，开局可立即使用。

普通敌人使用直径 22 像素的实体碰撞：追踪受阻后尝试两侧绕行，冲刺受阻但不转向，隐身闪现只检查落点。生成位置被占用时不创建敌人，`spawn` 返回实际生成数量。PC 与 FPGA 共用实现；本次主机验证和固件编译记录见[碰撞接入报告](../../../results/2026-10-22/starport_collision/report.md)，尚未进行该版本的上板验收。

“目标敌人数”只用于显式压力演示，范围 0～256：正数启用补员与无敌演示，0 关闭演示并恢复此前无敌设置，不表示清空普通局敌人。标题/升级/结算时收到的设置会待进入战斗或暂停阶段后应用。演示人数是补员目标；自然生成、击杀及容量约束仍执行，不能把目标当作当前在场数量。重开不保留已消费的演示设置。

## 计时、呈现与内存

游戏规则每步固定为 1/60 秒。主循环使用 64 位 CLINT 时间，每呈现一帧最多运行 1 个逻辑步，落后满一步时丢弃落后的时间（过载时游戏放慢，不补跑）；调试停顿超过约四分之一秒时重新建立时间基准。PC 版 `win32_main.c` 使用相同策略。短暂命中停顿由共享 runtime 管理，输入边沿会保留到实际消费。画面呈现次数与逻辑步数分别计量，不能据 60 Hz 更新目标推断实板 FPS。

PC 与 FPGA 使用相同 core、runtime、view 和资源包。PC 将命令送入 RGB565 软件渲染器；CPU将Fill/Copy/Color Key/Alpha命令编码为固定格式，通过双槽帧调度器一次提交。FPGA依次执行列表并发布完整帧，CPU可同时准备另一帧。素材、命令和状态的 DDR 地址来自 [`starport_board.h`](../../include/starport_board.h)：

| 地址 | 用途 |
| --- | --- |
| `0x06000000` | 解包纹理，预留 16 MiB |
| `0x07000000` | `starport.spak`，预留 4 MiB |
| `0x07400000 / 0x07500000` | 两个64字节命令槽，每槽最多16384条 |
| `0x07600000` | 原生绘制命令工作区 |
| `0x00a00000` | Starport 状态记录 |

Flash 启动从 Flash `0x00400000` 读取资源包；JTAG 下载包显式指定 DDR 预装资源来源。解包检查结构、容量及校验值。状态记录包含已提交/已呈现帧数、逻辑步耗时、命令生成耗时、硬件绘制耗时、CPU提交耗时、等待显示/命令槽耗时、实际呈现 FPS×10、下溢与读错误计数；字段定义以 `game_mode.c` 为准。

## 构建与验证

在 Engine 目录执行：

```powershell
python -X utf8 scripts/build_platform_software.py --cc <RISC-V-GCC路径> --app soc_controller
python -X utf8 scripts/package_firmware.py --app soc_controller
```

固件输出为 `build/platform_software/soc_controller/`；下载包为 `build/download/soc_controller/`，同时包含匹配的 `starport.spak`。这些命令只构建和打包，不能替代位流时序检查、下载校验或实际 HDMI/手柄验收。

主机行为验证包括 Game-Starport 的 CMake/CTest（生产资源包、真实 RGB565 渲染、游戏全部阶段及五分钟流程），以及 `scripts/check_gamepad.py`、`scripts/check_starport_console.py` 的共享协议与真实核心检查。`scripts/check_starport_endgame.py` 属于修改板端临时测试状态的物理检查，运行前必须有匹配的已加载固件与调试连接。

## 256 怪短测（2026-10-23）

普通怪和控制台上限已提高为 256，原刷怪节奏不变。Flash 写入及独立读回通过；演示场景三个采样均为实际 256 怪，实际呈现帧率为 24～34 FPS，显示与固件错误均为零。该数量目前未达到稳定 60 FPS。测量后恢复正常标题，记录见 [`starport_256/summary.json`](../../../results/2026-10-23/starport_256/summary.json)。ESP32 配套固件已编译，当前未连接 USB，尚未刷写。

## 历史原型边界

[`survivor_history.md`](survivor_history.md) 保存旧 survivor 的 4096 人、自动近战/射击/波、可变时长及历史上板记录。`software/survivor/` 和其主机测试仍保留，但当前正式 `soc_controller` 不编译该原型。独立的 `software/apps/game_runtime.c` 则用于 `soc_game_live/stress/visual`，也不是此处的 Starport 主循环。历史性能和通过记录不能作为当前版本的验证证据。

按帧冻结读回使用 `scripts/capture_starport_board.py --output <路径前缀>`，协议和生命周期见 `docs/rect_list.md`；普通状态快照不能证明命令与前台画面属于同一帧。
