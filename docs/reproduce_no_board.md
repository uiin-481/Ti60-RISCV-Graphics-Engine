# 无板工程复现步骤

正式源目录是Engine；打开 `ti60_board_top.xml`。包解压后保留Engine与Ti60F225_DemoBoard_v4依赖子目录的相对位置。

## 工具

本次使用Windows、Python 3.12、Efinity 2026.1.132.4.5、ModelSim 2020.4、本机GCC、MounRiver提供的RISC-V GCC12。Python依赖见 `requirements.txt`。Efinity/IP许可证由工具正常检查；保留厂商声明，包内依赖供本项目重建使用。

ModelSim的vmap/vlib/vlog/vsim及本机gcc须在PATH。以下命令全部在Engine目录执行，每条非零退出都表示失败；不能跳过后继续宣称通过。

## 解压包校验

```powershell
python -X utf8 scripts/verify_package.py
```

这校验ZIP清单中的所有文件，不代表又运行了一次仿真或实板测试。原机器的 `verify_delivery.py` 证据包含原绝对路径；迁移后必须重建本地记录。

## 固件

```powershell
$compiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $compiler --app soc_game_live
python -X utf8 scripts/build_platform_software.py --cc $compiler --app soc_game_live --simulation
python -X utf8 scripts/build_platform_software.py --cc $compiler --app soc_render_benchmark
python -X utf8 scripts/build_platform_software.py --cc $compiler --app soc_render_benchmark --simulation
python -X utf8 scripts/package_firmware.py --app soc_game_live
python -X utf8 scripts/package_firmware.py --app soc_render_benchmark
python -X utf8 scripts/build_platform_software.py --cc $compiler --app soc_game_stress --stress-count 2048
python -X utf8 scripts/package_firmware.py --app soc_game_stress
```

生产固件为720p，仿真固件为320×180且存于独立 `_sim` 目录。

## 正式板级源码构建

正式peri.xml是工程输入，日常重建直接使用它。只有修改 `board/ti60f225/board.json` 后，先执行 `python -X utf8 scripts/configure_board.py --efinity E:/Efinity/2026.1`，然后审查新的引脚和电气设置。

```powershell
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow interface
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow map
python -X utf8 scripts/prepare_board_constraints.py
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pnr
python -X utf8 scripts/build_board.py --efinity E:/Efinity/2026.1 --flow pgm
```

检查 `build/board/pnr_summary.json` 的PASS、所有建立/保持余量非负、`pgm_summary.json` 的PASS和真实存在的 `ti60_board_top.hex`。工具退出0不是充分条件。PGM需要PNR生成的LBF，脚本使用同一个work_pnr目录。

## 所有无板检查

```powershell
python -X utf8 scripts/run_no_board_checks.py
```

按顺序执行软件参考、绘图/混合、32/64场景、总线、显示、CDC、平台/缓存、游戏回放、两个实际CPU应用和576帧压力矩阵。运行期间不要编辑源码。输出都保存在build，压力输入由脚本生成，不依赖封存旧输入。

## 无旧缓存的独立重建

```powershell
python -X utf8 scripts/rebuild_no_board.py --efinity E:/Efinity/2026.1 --cc $compiler
python -X utf8 scripts/verify_delivery.py
```

独立重建每次新建目录；验证四份固件BIN与当前固件相同，并检查新PNR/位流。耗时随电脑不同，不预设两小时等待为成功。`verify_delivery.py`必须打印PASS；文件中的 `hardware_tested` 仍为false。

## 再次封存

```powershell
python -X utf8 scripts/package_no_board_delivery.py
```

输出为 `build/delivery/Ti60_no_board_delivery_20260930.zip` 和同名 `.sha256`，另有 `summary.json`。日期是本交付版本名；需要区分后续发布时应修改发布文件名并更新相应文档。
