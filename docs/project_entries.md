# 工程与仿真入口

当前正式入口见[根目录README](../README.md)，当前验收边界见[版本说明](current_validation.md)。整板使用 `ti60_board_top.xml`，统一固件为 `soc_controller`，网页入口为 `scripts/serve_controller.py --open`。

`run_checks.py` 检查参考模型与核心总线；`check_controller.py` 检查网页编码到统一固件的模式 / 参数解析；`check_gamepad.py` 检查游戏输入协议。这些检查不替代完整整机仿真或实板验收。

2026-09-30 的历史无板核验见[交付记录](no_board_delivery_20260930.md)。该阶段完整命令见[复现步骤](reproduce_no_board.md)：`run_no_board_checks.py`、`rebuild_no_board.py`、`verify_delivery.py` 均面向对应历史产物，不能直接作为当前交付完整性的结论。
下列历史生成入口及其验收限制记录2026-09-23状态，不代表当前整板工程。

## 历史生成入口（已由根目录正式工程替代）

| 用途 | 在Efinity中打开 | 设计文件数 |
|---|---|---:|
| 绘图核心 | `Engine.xml` | 7 |
| 完整逻辑系统（CPU、DDR、绘图、显示） | `build/system_source/ti60_graphics_top.xml` | 37 |
| 完整板级系统（含接口包装） | `build/board_current/ti60_board_top.xml` | 38 |

以下仅记录此前生成目录，不再作为日常开发入口。九路控制输入仍未分配，完整IO/CDC约束尚未完成，不能当作已验收下载工程。
`build/system_synthesis`、`build/board_source`保留此前产物，不作为本次更新入口。
自有RTL仍在根目录的 `Engine.v`、`rtl/` 和 `board/ti60f225/` 维护，C程序在 `software/`；
生成目录中的文件是快照，不应直接编辑。修改源文件后，关闭对应IDE工程，再运行：

```powershell
# 在Engine目录运行；前两条只生成文件，第三条只生成接口并整理约束。
python -X utf8 scripts/build_system.py --prepare-only
python -X utf8 scripts/prepare_board.py --output build/board_current
python -X utf8 scripts/prepare_board_timing.py --efinity E:/Efinity/2026.1 --project-dir build/board_current
```

然后重新打开对应XML。第二条会重置新板级工程约束引用，必须接着执行第三条。
第三条不执行综合或布局布线；接口通过也不代表完整板级时序通过。

## 绘图核心

在Efinity中打开 `Engine/Engine.xml`，设计顶层是 `Engine`，仿真顶层是 `engine_tb`。
设计文件共7个：`Engine.v`，以及 `rtl/render/` 下的 `rect_engine.v`、`fill_axi128.v`、
`copy_axi128.v`、`blend_rgb565.v`、`scene_engine.v`、`texture_cache.v`。
头文件搜索目录为 `rtl/include`，测试台为 `sim/engine_tb.sv`（SystemVerilog）。

依赖关系：Engine调用rect_engine和scene_engine；rect_engine调用fill_axi128和copy_axi128；
copy_axi128调用blend_rgb565；scene_engine调用blend_rgb565和texture_cache。

`scripts/run_checks.py`现在从Engine.xml读取设计文件、测试台和头文件搜索目录。
它仍负责生成 `build/fixtures` 测试数据，并通过 `scripts/simulate.do` 设置
`+CASES` 和 `+SEED`。因此补齐工程文件不代表可以省略测试数据和参数直接运行RTL仿真。
该测试台主要检查寄存器、队列和填充写总线，不代替场景、复制或完整系统专项测试。
场景专项入口为 `scripts/simulate_scene.py` / `scene_tb`，复制专项为
`scripts/simulate_copy.py` / `copy_tb`。

## 完整系统

`rtl/system/graphics_soc.v`连接CPU、绘图核心、总线与显示；
`rtl/system/ti60_graphics_top.v`进一步接入原厂DDR控制器。
`scripts/build_system.py`生成 `build/system_synthesis/ti60_graphics_top.xml`并立即启动综合，
不带 `--prepare-only` 时不能把它当成只整理文件的命令执行；新增该选项后只生成 `build/system_source`，不启动综合。生成工程使用复制的源码，应视作生成时的快照。

系统仿真入口为 `scripts/simulate_soc.py`：

| 应用参数 | 测试台 | 范围 |
|---|---|---|
| soc_fill_smoke | soc_fill_tb | CPU执行绘图固件、共享总线、行为内存 |
| soc_display_smoke | soc_display_tb | CPU、绘图、显示、跨时钟域与TMDS |
| soc_scene_smoke | soc_display_tb（SCENE=1） | CPU场景绘制与显示 |
| soc_game_replay | soc_display_tb（GAME=1） | 游戏固定回放与显示 |

系统仿真需要对应的已构建固件；游戏回放还需要参考结果。
脚本使用Sapphire的ModelSim模型，不能用综合用CPU网表替代。
行为内存仿真不等于真实DDR控制器或板级电气、时序验收。

## 板级工程

源包装为 `board/ti60f225/ti60_board_top.v`。
`scripts/prepare_board.py`只生成板级源工程，入口为
`build/board_source/ti60_board_top.xml`，接口文件为同目录的 `ti60_board_top.peri.xml`。
它收集全部自有RTL、板级包装、原厂CPU/DDR和HDMI依赖，不使用核心工程的7文件清单替代系统清单。
生成目录同样是源码快照；2026-09-23另行生成了 `build/board_current`，没有覆盖旧 `build/board_source` 产物。
按键引脚及完整板级时序的未完成项仍以 `board/ti60f225/README.md` 为准。

## 在IDE里查看

修改前打开的工程需要关闭后重新打开Engine.xml，Design应显示7个设计文件。
若编辑器有未保存修改，先处理这些修改，再重开工程，避免旧会话覆盖新配置。
软件C源码及其他测试台不属于这个核心综合文件集，不应全部加入Design。
