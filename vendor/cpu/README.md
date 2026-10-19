# 当前 Sapphire CPU

正式整机引用本目录的 `EfxSapphireSoc.v`，综合使用 `source_efinity/`，ModelSim 使用 `source_modelsim/`。原厂文件中的声明保持完整。

在 Engine 根目录重新生成：

```powershell
python -X utf8 scripts/generate_cpu.py --efinity E:/Efinity/2026.1 --install
```

参数取自配套演示板的 `soc_config`，保留 CPU 配置，删除未接入的外部 DDR 主口和 AXI 外设口，本地 RAM 为 48 KiB，启用独立 CPU/外设时钟。频率和缓存配置读取 `board/ti60f225/board.json`，RAM 容量由 `spec/platform.json` 的 44 KiB 启动页后区域加 4 KiB 启动页得到。生成器、原始参数和启动 HEX 的哈希保存在 `build/soc_generator/generation.json`。

启动输入是 `board/ti60f225/boot_wait.hex`，对应同目录汇编源：CPU 在 `0xf9000050` 等待 JTAG 加载。应用仍由下载包加载到 DDR 的 `0x1000`；本地 RAM 的前 4 KiB 保留给启动/调试，之后的 44 KiB 由软件划分为 40 KiB 构表工作区与 4 KiB 栈，具体定义见 `software/include/platform.h`。

生成后向四个本地 RAM 声明添加 `syn_ramdecomp="area"` 映射属性，并保留原工程已验证的指令缓存末拍错误恢复修正；脚本逐字核对该模块与原工程一致。根目录四个 RAM 初始化 BIN、CPU 网表和工具专用 CPU 模块需一起使用。
