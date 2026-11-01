# Ti60 软件渲染与同屏显示板

2026-11-01 粒子压力双板对比：软件板已用当前共享源码重新编译，尺寸统一为 **8/16/24/32**，星河仍为 6/10/16/24。四档各 32,768 粒子的 CPU 像素检查通过；应用区固件包已生成，**本次尚未烧录或进行双板实测**。当前 HDMI 状态协议为 v5，现有软件板位流继续使用，详见 [固件包与验证记录](docs/particle_stress_20261101.md)。

2026-10-20 新增纯色填充、图片复制和透明混合三个可调场景，HDMI 状态协议更新至 v4。两板需配套更新位流和固件，资源与电脑端验证见 [本次记录](../Engine/docs/demo_controls_20261020.md)；下面的实板性能数字属于此前版本。

当前加速板统一使用 `soc_controller` 固件，网页选择 Demo / 游戏即可切换板端画面，无需重新加载。两板显示接口均为 v8；画面、显示高度和 HDMI 状态随完整新帧一起切换。当前构建与验证见 [切换重影修正记录](docs/atomic_switch_20261018.md)，下面的分辨率性能数据是切换改造前的实测。

网页统一从 [启动控制台.cmd](../Engine/web/controller/启动控制台.cmd) 打开，浅色界面内选择“渲染Demo”或“像素游戏”，共用加速板 UART。详见 [统一网页控制台](../Engine/docs/xbox_serial_control.md)。

当前方案：基础与粒子 Demo 每侧原生绘制 **960×1080**，左右直接拼满 **1920×1080**。游戏仍为 **960×540 → 1920×1080**。纯 CPU 渲染算法未优化；最新构建与实测见 [原生分辨率试验](docs/native1080_20261018.md)。

原生基础 Demo 单板短测：FPGA **58.0 FPS**、纯 CPU **5.0 FPS**；默认 1024 粒子加速侧 **60.0 FPS**，显示错误均为零。基础 Demo 采样有 2 次重复刷新；CPU 测量不含 HDMI RX 和第二路扫描竞争，双板物理链路尚未验收。

此前 **480×540** 版本基础 Demo 单板实测为 FPGA 60.0 FPS、纯 CPU 15.8 FPS；这些是上一版数据，见 [历史全屏记录](docs/fullscreen_20261018.md)。

此前 960×540 版本的纯 CPU 单板结果为基础 10.4 FPS、1024/4096 个 16×16 粒子 5.0/1.4 FPS。这些是旧尺寸的历史数据，见 [历史实测记录与读回画面](docs/cpu_board_20261018.md)。

2026-10-18 复核：补充完整 1080p 接收/拼接系统测试，修正游戏敌人边界中的旧分辨率，并缩小相应空间索引；纯 CPU 渲染代码与两板 RTL 均未改动。见 [测试复核与优化决定](docs/review_20261018.md)。

加速板仍是 `../Engine/`；本目录是第二块相同 Ti60F225 V4 板的独立工程。两块板都使用 Sapphire CPU 250 MHz、核心/AXI 200 MHz。**本板的基础 Demo 和粒子画面由 CPU 逐像素绘制，未实例化 Engine 绘图加速器。** HDMI 接收、DDR 搬运、扫描显示、拼接和游戏放大由显示逻辑完成。

## 接线与画面

```text
加速板 HDMI TX ──HDMI线──> 软件板 HDMI RX
软件板 HDMI TX ──HDMI线──> 1920×1080 显示器
```

两条 HDMI 链路均为 **1920×1080、60 Hz**，像素时钟 148.5 MHz。

| 加速板固件 | 软件板动作 | 显示器画面 |
|---|---|---|
| `soc_controller` Demo 模式 | 接收左图；CPU 用共享素材、参数和相位独立渲染右图 | 左 FPGA、右 CPU，各为原生 960×1080，无上下黑边 |
| `soc_controller` 游戏模式 | 停止本地 Demo 渲染；接收游戏帧并进行 2 倍整数复制 | 960×540 → 1920×1080，全屏游戏 |

游戏每个源像素复制为 2×2 像素，宽高比例不变，保留像素风硬边缘，不增加原图细节。游戏不进行左右性能对比。Demo 使用原生 960×1080 素材和文字布局，两侧共用相同内容。

基础模式包含动态图片揭示、移动/越界矩形、颜色键和 Alpha；粒子模式支持原来的数量、尺寸、分布、速度、暂停及模式切换。控制仍连接加速板的 UART/网页；软件板从 HDMI 首行的状态区自动取得配置与相位，无需第二路控制线。每块板独立完成和呈现帧，CPU 慢时显示自己的上一完整帧，不要求两边逐帧锁步。

## 文件结构

```text
SoftwareBoard/
├─ ti60_board_top.xml          Efinity 整板工程入口
├─ ti60_board_top.peri.xml     RX/TX、DDR、PLL 和引脚配置
├─ board/                     板级顶层、配置、时序约束
├─ rtl/
│  ├─ video_link_rx.v          HDMI 状态区解析、完整性检查
│  ├─ hdmi_capture.v           RGB565 接收、跨时钟 FIFO、DDR 写入
│  └─ software_video.v         完整帧交接、左右拼接、游戏整数放大
├─ software/main.c            纯 CPU Demo 渲染、配置同步、统计
├─ scripts/                   生成、构建、打包加载、必要检查
├─ sim/                       CPU 像素、短 RTL 与完整 1080p 系统测试台
├─ docs/                      链路协议、加载步骤、验证记录
└─ build/                     可重建的位流、固件、检查结果
```

共用源码直接引用 `../Engine/`，避免两份素材或算法逐渐不同：

- `software/bitblt_demo/`：素材、运动相位、基础绘制命令、HUD。
- `software/drivers/software_render.c`：CPU 的 Fill/Copy/Key/Alpha 和有序场景绘制。
- `rtl/system/graphics_soc.v`：通过 `SOFTWARE_BOARD=1` 选择本板，综合移除绘图引擎及硬件绘制调度器。
- `rtl/display/frame_scanout.v`：复用完整帧所有权管理，支持 960×1080 原生图和 960×540 游戏的 2 倍整数放大。
- `vendor/`：同一 CPU、DDR 和 HDMI TX；RX 使用原厂 V4 HDMI RX 示例。

## 使用入口

- [构建、接线和加载](docs/build_and_load.md)
- [HDMI 状态协议与内存布局](docs/video_link.md)
- [本次构建、仿真和实板检查边界](docs/validation.md)

当前软件板产物为 `build/board/ti60_board_top.bit` 和 `build/download/software_board/software_board.elf`。两板角色使用不同位流，不能混用。当前应用入口为加速板 `soc_controller`、软件板 `software_board`；其他历史 720p 应用与历史检查脚本不属于这套显示配置。
