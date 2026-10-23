# Ti60 图形系统与 ESP32-S3 无线控制台

本仓库包含 FPGA 图形加速板、ESP32-S3 无线控制台和纯 CPU 对照显示板三个配套工程。

| 目录 | 用途 | 使用说明 |
| --- | --- | --- |
| `Engine/` | Ti60F225 图形加速核心、RISC-V 固件、渲染 Demo、Starport 游戏与电脑网页控制台 | [Engine](Engine/README.md) |
| `ESP32S3/` | Wi-Fi 网页控制、Xbox BLE 手柄输入与 UART 转发 | [ESP32-S3](ESP32S3/README.md) |
| `SoftwareBoard/` | 纯 CPU 对照渲染、HDMI 接收和双板画面拼接 | [SoftwareBoard](SoftwareBoard/README.md) |

三个目录保持并列：SoftwareBoard 直接引用 Engine 的共享源码，ESP32S3 的主机检查也使用相邻 Engine 的协议解析器。ESP32S3 固件使用自身的网页资源，可在其目录内独立通过 PlatformIO 构建。

## 工程入口

- 加速板：使用 Efinity 打开 `Engine/ti60_board_top.xml`，板端统一固件为 `soc_controller`。
- 无线控制台：在 `ESP32S3/` 内运行 `pio run`，环境为 `esp32s3_supermini`。
- 软件显示板：入口为 `SoftwareBoard/ti60_board_top.xml`，构建和加载见 [双板说明](SoftwareBoard/docs/build_and_load.md)。

FPGA 构建还需要官方 `Ti60F225_DemoBoard_v4/` 资料包，按各工程说明放在仓库根目录，与上述三个目录并列。该资料包需自行取得，不包含在本仓库中。SoftwareBoard 的生成工程包含本机路径，迁移后需按构建说明重新生成。

源码、配置、必要的 CPU 启动数据以及 Engine 的验证记录纳入版本管理；构建缓存、生成位流、下载包和本机私有配置保留在本地。各版本的仿真、编译、烧录与实板验证范围见对应工程文档。
