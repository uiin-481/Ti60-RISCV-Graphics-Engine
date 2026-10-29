# 正式版 Flash 固化（2026-10-29）

把复制核心源读预读 RTL、热段/Boss 优化固件和游戏加量（384 敌人、640 Boss 弹）写入 Ti60 加速板 Flash。

## 构建

- `ti60_board_top.xml` 布局种子 2 → 5：测试工程中种子 2/3 时序不过；正式工程另用 `work/official_seeds_20261029` 并行试了种子 4/6/7，均不过（最差建立 −0.195 / −0.042 / −0.005 ns，`seeds.out`）。仍单线程，可复现。
- `build_board.py` interface → map → `prepare_board_constraints.py`（`board_timing.sdc` 6 行寄存器名随综合更新）→ pnr → pgm；最小建立 / 保持余量 +0.053 / +0.018 ns。
- `package_flash.py`：FPGA 镜像 979,609 B，应用 158,398 B，资源包 3,209,298 B。

## 写入

- `program/`：`program_starport_flash.py --jtag-clock 3000000`（新增参数，默认仍 6 MHz）。8 MiB 原 Flash 完整备份 `program/flash_before.bin`（哈希见 `backup.json`）。FPGA 镜像首次校验不一致，厂商工具自动重写后校验成功，但脚本因日志含 ERROR 中止。
- `complete_program.py`（改自 10-26 同名脚本）：日志判断改为“最后一次 ERROR 之后出现成功标记”；新增 `--hz=`、`--from=`。
  - `attempt1/`（3 MHz）：FPGA 镜像独立读回一致；应用镜像首次校验不一致后自动重写成功，被旧判断中止。
  - `attempt2/`（3 MHz）：应用镜像在“解锁扇区”命令超时。
  - `attempt3/`（1 MHz）：FPGA、应用镜像读回一致；资源包在“解锁扇区”命令超时。
  - 最终（1 MHz，`--from=2`）：资源包写入，三个镜像均在 1 MHz 下独立完整读回，与烧录包逐字节一致（`summary.json`）。
- 超时都发生在擦除前的解锁命令，重试即过；最终验收以独立完整读回为准。

## 启动核验

重新配置同一正式位流后由片内启动程序从 Flash 读固件和资源（未由主机加载 ELF）。`verify_boot.py`：资源来源 `0x464c5348`（Flash）、3,209,298 B，呈现帧数 752 → 874（2 s），下溢、读错误、固件错误均为 0（`runtime_summary.json`）。

2026-10-29 断电冷启动后用户看显示器确认 HDMI 画面正常。
