# 2026-11-01 GitHub 整理与检查

在 `master` 上整理从 `e8bb438` 以来的现有工作：古蜀 V56_04、地图与素材、游戏容量与绘制优化、网页和手柄控制、粒子尺寸、软件板应用打包，以及对应实验记录。本次只调整归档规则和说明，没有修改玩法或硬件逻辑。

## 归档范围

- 保留三个工程的源码、正式 PNG / RGB565 素材、再生成所需源图、字体及许可证、预生成头文件和现有测试。
- 保留按日期组织的报告、数据摘要、表格、日志和验证截图。
- 浏览器临时配置、实验中的重复素材、构建缓存、固件、位流和源码快照留在本地。历史记录引用的生成产物路径不保证包含在 Git 中。
- 当前使用说明与按日期保存的历史测量分开：自然敌人上限512、演示目标512、实体容量768、Boss普通弹池768、演示弹池1664。

## 本次验证

| 项目 | 结果 | 记录 |
| --- | --- | --- |
| PC Release 全目标编译 | 通过 | [build.log](build.log) |
| RV32 正式 `soc_controller` 编译、BSP 链接、导出 | 通过 | [rv32_summary.json](rv32_summary.json) |
| ESP32 PlatformIO 编译 | 通过；静态 RAM 53,664 B，Flash 1,719,829 B | [esp32_build.log](esp32_build.log) |
| ESP32 主机协议与输入检查 | 通过 | [esp32_host_summary.json](esp32_host_summary.json) |
| 网页与实际游戏串口解析 | 网页35项通过；1024组载荷、损坏包及短按检查通过 | [gamepad_summary.json](gamepad_summary.json) |
| 五场景、32,768粒子及绘制槽检查 | 通过 | [bitblt_summary.json](bitblt_summary.json) |
| 软件板参考像素与四档粒子尺寸 | 通过 | [software_board_cpu_summary.json](software_board_cpu_summary.json) |
| 游戏 CTest | **60/73通过，13项未通过** | [ctest.log](ctest.log) |

结构化汇总见 [summary.json](summary.json)。测试均针对本次工作区运行；编译与主机检查不代替实际开发板验收。

## 未通过的回归

失败断言：`game_contract`、`enemy_feedback_view_contract`、`v7k_weapon_evolution_contract`、`v7t_boss_phases_and_debug`、`v7t_boss_view_rgb565_and_beam`、`v7v_boss_free_camera_and_animation`、`v7w_boss_spacing_phase_presentation`、`v7y_boss_north_wall_rear_facing`、`v7z_normal_finale_and_boss_cinematics`、`sp_huishi_core_tests`。

进程崩溃：`shoulder_controls`、`attack_fx_sprite_contract`、`sp_gushu_feathers_tests`。

部分断言仍要求旧版96步入场、固定Boss位置、旧穿透数或旧图集布局。`shoulder_controls` 的初始化放在 `assert` 内，Release 关闭断言时不会执行；此次没有修改这些测试。其余失败未逐项定位，不能据此宣称全部只是过期测试，也不能把本次版本标为完整回归通过。

## 复现

从仓库根目录执行；GCC、CMake、Ninja、Node.js、Python/Pillow需已安装：

```powershell
cmake -S Engine/software/Game-Starport -B Engine/build/github_sync -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_COMPILER=C:/msys64/ucrt64/bin/gcc.exe
cmake --build Engine/build/github_sync --parallel 4
ctest --test-dir Engine/build/github_sync --output-on-failure --parallel 4
python ESP32S3/scripts/check_host.py
python Engine/scripts/check_gamepad.py
python Engine/scripts/check_bitblt_demo.py
python SoftwareBoard/scripts/check_cpu.py --output SoftwareBoard/build/checks/github_sync_20261101
```

RV32与ESP32的构建方法见各工程说明，编译器路径按本机安装位置填写。本次没有烧录、物理断电冷启动、手机/手柄人工操作或新的实板帧率测试。
