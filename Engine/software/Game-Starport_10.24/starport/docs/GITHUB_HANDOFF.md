# GitHub 上传与队友协作

## 推荐组织方式

ZIP 内的 `starport/` 就是仓库根目录（包含 `CMakeLists.txt`），建议把该目录内的文件放到 GitHub 仓库根目录，而不是再套一层 `starport/`。

### 初始化并推送（已在本地安装 Git，并且 GitHub 上建了空仓库的情况下）

```sh
cd starport
git init
git add .
git commit -m "Import Starport V8E portable C and runtime assets"
git branch -M main
git remote add origin https://github.com/OWNER/REPO.git
git push -u origin main
```

替换 `OWNER/REPO` 为你们的实际仓库地址；如果 GitHub 仓库已有历史提交，请先按团队分支方案处理，勿强推覆盖。GitHub 的 Web 上传也可以，建议一次只提交游戏的当前版本。

## 约定

- `main`：可构建、测试全绿的版本；开发分支 `fpga/bsp`、`fpga/bitblt`、`fpga/display`、`game/logic`。
- 新 PNG 变更应同时提交对应 `platform/pc/*.h` 和 `tools/rgb565_assets.sha256`；否则 Windows 快速编译可能失效。
- 不要提交 `build/`、`.vs/`、可执行程序、bitstream 大文件或私密 BSP SDK 二进制；板级工程另设专门路径并登记其版本。
- FPGA RTL 尚未实现，不要把设计草案寄存器地址当成硬件已存在的地址。
- 每个 PR 至少提供：变更范围、影响的游戏/硬件模块、CTest 结果、需要板上回归的场景、截图或 RGB565 dump（若涉及画面）。
- 任务第一批：BSP/RISC-V 复用 C11、显示双缓冲、BitBlt 命令硬件、资源打包到 Flash/DDR 与压力基准。

## 资源说明

资源 PNG 仍可编辑，平台 RGB565 C 头文件已经生成。三张大原画/源素材是现有测试及再生成脚本的输入，而非游戏实际运行时加载的 PNG。

## 发布前

- 确认 GitHub 开源/私有设置与所有代码、素材授权。仓库未附带未经确认的开源许可证。
- 先用 PC 版本证明业务逻辑正确，再验证目标 RISC-V 的逻辑与 FPGA 显示金样。
