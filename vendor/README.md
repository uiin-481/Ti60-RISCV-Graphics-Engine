# 厂商依赖

来自项目上级目录的 Ti60F225_DemoBoard_v4 资料包，经此前板级源工程导入。
`soc_ddr` 包含原始 Sapphire CPU 网表和 DDR 控制器，`hdmi` 包含 TMDS 编码模块。正式工程当前使用 `cpu/` 中配套生成并优化的 CPU，不再使用 `soc_ddr` 中的旧 CPU 网表。
保留厂商声明；本目录含有第三方 RTL。`manifest.json` 是 2026-09-23 首次导入时的文件哈希清单，不能当作当前 CPU 及四个启动 BIN 的完整性清单。当前 CPU 的生成方式见 [cpu/README.md](cpu/README.md)。

根目录四个 EfxSapphireSoc*.bin 是当前 CPU 网表按相对文件名加载的启动 RAM 数据，由 `generate_cpu.py` 配套生成，
属于工程输入，不是本项目的游戏固件或构建输出。保留其文件名与位置以满足网表引用。
完整系统仿真仍使用官方资料包中的 CPU 仿真模型与BSP，不能使用综合网表替换。
