# 厂商依赖

来自项目上级目录的 Ti60F225_DemoBoard_v4 资料包，经此前板级源工程导入。
`soc_ddr` 包含原始 Sapphire CPU 网表和 DDR 控制器，`hdmi` 包含 TMDS 编码模块。正式工程当前使用 `cpu/` 中配套生成并优化的 CPU，不再使用 `soc_ddr` 中的旧 CPU 网表。
保留厂商声明；本目录含有第三方 RTL。`manifest.json` 是 2026-09-23 首次导入时的文件哈希清单，不能当作当前 CPU 及四个启动 BIN 的完整性清单。当前 CPU 的生成方式见 [cpu/README.md](cpu/README.md)。

DDR FIFO 的宽度转换判空使用等价的直接指针比较：对于现有 2 的幂次宽度比，`(write - read * ratio) < ratio` 等价于 `write / ratio == read`。该改写删除判空路径上的减法链，读写时序、容量和握手不变；厂商版权声明保留。

正式工程的 DDR 时钟桥使用 `rtl/bus/lb2_axi_clk.v`，项目与工程生成器均只选择这一实现。
命令队列保存一组最多 16 拍的 Engine 写突发，避免原厂 256 项队列在写响应返回后仍积压大量命令、拖延显示读取；写数据和读返回队列保留 256 拍容量，命令顺序不变。
`soc_ddr/rtl/ddr3_controller/lb2_axi_clk.v` 仅作为原厂对照源，由 `simulate_ddr_bridge.py` 的延迟对照仿真使用。

根目录四个 EfxSapphireSoc*.bin 是当前 CPU 网表按相对文件名加载的启动 RAM 数据，由 `generate_cpu.py` 配套生成，
属于工程输入，不是本项目的游戏固件或构建输出。保留其文件名与位置以满足网表引用。
完整系统仿真仍使用官方资料包中的 CPU 仿真模型与BSP，不能使用综合网表替换。
