# 主界面入口替换（2026-10-26）

- 原“竞技场 与玩家PK”改为“车辆改装中心”，使用原宋体、19号、黄色 #FFFF00。
- 原“VIP 会员专区”改为“绝境轮回”，使用原中文宋体、16号、橙色 #FF9900。
- 直接修改 swf/newui1130.swf 中的文字定义 841、844；未添加文字遮罩。缺失汉字通过 Windows 宋体补入原嵌入字体。
- 新入口键 vehicleWorkshop / desperationCycle，分别打开独立占位面板，含标题、筹备提示与返回按钮；尚无养成、购买、消耗、奖励或战斗行为。
- MainUI 提供 showVehicleWorkshop / showDesperationCycle / hideFuturePanels，后续可替换具体界面实现。
- UIGroup 的 arena/main_arena/vip 旧键转接新接口；旧 newArenaUI.showBox、ArenaUI.startLocalChallenge、VipUI.fleshData/barClick/goodsClick 停用；旧会员界面停止逐帧轮询。个人信息栏旧竞技场按钮与排名文字隐藏。
- 旧类、资源、存档字段保留兼容，未将原会员逻辑或竞技场规则移植到新系统，未改用户存档与战斗数值。竞技场关卡及服务端兼容代码仍保留，本次删除的是可进入的旧专区和挑战入口。

备份：backups/navigation-reset-before-20261026。
文字补丁可复现工具及输入：config/build/resource-overrides/navigation-reset/。

验证结果待构建后补充；编译成功不能代替 Flash 实际启动验证。

补充：排行榜旧玩家 PK 回调、竞技场旧回调及会员确认购买/轮询回调也已停用。

验证收尾（2026-10-27）：根目录构建完成，163 个显式脚本补丁、8 项 BinaryData、177 项资源；最终 game.swf SHA256：28bfd19e8c80faa849846251f0c0f03a196dacbf306f214da35bfda95a9519be。最终导出 8 个关键类，18 项入口/资源核验通过；原生 UI 资源导出图片已查看，两个新文字显示正常。普通与调试游戏启动前检查、修改器启动前检查通过；游戏和修改器服务端冒烟检查返回通过。检查过程中遇到 Get-CimInstance 访问被拒，测试服务已通过正常本地关闭接口收尾。Flash 操控工具无法操作打开对话框，实际游戏启动和新页面点击/返回仍待玩家手动验收，不能视为已通过。

