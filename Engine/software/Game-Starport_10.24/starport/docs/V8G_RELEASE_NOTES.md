# V8G 发布记录：手绘无限地板与六种设施

基于 V8F 无限地图（代码与玩法规则保持），本版改动：

1. **玩家选定的深蓝工业金属地板**：`assets/map/floor_tile_512.png`，真正接入游戏，不再使用 V8F 的小型程序绘制旧纹理。
2. **六种小型工业模块**：机库平台、能源设施、补给站、防御炮台、通道连接件、机械柱。已制作透明背景的 160×160 像素格图集，`SP_RENDER_KEY` 色键叠加。
3. **确定性分区随机**：每个 512×512 世界分区由 64 位坐标哈希生成，大约 25% 的分区出现一个随机固定设施；再次经过同一世界位置内容一致。
4. **保留原有玩法**：角色与枪械、无限地图移动、敌人、Boss、HUD、升级、Shift 闪现均没有改动。设施为美术装饰，不带碰撞。
5. **GitHub+FPGA**：独立的源 PNG、资源组合脚本、预编译 RGB565、C11 源码、Windows 一键发布、CMake/CTest 测试齐全。

运行时仍为游戏自身的 **640×480 RGB565**，不是 960×540。Windows 版由 GDI 放大显示；FPGA 适配需要额外连接显示驱动。Ti60F225I3 板级执行未测试。

## 验证

本次在 Linux Release 环境运行 CMake + CTest：**52/52 passed**。
已覆盖 RGB565 地板真实绘制、建筑透明色键、HUD 边界、坐标平移、远距离往返与资源一致性。
`docs/previews/V8G_RGB565_Map_Actual.png` 是实际 RGB565 C 软件渲染器画出的地图层，不是 Windows 完整游戏截屏，也未叠加角色或 HUD。

## Windows 用户

双击根目录的 `publish_starport.cmd`。在未修改自带 PNG 时，已内嵌的 RGB565 数据可以直接使用，不需要安装 Pillow；若修改原图，先运行对应的资源转换程序并更新哈希清单。

## 已有 GitHub 项目更新

如果仓库目前已有 V8F 内容：以 ZIP 内 `starport/` **内部文件**替换仓库原游戏目录（例如 `software/Game-Starport/`），并移除不再使用的老资源：

- `assets/map/floor_tile_128.png`
- `assets/map/facility_prefabs_4x128.png`

GitHub Desktop 将识别修改与删除，提交到自己的功能分支再发 Pull Request 更适合团队协作。
