# 超合金 Flash 大修版 · 开发对照工程

这是从当前本地 Flash 开发工程整理的独立副本，整理日期为2026-12-17。用于继续维护 Flash 版本，以及为 Godot 迁移提供源码、资源和 UI 行为对照。不是原版未修改工程，也不是玩家发行包。

## 从这里开始

- `decompiled/`：现有 ActionScript 逻辑及嵌入 XML；当前修改已保留。
- `swf/`：游戏资源与不可变构建基线。UI 的矢量元件、字体、动画、元件注册点仍可能嵌在这些 SWF 中。
- `config/build/`：显式源码补丁、BinaryData 补丁、资源校验与覆盖资源。
- `assets/`：新增 UI、物品、武器图片和声音等。
- `server/`、`launcher/`：Go 本地服务和启动器源码，包含现有测试。
- `tools/`：当前构建所需 FFDec、播放器与音频组件；保留第三方许可文件。
- `reference/current-flash/game.swf`：整理时当前已构建客户端快照，只用于对照，不作为构建输入。
- `docs/FLASH_REFERENCE.md`：给 Godot 开发者的对照说明。
- `docs/CLEAN_EXPORT.md`：整理范围与验证结果。

## 构建与运行

Windows 环境需要 Go（版本要求见 `server/go.mod`，当前为1.26）、Java 17或兼容环境，并将 `go`、`java` 加入 PATH。需要联网下载 Go 模块；如果默认代理无法访问，可自行配置可访问的 GOPROXY。PowerShell、curl、certutil 使用 Windows 自带版本。

1. 双击根目录 `构建.bat`，生成 `build/`。
2. 双击 `启动游戏-flashplayer_sa.bat`；调试使用对应 `_debug` 入口。
3. 关卡查询可使用 `查询关卡.bat`（需要 Python）。

构建仍通过“基线 SWF + 显式 AS 补丁 + BinaryData 补丁”完成。不要把所有反编译类一次性重新编译；FFDec 已知会改变部分复杂控制流。修改源码后需同步补丁清单，并阅读 `AGENTS.md` 和 `docs/build/BUILD_SOURCE_OF_TRUTH.md`。

FFDec 现在位于工程内 `tools/packaging/ffdec/`，无需同级外部目录。默认音乐随工程提供；可选外置推荐曲库通过环境变量 `SUPERALLOY_BGM_SOURCE` 指定，不再自动扫描其他工程目录。Go 缓存和 FFDec 配置沿用现有脚本，在仓库上一级生成；不要提交这些目录。

重新生成新增武器资源属于可选美术工作流，需要 Python、Pillow、psd-tools、FFmpeg以及对应原始素材，不是日常完整构建的前置步骤。部分历史美术辅助脚本仍记载原作者素材路径，使用前需按本机路径调整。

## 整理原则

保留当前开发功能、测试商品、开发者测试关卡和游戏规则。排除个人存档、日志、缓存、历史备份、旧发布包、修改器页面和入口、冗余历史装包脚本。为了避免影响游戏及现有测试，服务端内部编辑/调试兼容代码保留；此工程没有进行发布安全加固。

`build/` 不入库。没有附带服务端或启动器的预编译产物。既有历史说明保存在 `docs/UPSTREAM_README.md`，其中旧版本号、入口和路径不一定适用于本副本，以本页及 CLEAN_EXPORT 为准。

原游戏及第三方组件权利归各自权利人所有。此工程用于学习、保存及非商业开发对照；未因本次整理新增开源授权。
