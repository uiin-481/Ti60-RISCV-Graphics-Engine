# 厂商依赖

来自项目上级目录的 Ti60F225_DemoBoard_v4 资料包，经此前板级源工程导入。
soc_ddr 包含 Sapphire CPU 综合网表和 DDR 控制器，hdmi 包含 TMDS 编码模块。
保留厂商声明；本目录不是自行开发的RTL。文件哈希见 manifest.json。

根目录四个 EfxSapphireSoc*.bin 是 CPU 网表按相对文件名加载的原厂启动ROM，
属于工程输入，不是本项目的游戏固件或构建输出。保留其文件名与位置以满足网表引用。
完整系统仿真仍使用官方资料包中的 CPU 仿真模型与BSP，不能使用综合网表替换。
