# ESP32-S3 Ti60 无线控制台

面向 ESP32-S3 SuperMini 的独立 PlatformIO 工程。手机或电脑连接 ESP32 热点后，通过 Captive Portal 打开网页；Xbox Series 手柄通过 BLE 直接连接 ESP32；ESP32 使用 UART 与 Ti60 加速板通信。

```text
手机 / 电脑 ── Wi-Fi ── ESP32-S3 ── UART ── Ti60 FPGA ── HDMI
                         │
Xbox Series 手柄 ── BLE ──┘
```

网页资源全部位于本工程 `web/`，编译时压缩并嵌入固件。构建、烧录不依赖相邻的 Engine 工程，也不需要单独上传文件系统。当前五种 Demo 为多窗口合成、昼夜山湖、色彩律动、星河精灵、粒子压力，保留液态玻璃手柄、下拉选择、数字步进控件、手机布局及运行数据。

## 接线

| ESP32-S3 | Ti60 加速板 |
| --- | --- |
| **GPIO4 / TX** | FPGA 的 QSE-40 / UART RX |
| **GPIO5 / RX** | FPGA 的 QSE-39 / UART TX |
| GND | GND |

4 和 5 是 ESP32 的 **GPIO 编号**，39 和 40 是 FPGA QSE 接口的针脚编号，两者不能混用。串口为 **115200、8N1、无流控**。使用 3.3V 电平并共地；当前 FPGA UART 已移到 QSE-39/40，不再连接原板载 USB 串口。

ESP32 可通过 Type-C 供电、下载和查看日志，USB 日志与 UART1 控制数据分开。目标配置为 ESP32-S3、4MB Flash，不依赖 PSRAM。PlatformIO 使用通用 S3 板定义并明确覆盖 Flash 容量和分区。

## 编译与烧录

在 VS Code 安装 PlatformIO，打开**本目录 `ESP32S3/`**，选择 `esp32s3_supermini` 环境，执行 Build / Upload。命令行等价操作：

```powershell
pio run
pio run -t upload --upload-port COM7
pio device monitor -p COM7 -b 115200
```

将 `COM7` 换成 ESP32 实际串口。首次下载时，若未进入下载模式：按住 BOOT，按一下 RESET，再松开 BOOT。下载完成后按 RESET 启动。

输出位于 `.pio/build/esp32s3_supermini/`，包含 `firmware.bin`、`bootloader.bin` 和 `partitions.bin`。使用 PlatformIO Upload 会按正确地址一起烧录。

依赖固定在 `platformio.ini`：Espressif32 6.13.0、Arduino ESP32 2.0.17、NimBLE-Arduino 2.5.1、XboxControllerNotificationParser 1.0.5、WebSockets 2.7.3、ArduinoJson 7.4.2。

## 使用

1. 给 FPGA 和 ESP32 上电，FPGA 运行当前 `soc_controller` 统一固件。
2. 手机或电脑连接开放热点 **`Ti60-Controller`**，无需密码。
3. 系统检测到热点登录页后，会尝试自动打开控制台。固定地址是 **[http://192.168.4.1/](http://192.168.4.1/)**。
4. 打开 Xbox Series 手柄，长按顶部配对键至指示灯快速闪烁。ESP32 自动扫描、配对并订阅手柄报告。首次连接后按一下按钮，让网页显示收到的手柄状态。
5. 网页选择“基础 Demo”或“Starport”。显示“FPGA 已确认模式”后操作手柄。

手柄重新配对后，如果保存的绑定无法完成加密认证，ESP32 只解除该手柄的旧绑定，随后重新扫描并建立新配对。普通连接失败或 HID 服务发现失败不会清除绑定。实测手柄重新开机后仍可发送 `060000` 广播，因此不凭厂商广播内容推断用户是否正在重新配对；绑定查询使用规范化的身份地址。单设备解绑接口见 [NimBLEDevice::deleteBond](https://h2zero.github.io/NimBLE-Arduino/class_nim_b_l_e_device.html)。

2026-10-23 实板恢复记录：修改前发现手柄并建立 BLE 链路后，加密认证反复返回 520（连接超时），旧绑定仍存在。修正后 PlatformIO 编译、COM22 烧录和写入校验通过，使用者确认“已常亮，网页连接和按键都正常”。本次未追加重复配对、压力或震动测试；记录见相邻 `work/esp32-ble-repair-20261023/summary.json`。

键盘、手机横屏触控和蓝牙手柄连接即用。新的明确操作自动接管，旧输入的周期刷新不会抢回控制；网页“停止控制”释放当前输入，下次新操作自动恢复。摇杆阈值由 ESP32 执行。关闭网页、让手机熄屏或断开 Wi-Fi，不会停止已经通过蓝牙连接的手柄。蓝牙连接断开时，ESP32 向 FPGA 发送按键全部松开。

## 键盘与手机触控

进入 Starport 后，电脑可直接用 WASD / 方向键移动，Enter 确认、Esc 返回、空格爆发、Shift 冲刺、P 暂停、R 重开。手机横屏自动进入摇杆与按钮布局，支持多指同时移动和动作；旋转、离开页面时释放触控。竖屏和“设置”入口使用常规控制台。

网页输入使用 WebSocket JSON：`{"command":"input","held":1,"events":0,"takeover":true}`。`held` 为低四位方向，`events` 为现有六种单次动作；仅新操作使用 `takeover:true`。持续方向每 100 ms 以 `takeover:false,events:0` 刷新。ESP32 保存当前来源，网页断开只释放它自己的输入；网页失联 450 ms 释放，FPGA 输入超时 500 ms 释放。蓝牙手柄也定期刷新持续方向，无需页面保持前台。

## Captive Portal

- ESP32 创建无密码热点，地址固定为 `192.168.4.1`，最多 4 个 Wi-Fi 客户端。
- DNS 将域名解析到 ESP32；HTTP 对 Android、iOS、Windows 的联网检测路径和非控制台主机名返回重定向。
- 网页通过端口 80 加载，通过端口 81 的 WebSocket 与 ESP32 交换设置和状态。
- 所有脚本、样式、图片均随固件保存，无需互联网或电脑上的服务。

热点使用 **20 MHz** 带宽。默认在开机时扫描一次周围网络，根据收到的信号强度及相邻信道重叠，从 **1 / 6 / 11** 中选择估计干扰较少的信道；运行期间保持固定，不扫描或切换信道。扫描在热点与蓝牙启动之前进行，会增加少量开机时间；它估计周围信号，并不测量真实业务延迟。

网页资源按内容生成 ETag，浏览器每次打开时向 ESP32 校验；内容未变时返回 304，复用本地缓存，固件更新后自动下载变化的资源。热点登录检测的重定向仍禁止缓存。

HTTP 页面下载、WebSocket 收发、输入与 UART 处理分为独立任务。控制状态及串口发送由同一把锁保护，任何网络发送均在锁外执行；网络阻塞不占住蓝牙输入处理和输入释放计时。UART 回传通过有界队列交给 WebSocket 任务，队列满时暂停读取回传，不等待网络，也不覆盖已经排队的消息。排队回复记录网页连接代次，断线后复用连接编号不会收到上一个连接的回复。原有输入接管、450 ms 网页失联释放、100 ms 持续方向刷新和手柄反馈规则保持不变。

**是否弹出登录窗口由设备操作系统决定。** 本工程提供检测响应和登录页，不能强制系统弹窗；HTTPS 网站也不能由 DNS 直接替换。手柄数据来自 ESP32 蓝牙，网页不使用浏览器 Gamepad 或 Web Serial，因此不需要 HTTPS 证书。

## 手柄震动

Starport 的真实游戏事件经 FPGA UART 回传，ESP32 通过 Xbox BLE 输出报告驱动两个主电机。当前由蓝牙手柄控制游戏时自动生效，无需打开网页。

| 事件 | 强电机 / 弱电机 | 时长 |
| --- | --- | --- |
| 开始、升级确认、暂停 / 恢复、结算后重开 | 0% / 20% | 40 ms |
| 冲刺实际发动 | 15% / 45% | 80 ms |
| 爆发实际发动 | 55% / 65% | 160 ms |
| 实际受伤 | 65% / 35% | 180 ms |
| 失败结算 | 75% / 35% | 300 ms |
| 胜利结算 | 40% / 65% | 400 ms |

技能冷却中、无敌未受伤、重复绘制和命中停顿不会额外触发震动。同一步多个事件按失败、胜利、受伤、爆发、冲刺、确认的顺序选择反馈。停止控制、切换应用或网页接管时发送停止；蓝牙断线后丢弃旧请求，重连不会补播。每条报告都带有限时长且不重复，最长 400 ms。

FPGA 回传 `HAP <事件位掩码>\r\n`，1/2/4/8/16/32 分别为确认、冲刺、爆发、受伤、失败、胜利，0 为停止。ESP32 只接受 0～63 的完整数字；蓝牙写入在专用任务中执行，不阻塞网页和 UART 主循环。USB 日志中的 `rumble_ready=1` 表示发现并初始化了输出通道，`Xbox rumble sent` 表示 BLE 写入成功，实际震感仍以手柄体验为准。

HID 使用 Report Reference ID 3 / Output，8 字节载荷和 10 ms 时长单位依据 [Xbox HID 报告构造库](https://github.com/asukiaaa/arduino-XboxSeriesXHIDReportBuilder/blob/main/src/XboxSeriesXHIDReportBuilder_asukiaaa.hpp)。只向此报告写入，不向其他可写特征广播。

## 操作对应

| 操作 | 基础 Demo | Starport |
| --- | --- | --- |
| 左摇杆 / 十字键 | 十字键快捷调参 | 八方向移动 |
| LB / RB | 窗口数 ±8，主精灵 / 色块数 ±64 | 未使用 |
| 十字键左 / 右 | 叠层数或星河最大尺寸 | 移动 |
| 十字键上 | 下一场景 | 移动 |
| 十字键下 | 星河展开 / 集中 | 移动 |
| A / B | 未使用 | 开始、确认 / 返回 |
| X / Y | 未使用 | 爆发冲击波 / 冲刺 |
| Menu | 暂停 / 恢复 | 暂停 / 恢复 |
| View | 恢复默认 | 重新开始 |
| Share（分享键，短按） | 切换到 Starport | 切换到基础 Demo |

Share 每次按下只切换一次，按住不重复切换。使用与网页相同的模式切换流程；从 Demo 切回 Starport 会回到标题页。

每个控制包通过同一条 UART 顺序发送。ESP32 沿用 FPGA 的 `AA 55 / 56 / 57 / 72 / 73` 控制协议和 CRC8；接收 `APP` 模式确认、`BLT` 运行数据及错误行。网页中“已发送”表示 ESP32 已写入 UART，是否执行以 FPGA 回传和 HDMI 画面为准。

多个网页显示同一个 ESP32 状态，修改会同步到其他已连接页面。网页控件修改不自动保存到掉电存储，重启恢复默认参数。

游戏指令共用 FPGA 的一个执行入口：ESP32 同时只转发一条待确认指令，其他页面此时提交会立即收到“正在等待板端确认”，可以稍后再试。ESP32 分配串口流水号，将执行结果只送回原页面并恢复其请求编号；页面断线或串口回包迟到不会被其他页面误认为成功。切换应用时，压力演示人数与 FPGA 一同清零。

手柄预览与参数、统计分开发送：手柄状态发生变化时，最高按 **50Hz（20ms）** 推送精简状态；参数和统计保持 **10Hz（100ms）** 周期更新。新打开的网页立即收到当前参数和手柄状态。网页按浏览器绘制帧处理最新的手柄消息，只修改变化的按钮、摇杆和扳机，不因手柄运动重刷其他控件。更新固件后需刷新网页，加载配套脚本。

手柄图显示左右摇杆、摇杆按下、肩键、模拟扳机、Xbox 和 Share 等 18 个按钮状态。玻璃动画使用新版控制台的同一实现，在两次蓝牙消息之间继续完成回弹；折射贴图最高按 30Hz 更新。右摇杆和 Xbox 键用于状态预览，Share 键按上表切换应用。

## 配置与源码

`include/config.h` 定义热点名称及 GPIO4 / GPIO5。也可新建不纳入版本管理的 `include/local_config.h` 覆盖这些宏：

```cpp
#define TI60_AP_SSID "Ti60-Controller"
#define TI60_AP_CHANNEL 0 // 0 开机自动选择；也可明确固定为 1、6 或 11
#define TI60_UART_TX 4
#define TI60_UART_RX 5
```

| 文件 | 职责 |
| --- | --- |
| `src/main.cpp` | 热点、DNS、HTTP、WebSocket、UART 与任务调度 |
| `include/network_outbox.h` | 有界网络消息队列与网页连接代次 |
| `include/http_cache.h` | 网页资源缓存校验 |
| `include/wifi_channel.h` | 启动时的信道干扰估计 |
| `src/xbox_ble.cpp` | Xbox Series BLE 扫描、配对、输入订阅及震动输出 |
| `include/haptics.h` | 事件回包解析、反馈力度和有限时长的 HID 报告 |
| `include/control.h` | 控制协议、摇杆处理、按键边沿及场景快捷操作 |
| `include/command_router.h` | 多网页共享指令入口、编号分配与结果归属 |
| `web/` | 独立网页及全部资源 |
| `scripts/embed_web.py` | 构建前压缩并嵌入网页资源 |
| `scripts/check_host.py` | 对照网页编码和当前 FPGA 解析器的电脑端检查 |

## 验证状态

2026-10-23 稳定性与速度优化：输入 / UART、WebSocket、HTTP 分任务处理；加入资源内容 ETag 与 304 校验，热点改为 20 MHz 并在启动时选择信道。现有 136 组网页配置、5 组游戏指令、输入接管与超时、多网页回复归属、震动协议检查通过；新增缓存、信道选择、有界队列和连接代次检查，以及实际 `main.cpp` 的阻塞网络专项检查通过。PlatformIO 编译成功，静态 RAM 53,648 B、Flash 1,348,585 B；静态 RAM 不包含任务栈及 Wi-Fi / BLE 运行时分配。`control.h`、`command_router.h`、`xbox_ble.cpp` 和 `platformio.ini` 与修改前逐字节一致。本轮未烧录，未做实机无线速度或断连率测量。记录见相邻 `work/wifi_opt_20261023/summary.json`。

2026-10-22 震动反馈版：35 步真实游戏事件检查、64 组事件掩码和 12 组无效回包检查通过；完整游戏回归 55/56 通过，分数字形检查使用修改前核心也复现相同失败。ESP32 固件已通过 COM22 烧录并校验，FPGA 只更新应用区，位流与资源保持备份中的原值，三段独立读回一致。官方旧命令行 Flash 驱动的状态处理超时由调用同版本默认新版驱动完成解决，厂商库未修改。本轮未进行物理断电冷启动验收。记录见 `Engine/results/2026-10-22/haptics/summary.json`。

2026-10-22 连接即用输入版：已加入键盘与手机横屏触控，自动在网页 / BLE 新操作之间接管，移除手动启用。必要的输入状态检查及浏览器交互检查通过，固件已通过 COM22 烧录并校验；FPGA 配套应用已更新及读回校验。没有把浏览器预览写成手机多指或 Xbox 到 HDMI 实机验收。记录见 `Engine/results/2026-10-22/starport_input/summary.json`。

2026-10-22 全面审查修复了多网页指令竞争与回包错认、切换模式后敌人数显示残留，以及 NimBLE 扫描回调提前释放广播对象。主机检查覆盖 136 组配置、5 组网页指令及其实际 FPGA 解析，多客户端同编号、断线后连接编号复用、迟到回复和计时回绕；实际 Xbox 解析库与当前输入回调的 42 项检查通过。BLE 生命周期证据直接编译当前依赖的停止与清理函数，属于主机复现。游戏指令区同步了重复状态更新优化，5000 次相同可用状态通知从 35000 次按钮属性写入、5000 次忙碌属性写入降为 0，不改变按钮功能；这不是实机帧率测量。完整证据见相邻 `work/audit_20261022/esp32/`；本次未烧录或完成无线到 HDMI 的物理验证。

2026-10-22 Starport 指令版新增全选择式“游戏指令”区，刷怪、无敌、武器、升级／进化和 Boss 控制均无需手输。网页发送带编号的 `AA 58` 数据包，ESP32 校验后原样转发，执行结果来自 FPGA。已通过 5 组新增网页指令的实际 C 解析与转发检查、损坏包拒绝，以及原 136 组配置检查；已编译并内嵌 16 项网页资源。本次 ESP32 固件尚未烧录，新增指令已在加速板通过直连 UART 验证。记录见 `Engine/results/2026-10-22/starport_console/summary.json`。

2026-10-22 当前五场景版已通过 136 组配置检查并编译，内嵌 14 项网页资源，内容已与当前源码逐项核对。山湖包含移动日月和更细的昼夜过渡，粒子压力保留默认 16,384 个、上限 32,768 个的整屏连续运动。加速板的通用透明混合核心及最终固件已写入 Flash，完整读回通过，山湖完整昼夜周期稳定段为 60 FPS；ESP32 本次只编译未烧录，软件板也未加载。当前数据见相邻 Engine 的 `docs/landscape_opt_20261022.md` 与 `results/2026-10-22/landscape_opt/summary.json`。

以下为前一版本记录。

2026-10-22 四场景版已通过 134 组网页配置与 FPGA 实际解析、四场景快捷切换、模式确认、断开释放、脚本、DOM 和资源检查。三个新缩略图来自生产 C 渲染，多窗口缩略图保留。配套加速板和 CPU 板固件已编译，加速板应用已写入 Flash 并通过完整读回及四场景短切换检查；ESP32 本次未连接 USB，尚未烧录四场景版。具体实现与产物记录见相邻 Engine 的 `docs/four_scenes_20261022.md` 和 `results/2026-10-22/four_scenes/flash_summary.json`。

以下为 2026-10-21 旧版的历史记录。

2026-10-21 已通过 PlatformIO 编译并生成无密码热点固件，静态 RAM 53,196 B，Flash 1,073,317 B。静态 RAM 数字不包含运行时 Wi-Fi / BLE 内存。

电脑端检查通过 135 组网页配置编码与 FPGA 实际解析、手柄短按和释放、暂停单次触发、摇杆回中、模式确认前阻止输入、蓝牙断开释放及五个场景快捷切换。网页脚本语法、DOM 引用及本地资源完整性检查通过。

三个网页实例的 DOM 模拟检查通过：共处理 150 条变化的手柄消息；重复状态没有重写表单和按钮，未提交参数保留，同一绘制帧内的多条手柄消息仅绘制最新状态。已检查四轴、模拟扳机、新增按钮与断线清空的显示数据；模拟中玻璃绘制函数被替代，未测量实际渲染性能。浏览器已检查新版脚本初始化、数字步进、玻璃下拉菜单及场景联动，无脚本错误。该检查不等于三台无线设备的实机性能验收。

复查命令如下，需 Node.js、GCC / G++；此专项检查需将当前 `Engine/` 放在本工程旁，用其实际 C 解析器验证。它不参与 ESP32 固件构建：

```powershell
python scripts/check_host.py
python scripts/check_runtime.py
```

`check_runtime.py` 在电脑上编译实际 `src/main.cpp`，使用真实 ArduinoJson 与生成的资源表，只替换硬件和网络 I/O。专项检查覆盖 HTTP 200 / 304、旧资源更新、登录页重定向、热点启动配置，以及网络发送阻塞时的输入转发、450 ms 释放、持续方向刷新和震动事件。该检查不代表实机无线延迟测量。

**此前版本的实板记录：** 已烧录 ESP32-S3，写入校验通过。USB 启动日志已确认热点启动，以及当时的 UART 配置 TX GPIO40、RX GPIO39、115200 8N1。Xbox Series 的蓝牙连接、加密绑定和 HID 输入订阅已由实板日志确认成功，并已收到有效的 16 字节手柄输入报告；使用者确认配对恢复正常。蓝牙地址在扫描与连接任务之间使用原生 `ble_addr_t` 传递，保留其字节顺序和地址类型。

2026-10-23 按实际接线图将 ESP32 UART 改为 **TX GPIO4、RX GPIO5**。PlatformIO 编译通过，COM22 烧录及写入校验通过；实板启动日志确认 `FPGA UART: TX GPIO4, RX GPIO5, 115200 8N1`，热点正常启动。记录见相邻 `work/esp32-uart-4-5-20261023-130651/`。

完整按键操作、无线与蓝牙并发操作、GPIO4 / GPIO5 到 FPGA 的实际通信、各设备的自动弹窗、真实回传和 HDMI 控制效果仍需现场验证。本次仅完成编译、烧录校验和启动配置确认。

## 参考

- [SuperMini 厂商资料](https://wiki.nologo.tech/product/esp32/esp32s3/esp32s3supermini/esp32S3SuperMini.html)
- [PlatformIO Espressif32 平台](https://github.com/platformio/platform-espressif32)
- [NimBLE-Arduino](https://github.com/h2zero/NimBLE-Arduino)
- [Xbox 通知解析库](https://github.com/asukiaaa/arduino-XboxControllerNotificationParser)

各依赖的许可证随 PlatformIO 下载的库保留。网页及 Ti60 控制协议取自配套 Engine 控制台，ESP32 工程单独维护其无线连接逻辑。

Starport 正常游戏按自身规则生成敌人，切换到游戏不会自动启用压力演示。网页压力演示人数为 1–96，0 关闭。
