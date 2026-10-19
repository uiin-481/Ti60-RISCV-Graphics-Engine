# 版本配置与验证状态

## 当前源码入口

整板为 `ti60_board_top.xml`，统一固件为 `soc_controller`，网页位于 `web/controller/`。CPU 250 MHz，核心 200 MHz；Demo 原生 960×1080，游戏原生 960×540，HDMI 为 1080p60。完整拼接 / 放大展示依赖独立 SoftwareBoard。

显示接口 v8 在垂直消隐期间同时切换前台缓冲、显示高度与模式，HDMI 状态协议为 v3。当前软件和硬件入口以源码为准，旧记录中的 `soc_survivor`、独立 Demo 等名称是历史入口。

## 软件与核心验证

2026-10-19 使用独立源码检出目录完成以下检查：

| 检查入口 | 覆盖内容 | 结果 |
| --- | --- | --- |
| `scripts/run_checks.py` | 寄存器接口、10 项参考模型检查、85 个核心 RTL 用例 | 通过 |
| `scripts/check_controller.py` | 网页编码到固件解析的 12 组模式 / 参数用例 | 通过 |
| `scripts/check_gamepad.py` | 6 项网页协议检查，512 组输入、40 组损坏、4 组截断 | 通过 |

上述检查覆盖软件逻辑、协议和核心总线，不包含整板时序、真实 DDR 或双板 HDMI 验收。运行方式见[根目录 README](../README.md)。

## 整板构建与实板验证

2026-10-18 的构建与加载记录保存在配套工程 `SoftwareBoard/docs/atomic_switch_20261018.md`：

- 两板最终布局布线时序通过并生成位流；两份固件和下载包已生成。
- 加速板已加载新 SRAM 位流和 ELF，逐段读回通过。
- 模式切换小画幅仿真曾核对 2,820 个有效像素；之后又修改了地址校验路径，该次仿真不能覆盖最终 RTL 的全部变化。
- 尚未完成实板模式往返、配套软件板加载、双板 HDMI 输出、实体手柄、屏幕端切换延迟及长时间稳定性验证；该版本没有新的性能扫描结果。

对应构建记录为 `build/atomic_switch_20261018/summary.json`，配套交付清单为 `SoftwareBoard/build/delivery_manifest.json`。这些文件属于生成产物，未随源码仓库收录。
