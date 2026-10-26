# 星港清剿 · Starport 

**此仓库基于 V8E 游戏工程精简而来，角色和 Boss 贴图、RGB565 数据沿用该版本。** 当前共用游戏核心已接入普通敌人的实体碰撞与绕行，规则及验证见下文。清理删除的主要是历史版本说明、展示预览图、未被游戏加载的旧贴图与不必要的 AI 概念原稿。

## 一句话

C11 固定 60 Hz 游戏核心、960×540 原生宽屏界面，以及共用资源包的 PC / Ti60 两个运行入口。Ti60 由 RISC-V 运行玩法，现有 FPGA 矩形引擎执行 Fill / Copy / Key / Alpha，扫描输出 1920×1080 全屏。当前集成说明见 [`../../docs/starport.md`](../../docs/starport.md)。

## 源码目录

| 目录 | 职责 | FPGA 移植价值 |
|---|---|---|
| `src/core/`, `include/sp/game.h` | 游戏、升级、敌人、Boss、碰撞、Shift 冲刺与擦弹 | 复用 C11 游戏规则 |
| `src/view/`, `include/sp/game_view.h` | 镜头、实体转 RGB565 渲染指令 | PC 与 Ti60 共用镜头和宽屏配置 |
| `src/render/`, `include/sp/render.h` | 软件渲染与命令结构 | 作为 FPGA 输出的参考实现 |
| `platform/pc/` | Win32 入口与资源打包源数据 | PC 对照基线；Win32 文件不参与板级编译 |
| `platform/riscv/` | 裸机内存函数；板端入口位于 Engine | 复用正式 BSP 与现有引擎驱动 |
| `assets/` | 实际使用的原生 PNG 及少数测试源素材 | 构建时无损打包，Flash 装载后解压到 DDR |
| `tools/` | PNG → RGB565、校验及打包脚本 | 在主机上预转换，不建议板上运行 Pillow |
| `tests/` | CTest 自动回归 | 仿真与移植对照 |
| `docs/FPGA_PORTING_GUIDE.md` | Ti60/RISC-V 端口建议 | **移植首读** |
| `docs/GITHUB_HANDOFF.md` | GitHub 建仓/任务分配 | 团队协作说明 |

## 编译 / 验收

- **Windows (Visual Studio 2022 + MSVC):** `publish_starport.cmd`（默认仅快速发布游戏；完整测试需使用脚本的 `-RunTests` 或 `run_full_regression.cmd`）。不需要依赖 SDL。
- **Linux (逻辑库与自动化测试；不生成 Win32 游戏 EXE):**

```sh
cmake -S . -B build-release -DCMAKE_BUILD_TYPE=Release
cmake --build build-release -j4
ctest --test-dir build-release --output-on-failure
```

Python PNG 回归检查依赖 Pillow：`python -m pip install pillow`。构建时用 Python 从已转换的 RGB565 头文件生成 `starport.spak`。运行时必须将该资源包放在 `starport_game.exe` 旁边。

## 游戏内容 (V8E)

无限地图（512px 循环工业地板与六种随机分布的 80px 装饰建筑，美术为 10.24 原图缩小一半，无外墙，见 [`../../docs/starport.md`](../../docs/starport.md#无限地图)；旧 1024×768 固定地图仅保留给 `infinite_map=0` 的回放与测试）；玩家使用 32×32 六套动画，含蓝紫 Shift 四方向闪现；三条武器进化路线与 HUD；五分钟生存结束后进入 AEGIS-Ω 三阶段终局弹幕 Boss 战，最终不再刷普通怪，Boss 转身/入场与独立能量球、方向正确的横纵激光动画、擦弹计分，击败后进入结算。

## 资源保留标准

1. `assets/` 里运行使用的 PNG 与 `tools/rgb565_assets.sha256` 中的资源一一对应，预生成数据位于 `platform/pc/*.h`。
2. 为保证**已有测试和素材再生成**可复现，额外保留 `assets/source/pierce_source.png`、`assets/source/blast_plasma_source.png` 以及 `assets/title/title_concept_source.png`。这三张是**开发/测试输入，不是运行时纹理**。
3. 移除了 V8E 的两张 AI 概念母图及对应的可选再绘制生成器，但**最终 V8E PNG 和 RGB565 C 头文件均保留**。如需重新设计其视觉，请直接编辑最终 PNG 并重新运行 `tools/build_player_dash_header.py` / `tools/build_boss_laser_fx_header.py`。
4. 原生 PNG/RGB565 素材仅支持约定的透明色 `0xF81F` 与不透明像素，相关渲染/裁切测试不要删。

## Ti60 运行入口

普通敌人统一使用直径 22 像素的圆形实体。追踪移动检查整段路径，受阻时尝试阻挡者两侧，均不通则停止；冲刺受阻但不改锁定方向和计时；隐身闪现只检查落点，被占用时本次不位移，原计时继续。敌人的状态机、期望速度、玩家与武器命中规则保持原有定义。碰撞圆小于部分角色贴图，因此贴图边缘仍可互相遮挡。

生成、移动、闪现与死亡共同维护世界坐标中的实时网格。随机生成位置被占用时拒绝该位置，批量生成返回实际数量；演示补员目标不保证立即达到。绕行属于局部选择，不保证通过所有包围或凹形障碍。验证记录见 [`../../results/2026-10-22/starport_collision/report.md`](../../results/2026-10-22/starport_collision/report.md)。

当前正式入口是 `Engine/software/apps/soc_controller/game_mode.c`，共享逻辑、镜头和命令生成使用本目录源码。`include/sp/hw_protocol.h` 是原工程的架构草案，当前平台不使用它；设备接口以 Engine 的 `engine.h`、`frame.h` 和 BSP 为准。

PC 中的开发控制台已从玩家入口移除。正常玩法、敌人、升级路线、五分钟生存和三阶段 Boss 保留。按键：WASD / 方向键移动，Enter 确认，Shift 冲刺，Space 爆发，P 暂停，Esc 返回，R 结算后回标题，F11 全屏。
