# 显示扫描与帧所有权

日期：2026-09-21。已完成RGB565扫描、双缓冲换帧、显示APB寄存器与C驱动。扫描器内部保持单时钟；正式系统已将显示迁移到独立像素域，通过握手与CPU/DDR通信，并输出TMDS并行字，见[独立像素时钟与TMDS](display_clock_hdmi.md)。物理DDR和HDMI高速IO仍待板级验收。

后续已将CPU显示仿真迁移到正式`graphics_soc`内核，并完成原厂DDR控制器的RTL连接和系统综合；启动/复位及最新结果见[系统集成](system_integration.md)。下文保留显示模块初次验证记录，物理DDR功能仍未实测。

## 当前接口

`rtl/display/frame_scanout.v`保存两个固定图面的地址和行跨度。`configure`只允许在复位后、尚未启用时脉冲一次；初始前台固定为buffer0，调用方须先准备好完整图像。两个基址及stride必须按16字节对齐，stride不能小于每行有效字节数，图面不得重叠或超出256MiB地址空间。非法或运行中重新配置只产生`config_error`，不改变活动配置。宽度按8像素对齐；当前目标配置是1280×720和640×480。

渲染与发布按以下顺序执行：

1. `back_available=1`时取得`back_base`。将Engine的目标图面和写入授权窗口设到该后台，提交本帧全部绘图命令。
2. 等待最后一条命令完成，核对累计ERROR_RESULT=0并完成系统所需的内存可见性操作。
3. 以`publish_token`提供最后完成令牌，以`publish_frame_id`提供帧号，保持`publish_valid`直到`publish_ready`握手。模块会核对Engine导出的`render_busy/render_completed/render_result`（render_result为当前帧首个错误），忙、错误、未完成或已经发布过的令牌不能握手。
4. 发布后后台被冻结，`back_available=0`。调用方不得继续绘制；下一次`release_event`之后，`back_base`才指向已回收的旧前台。

显示使用一个待呈现槽；Engine现有8项命令队列，发布仍等待整帧最后令牌和累计成功结果。`publish_ready`为0时不能把描述符当成已接收。一次绘制令牌只能发布一次；系统复位后旧令牌失效。场景源槽由`engine_scene_reclaim`在最后读取、预取和写响应均结束后回收，见[场景流水线](scene_pipeline.md)；这不等于已经呈现。

**窗口与所有权配对仍由提交方负责**：必须用当前`back_base`绘制，不能仅提交一个来自其他绘图任务的完成令牌。显示模块不拦截Engine的APB写窗口配置，也不自动执行CPU缓存维护。C驱动的`display_acquire_back`会取得后台描述、设置Engine写窗口并清除上帧累计错误；CPU联合测试检查了所有Engine写地址均位于空闲后台。

## CPU寄存器与驱动

`graphics_apb_decode.v`把Sapphire的64KiB外设窗口划分为两个4KiB区域：偏移0x0000给Engine，偏移0x1000给`display_apb.v`，其余地址返回APB错误。当前仿真中Engine基址为0xf8100000，显示基址为0xf8101000。绘图接口现为版本4，独立的显示接口从版本1开始。

显示寄存器由`spec/display.json`定义，与Engine一起通过`generate_interface.py`生成C/RTL常量。以下偏移相对显示基址，全部32位、4字节对齐：

| 偏移 | 名称 | 访问与含义 |
|---|---|---|
| 0x00 / 0x04 | ID / VERSION | R，0x44535031 / 0x00020000 |
| 0x08 | STATUS | R，位定义见下文 |
| 0x0C / 0x10 | WIDTH / HEIGHT | R，综合参数决定的有效尺寸 |
| 0x14 / 0x18 / 0x1C | BUFFER0 / BUFFER1 / STRIDE | RW，只能在尚未启用且没有配置等待时写入 |
| 0x20 / 0x24 | INITIAL_FRAME_ID / CONFIGURE | 初始帧号RW；CONFIGURE写1原子提交配置 |
| 0x28 / 0x2C | BACK_BASE / BACK_LIMIT | R，当前后台基址及有效图面排他末地址 |
| 0x30 / 0x34 / 0x38 | PUBLISH_TOKEN / PUBLISH_FRAME_ID / PUBLISH | 前两项是影子参数；PUBLISH写1原子发布 |
| 0x3C | ACCEPTED_FRAME_ID | R，显示接纳的前台帧号 |
| 0x40 / 0x44 | PRESENTED_FRAME_ID / PRESENTED_TOKEN | R，首次有效呈现所对应的帧号和绘图完成令牌 |
| 0x48 / 0x4C | ACCEPTED_TIME_LO / HI | R，接纳时64位clk周期计数 |
| 0x50 / 0x54 | PRESENTED_TIME_LO / HI | R，本次发布后首次有效呈现的64位clk周期计数 |
| 0x58 / 0x5C / 0x60 | REPEAT_FRAMES / UNDERFLOW_FRAMES / READ_ERRORS | R，扫描统计 |
| 0x64 | LAST_PUBLISH_TOKEN | R，最近一次成功发布的令牌 |
| 0x68 | CLOCK_HZ | R，时间戳计数频率；正式720p系统为74250000 |

STATUS：bit0已启用，bit1后台可取得，bit2当前影子令牌可发布，bit3配置处理中，bit4配置失败，bit5存在有效呈现记录，bit6已发布且等待安全接纳。

CONFIGURE握手后应轮询配置状态。几何配置失败由CONFIG_ERROR报告，可修改后重试；成功启用后配置冻结，修改配置或再次启动会返回PSLVERROR。未知地址、非对齐访问、写只读寄存器、门铃值不为1同样被拒绝。

PUBLISH在令牌错误、重复令牌、渲染忙/失败或已有待接纳帧时立即返回PSLVERROR，不改变已发布状态。合法令牌若遇消隐排空，通过PREADY等待到扫描器接收，解决“CPU先读可用状态、写门铃时恰逢消隐”的时间差。该等待依赖在途DDR读取最终结束；当前没有硬件超时。

`software/drivers/display.c`提供以下流程，调用方必须检查各返回值：

1. 准备好初始buffer0并完成平台缓存同步，调用`display_configure`，再用`display_config_poll`确认启用。
2. 用`display_acquire_back`取得`engine_surface_t`并设置绘图写窗口，调用原Engine绘图接口。
3. 等待绘图RESULT=0并完成内存可见性要求，再调用`display_publish`提交令牌和帧号。
4. 用`display_poll`等待同一令牌的首次有效呈现，读取帧号及两个时间，然后才能开始下一次发布。

配置/取得/发布函数返回0表示成功，-1表示忙，-2表示参数或状态错误，配置时-3表示设备标识/版本不符。两个轮询函数返回1表示完成、0表示等待、负数表示错误。`display_poll`发现下溢或读错误时返回-2，不把错误当成等待。

接口要求单一提交者：读取上一帧结果期间不得发布下一帧，也不跨复位使用令牌。APB包装层只锁存每次发布后的首次呈现，重复扫描不会更新这个时间，因此在上述调用顺序下可稳定读取64位时间的两个32位字。底层扫描器的逐帧事件仍保留用于统计。

## 换帧与旧读取

垂直消隐起点只锁定当时已经发布的帧。此后到来的发布请求留到下一次消隐边界；没有新帧时重新扫描同一个完整前台。

进入消隐后停止发出新的显示读取。已经拉高的AR不能撤销；已接收的读事务必须等到RLAST握手。只有显示DMA空闲且仍处于垂直消隐时，才清空两个行缓冲的有效标志并切换前台。旧行数据留在RAM中，但无有效标志，不能参与新帧输出。此时产生`release_event`，随后从新前台重新预取。

如果旧读事务拖过整个消隐期，换帧继续等待下一个消隐期，绝不在可见区切地址。任何复位都必须同时覆盖Engine、互连、扫描器与内存接口，不能单独取消在途显示读。

## 扫描和仲裁

`video_timing.v`用同步`pixel_ce`推进坐标。`frame_scanout.v`将128位读拍保存到两个交替使用的行缓冲：一行供显示，另一行预取；整行读取完成后才发布其有效标志。每次读突发最多16拍，在行尾和4KiB边界拆分，不读取行尾填充字节。RGB565输出按位复制扩展成RGB888，像素、DE和同步信号经过同一输出级并在使能之间保持。

共享互连的读端口数已参数化，显示配置使用三路：0为CPU、1为Engine、2为显示。两路写端口仍为CPU和Engine。读事务按轮询分配，直到RLAST完成后才切换归属；显示没有永久最高优先级。原两读配置通过显式READ_PORTS=2保留用于独立模块验证，系统默认值为3。

| 模式 | 水平：有效/前肩/同步/后肩 | 垂直：有效/前肩/同步/后肩 | 同步极性 | 每秒60帧所需像素速率 |
|---|---|---|---|---|
| 1280×720 | 1280/110/40/220 | 720/5/5/20 | 正/正 | 74.25MHz |
| 640×480 | 640/16/96/48 | 480/10/2/33 | 负/负 | 25.2MHz |

模块默认720p参数；VGA需按表覆盖参数。仿真中的使能只验证扫描逻辑，尚未生成实际像素时钟。所有控制、渲染状态、AXI与pixel_ce必须属于同一个clk域；当前接口不能直接接入独立的视频PLL时钟。

首次缺少有效行数据时，`underflow_frames`加一，本帧剩余输出置黑并停止新读取；下一消隐期清空状态并重新取帧。RRESP、RID或RLAST错误会排空当前读事务，增加`read_errors`并使本帧失效。读错误单独计数，不重复计为下溢。错误计数不能被重复帧统计掩盖。

## 帧号和时间

| 信号 | 定义 |
|---|---|
| `front_frame_id`、`accepted_time` | 在安全消隐期完成地址切换时，记录接纳的帧号及64位clk周期计数 |
| `presented_event`、`presented_frame_id`、`presented_time` | 有效首像素(0,0)输出时的事件、帧号及同一clk周期计数 |
| `repeat_frames` | 已经输出过首像素的同一前台再次开始有效扫描的次数 |
| `release_event` | 旧显示读取已结束且行有效标志已清空，旧前台可以作为后台使用 |

这些事件区分“可写后台”“渲染完成”“显示接纳”和“首像素输出”。首像素事件并不能证明本帧后续没有下溢，必须同时检查错误计数。逻辑帧号由调用方关联到publish_frame_id；游戏逻辑时间、提交/执行起止时间、复位计数和跨时钟关联尚未完整实现，因此T016/T031不能整项勾选。

## 扫描模块验证

`python -X utf8 scripts/simulate_display.py`完成两个完整分辨率的时序计数检查，再运行256×4图面的联合仿真。联合测试由APB测试台提交真实Engine命令，CPU端口使用持续缓存行读取流量模型，并未重新执行Sapphire CPU软件。

覆盖：非法重叠缓冲配置、行跨度、跨4KiB、多突发行、RGB色序、三路读竞争、渲染未完成不得发布、旧令牌拒绝、已发布后台冻结、没有新帧时重复扫描、旧显示读跨消隐时延后释放、读错误处理与联动复位。

```text
TIMING_PASS mode=640x480 pixels=307200 total=420000
TIMING_PASS mode=1280x720 pixels=921600 total=1237500
DISPLAY_PASS pixels=5632 frame_starts=6 cpu_reads=11616 engine_reads=1024
display_reads=722 three_requests=6 underflow_frames=1 read_errors=1
```

正常竞争阶段没有下溢或读错误；最后各一个错误来自刻意暂停旧显示读、注入RRESP错误。测试逐个核对有效输出像素，并检查前台只能在消隐、DMA空闲且行有效标志清空时变化。由于修改了读仲裁，同时运行原121项互连检查，结果通过。未重跑不受影响的Alpha穷举、素材转换或整套CPU软件验证。

Efinity 2026.1、Ti60F225/I3单模块map结果：

| 模块 | LUT4 | FF | ADD | DSP48 | RAM10 | 告警 |
|---|---:|---:|---:|---:|---:|---|
| frame_scanout，默认720p | 786 | 694 | 315 | 2 | 7 | 0 |
| axi_ddr_shared，三路读 | 712 | 215 | 92 | 0 | 0 | 10条局部信号移除提示 |

最初发现的索引隐式截断已改为有范围依据的显式位宽，相关仿真与综合复跑通过。综合确认行缓冲映射到了片内RAM；这不代表已经通过板级时序。

日志、摘要和波形集中保留在`build/display_simulation/`，互连检查在`build/shared_axi/`，综合报告在`build/display_synthesis/`和`build/shared_axi_synthesis/`。仿真摘要记录输入源码和波形SHA-256。

```powershell
python -X utf8 scripts/simulate_display.py
python -X utf8 scripts/simulate_shared_axi.py
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1 --top frame_scanout
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1 --top axi_ddr_shared
```

## CPU显示控制验证

新增`soc_display_smoke`程序使用原厂BSP、RV32IM编译选项和真实Sapphire RTL模型。CPU先准备蓝色初始前台，然后取得另一缓冲并由Engine填充绿色，发布并等待呈现；接着取得回收的旧前台，将红色渐变素材复制进去，再次发布和等待。程序检查后台地址交替、帧号、令牌与时间顺序，并拒绝重复发布。测试台独立核对每个显示像素和两个图面的行尾保护字节。

```text
SOC_DISPLAY_PASS cycles=224896 publishes=2 pixels=26624 frames=1/2/23
engine_reads=1024 display_reads=3408 cpu_reads=240
DISPLAY_APB_PASS checks=33 wait_cycles=20
```

`frames=1/2/23`分别为初始帧、绿色帧和红色渐变帧的完整扫描次数，包含等待CPU和UART期间的重复扫描，不是帧率结果。CPU串口输出`SOC_DISPLAY_PASS`，全程没有显示下溢或读错误。

33次APB访问检查覆盖区域解码、非对齐/非法访问、配置失败后重试、启用后配置冻结、错误/忙/重复令牌拒绝、已发布后台冻结、合法发布等待，以及重复扫描期间首次呈现时间保持。测试刻意让旧显示读阻塞消隐排空，观察到20个APB等待周期后正常完成。

新增CPU程序和两项仿真均通过，编译/仿真零错误、零告警。显示APB包装层连同默认720p扫描器的Efinity map通过：1263 LUT4、1056 FF、347 ADD、4 DSP48、7 RAM10，零告警。绘图算术、原扫描时序和共享仲裁逻辑本轮未改，没有重复运行那些独立回归。

```powershell
python -X utf8 scripts/generate_interface.py --check
$riscvCompiler = 'C:/MounRiver/MounRiver_Studio2/resources/app/resources/win32/components/WCH/Toolchain/RISC-V Embedded GCC12/bin/riscv-wch-elf-gcc.exe'
python -X utf8 scripts/build_platform_software.py --cc $riscvCompiler --app soc_display_smoke
python -X utf8 scripts/simulate_soc.py --app soc_display_smoke
python -X utf8 scripts/simulate_display_apb.py
python -X utf8 scripts/synthesize.py --efinity E:/Efinity/2026.1 --top display_apb
```

固件保存在`build/platform_software/soc_display_smoke/`，CPU联合日志/摘要/波形在`build/soc_display_simulation/`，寄存器检查在`build/display_apb/`，综合报告在`build/display_apb_synthesis/`。原绘图程序仍通过`simulate_soc.py`的默认入口运行，各自保留输出目录。

后续已完成正式系统RTL顶层、DDR控制器连接、独立像素域与TMDS编码，详见[独立像素时钟与TMDS](display_clock_hdmi.md)。完整720p图面在实际DDR争用下的带宽、HDMI高速IO、实板缓存同步和60FPS仍未验证，因此M3整体尚未验收。
