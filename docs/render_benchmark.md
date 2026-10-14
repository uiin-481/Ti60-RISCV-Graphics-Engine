# 纯软件与硬件渲染对照

## 2026-10-14：硬件帧交接版 720p 实板对照

当前应用通过两槽硬件帧接口发布 CPU 图像或 FPGA 场景，硬件负责安全换帧。核心保持 158823529 Hz，固定 64 个实例覆盖四种混合模式、裁剪和重叠；两条路径各运行相同的 32 个场景，剔除第一帧后统计。

|指标|纯 CPU|FPGA 加速|
|---|---:|---:|
|渲染 FPS|11.47|187.31|
|实际呈现 FPS|10.00|60.00|

该场景下渲染加速比为 **16.32 倍**。两条路径读取同一核心计数器；CPU 在绘制和缓存发布后结束计时，FPGA 在硬件观察到最后绘制完成时记录结束时间，包含构表、缓存发布和命令配置，排除显示等待及 CPU 晚轮询的时间。实例生成在两条路径的计时外。旧版 184.84 FPS 的结束点由 CPU 轮询取得，因此不单独把两版差值称为算法收益。

最后一帧的 921600 个像素全部一致，显示下溢和读错误为零，结果屏幕呈现已确认；不代表全部 32 帧都进行了逐像素校验，也不代表 HDMI 已目视验收。完整周期、时间戳、位流和固件哈希见[新版结果](../results/2026-10-14/frame_handoff/cpu_gpu_benchmark/summary.json)。本轮仅做短检查，结束后恢复了交互游戏。

生产固件使用当前 `scripts/build_platform_software.py` 和 `scripts/package_firmware.py` 构建，硬件必须包含 `frame_dispatch` 版本 1。加载通过时序的硬件归档后，使用 `scripts/capture_cpu_benchmark.py --load <加载目录> --output <新结果目录>` 读取已完成数据。新的加载和采集脚本会检查帧控制器版本，不能拿它们直接验证以下旧硬件。

## 2026-10-14：上一阶段 720p 实板对照

在当前通过时序与读回检查的硬件上，两条路径使用同一个 Sapphire CPU、158823529 Hz 核心时钟、素材和双缓冲显示链路。每条路径运行相同的 32 个场景，固定 64 个对象，覆盖四种混合模式、裁剪与重叠；统计剔除第一帧，包含后 31 帧。

|指标|纯 CPU|FPGA 加速|
|---|---:|---:|
|渲染 FPS|11.48|184.84|
|实际呈现 FPS|10.00|60.00|

该场景下渲染加速比为 **16.10 倍**。FPGA 计时包含 CPU 构表、缓存发布、命令提交和完成等待；两条路径的实例生成均在计时外。渲染速度不受 60 Hz 显示等待限制。

最后一帧的 921600 个像素与 CPU 参考逐像素一致；显示欠载和读错误均为零。检查在计时结束后执行，不把它说成全部 32 帧均已逐像素验证。结果屏幕已收到显示域呈现确认，HDMI 目视确认仍待用户到板旁完成；此短测试不代表长时间帧率保证。

原始周期、时间戳、硬件归档及固件哈希见[实板结果](../results/2026-10-14/cpu_scene_followup/final_cpu_gpu_benchmark/summary.json)。生产程序现在采样 32 帧；缩小分辨率的联合仿真仍采样 4 帧，本轮仅完成编译，耗时仿真已按用户要求取消，不引用它作为本轮通过证据。复现时先构建和打包生产程序，再用 `scripts/load_game_board.py --app soc_render_benchmark` 加载通过时序的归档，程序结束后使用 `scripts/capture_cpu_benchmark.py --load <加载目录> --output <新结果目录>` 读取数据。

## 以下为历史仿真方法和记录

下文的 320×180 数字保留为历史结果，不作为当前实板成绩。158.824 MHz 版本的同源基线对照、实际仿真记录和测量边界见[本轮频率优化](frequency_optimization_20260930.md)。

2026-09-30已重新执行本测试，进程正常结束、8帧独立像素与软硬件等价校验通过，结果与下列数字一致。新增576帧引擎压力矩阵见[无板交付](no_board_delivery_20260930.md)；它不扩充这里的CPU端到端统计样本，也不提供新的板上加速比。

本项恢复实施。入口是 `software/apps/soc_render_benchmark/main.c`。
两种路径运行在同一个Sapphire RV32IM核、同一份固件、同一系统时钟下，使用同一批素材、实例顺序、背景和帧缓冲。
CPU路径由 `software_render.c` 完成清屏及逐像素复制、颜色键和Alpha混合，不调用硬件绘图命令。
FPGA路径由CPU构建分块表，再提交现有场景引擎。显示、双缓冲、发布及扫描链路共用。

## 正确性与测量范围

固定64个实例，覆盖四种素材模式、裁剪、重叠和实例Alpha覆盖。两种路径分别处理完全相同的四个场景。
独立Python参考渲染器验证每帧像素；软硬件对应帧也必须逐字节一致。
混合仍按RGB565分量执行 `(src*a + dst*(255-a) + 127) / 255` 的整数舍入。

记录两个不同指标：

- 渲染耗时：CPU从开始逐像素渲染到缓存发布完成；FPGA从开始构表到素材发布、命令提交及最后写响应完成。共同的场景实例生成在计时外。
- 呈现帧率：用显示域首次有效像素的时间戳差计算，包含真实等待和重复扫描，不能用固定60Hz代替。

同时保留开始渲染到首次呈现的CPU周期。串口打印在所有测量完成后进行，不进入帧计时。
第一帧单列为冷启动样本，其余三帧只是短样本；不能据此声称P99、长期稳定性或最大精灵容量已测出。
测试顺序是CPU四帧再FPGA四帧，结果必须保留这个顺序和缓存配置。

## 无板验证与上板程序

生产固件为1280×720。`--simulation`构建放在独立的 `_sim` 目录，使用320×180素材与画面、100MHz CPU和74.25MHz像素时钟；扩大消隐使扫描周期仍为60Hz。
联合仿真采用真实CPU模型及带停顿的AXI行为内存，不包含DDR校准、高速串行器、电气特性或真实DDR延迟。
因此汇总中的FPS只能称为该模型下的仿真结果，不能标为720p实板成绩。

在Engine目录运行：

```powershell
$cc = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $cc --app soc_render_benchmark --simulation
python -X utf8 scripts/simulate_application.py --app soc_render_benchmark
python -X utf8 scripts/build_platform_software.py --cc $cc --app soc_render_benchmark
python -X utf8 scripts/package_firmware.py --app soc_render_benchmark
```

仿真结果在 `build/soc_render_benchmark/summary.json`，包含逐帧周期、两种呈现帧率、像素校验和源码/波形哈希。
实际上板使用 `build/download/soc_render_benchmark`，加载流程见 `board_bringup.md`。

## 2026-09-26 仿真结果

最终源码的Sapphire联合仿真通过，8帧共460800个像素与独立参考一致；CPU四帧期间绘图引擎接收命令数为0，FPGA四帧共提交4个场景命令。

| 指标 | CPU纯软件 | FPGA场景引擎 |
|---|---:|---:|
| 后三帧平均渲染耗时 | 7.4652 ms | 1.6071 ms |
| 按平均耗时计算的渲染FPS | 133.96 | 622.25 |
| 按首次有效像素间隔计算的呈现FPS | 30.00 | 60.00 |

该固定场景下渲染耗时比约4.65倍。以上全是320×180行为内存模型结果，不能外推为1280×720实板FPS。
完整扫描检查覆盖14帧、806400个有效像素及同数量TMDS解码像素；实际输出与帧缓冲一致，无仿真错误。

720p生产固件在测速完成后显示CPU/FPGA的RENDER FPS和PRESENT FPS，数值由当次板上计数器生成，结果页绘制不进入测速区间。
[结果页布局预览](../build/soc_render_benchmark/screen_preview.png)是在PC上运行同一屏幕绘制函数，填入上述仿真数值；它不是开发板照片或720p测速结果。
逐帧计时、源码和波形哈希保存在[结果清单](../build/soc_render_benchmark/summary.json)。

## 显示协议

显示接口版本为3。原 `PUBLISH=1` 表示硬件完成发布，仍要求引擎成功且令牌等于最后完成命令。
`PUBLISH=2` 表示CPU已完成写入并执行平台缓存发布；引擎必须空闲，后台必须可用，令牌不能重复。
CPU承担软件完成凭证的真实性。它与硬件发布共用同一换帧和旧帧读取排空逻辑，不通过空绘图命令伪造完成。
程序应只有一个发布者；切换应用需重新初始化整机。
