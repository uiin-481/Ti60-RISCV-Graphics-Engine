# 星港清剿 · Starport Cleanup — V8G 手绘无限地图完整工程

**基于 V8F 无限地图工程升级的 V8G 美术集成版。** 将玩家确认的深蓝工业金属地板和六种小型工业场景接入实际 RGB565 游戏渲染。原有角色、Boss、武器与玩法逻辑保持原版。

## 一句话

C11 固定 Tick 游戏核心 + RGB565 指令式软件渲染 + Win32/GDI PC 适配器。FPGA/RISC-V 平台**尚无可运行板级实现**，但已提供 `include/sp/` 中的公共接口及协议草案。

## 源码目录

| 目录 | 职责 | FPGA 移植价值 |
|---|---|---|
| `src/core/`, `include/sp/game.h` | 游戏、升级、敌人、Boss、碰撞、Shift 冲刺与擦弹 | 复用 C11 游戏规则 |
| `src/view/`, `include/sp/game_view.h` | 镜头、实体转 RGB565 渲染指令 | 复用但需适配平台配置 |
| `src/render/`, `include/sp/render.h` | 软件渲染与命令结构 | 作为 FPGA 输出的参考实现 |
| `platform/pc/` | Win32 入口与内嵌 RGB565 头文件 | PC 对照基线；Win32 文件不参与板级编译 |
| `platform/riscv/` | 当前只有边界说明 | 需要编写板级 BSP/设备驱动 |
| `assets/` | 实际使用的原生 PNG 及少数测试源素材 | 转换为 RGB565 数据，可选择烧录到 Flash/DDR |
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

Python PNG 回归检查依赖 Pillow：`python -m pip install pillow`。未修改 PNG 时，Windows 可直接使用仓库内已转换的 RGB565 头文件。

## 游戏内容 (V8G)

PC 端无限滚动工业地形（512px 手绘重复地板、512px 分区的六种少量固定场景）；玩家使用 32×32 六套动画，含蓝紫 Shift 四方向闪现；三条武器进化路线与 HUD；五分钟生存结束后进入 AEGIS-Ω 三阶段终局弹幕 Boss 战，最终不再刷普通怪，Boss 转身/入场与独立能量球、方向正确的横纵激光动画、擦弹计分，击败后进入结算。

## 资源保留标准

1. `assets/` 里运行使用的 PNG 与 `tools/rgb565_assets.sha256` 中的资源一一对应，预生成数据位于 `platform/pc/*.h`。
2. 为保证**已有测试和素材再生成**可复现，额外保留 `assets/source/pierce_source.png`、`assets/source/blast_plasma_source.png` 以及 `assets/title/title_concept_source.png`。这三张是**开发/测试输入，不是运行时纹理**。
3. 移除了 V8E 的两张 AI 概念母图及对应的可选再绘制生成器，但**最终 V8E PNG 和 RGB565 C 头文件均保留**。如需重新设计其视觉，请直接编辑最终 PNG 并重新运行 `tools/build_player_dash_header.py` / `tools/build_boss_laser_fx_header.py`。
4. 原生 PNG/RGB565 素材仅支持约定的透明色 `0xF81F` 与不透明像素，相关渲染/裁切测试不要删。

## 团队移植之前

先阅读 [`docs/FPGA_PORTING_GUIDE.md`](docs/FPGA_PORTING_GUIDE.md)、[`docs/GITHUB_HANDOFF.md`](docs/GITHUB_HANDOFF.md) 和 [`platform/riscv/README.md`](platform/riscv/README.md)。目前没有真实 FPGA bitstream、板级可执行文件、官方 BSP、DDR/显示引脚映射或已验证的 MMIO 基址。需要队友在目标板上确认。

**License 注意：** 这个交接包没有替项目作者选择开源许可证。公开仓库前，请确认代码与素材的分享权限，必要时添加由所有权利人认可的 `LICENSE`。

## V8G 手绘无限地图（PC 默认启用）

`platform/pc/win32_main.c` 把 `game_config.infinite_map` 设为 `1`；游戏逻辑以
256 像素为单位重置局部 Q16.16 坐标，64 位 `map_origin_*` 负责长期探索。
地图由 `assets/map/floor_tile_512.png` 无限重复、`facility_prefabs_6x160.png`
中的 6 种工业小场景确定性点缀，不需要分配无穷大的地图数据。
场景目前属于**纯装饰性地面设施**，不阻挡角色或敌人，以确保自动寻路、
Boss 弹幕可正常运作；以后如需实体建筑碰撞，可扩展到分区碰撞检测。

旧的固定地图回放兼容： `sp_game_config_default()` 保持 `infinite_map=0`，
只有 PC 正式运行入口启用无限地图。完整说明见 `docs/INFINITE_MAP_PORTING.md`。

### 美术资源与重建

- `assets/map/source_art/` 保留了你选定的 512px 地板及 6 张独立建筑美术源图。
- `assets/map/floor_tile_512.png` 和 `assets/map/facility_prefabs_6x160.png` 为实际运行纹理。
- `platform/pc/infinite_map_art.h` 是这两张 PNG 的预转换 RGB565 字节数据，PC 运行时不读取 PNG。
- 修改源图后，在开发机安装 Pillow，依次运行 `python tools/generate_infinite_map_art.py` 和 `python tools/build_infinite_map_header.py`，随后更新 `tools/rgb565_assets.sha256` 里三项哈希。
- 新设施是无碰撞装饰，避免对原有战斗或敌人追踪造成意外影响。

本项目的 Windows 一键构建仍为 `publish_starport.cmd`；有关原生 640×480 渲染与 FPGA 显示适配，请看 `docs/INFINITE_MAP_PORTING.md`。
