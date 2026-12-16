# 原版布局下的入口替换（2026-11-02）

保留原十入口导航、所有按钮位置尺寸、底板与图标。本轮仅更改文字及路由，未恢复此前退回的六按钮方案。

| 旧入口 | 新名称 | 目标 |
|---|---|---|
| 底部技能 | 改装 | 现有车辆改装中心vehicleWorkshop |
| 底部公会 | 副官 | lieutenantSystem筹备页 |
| 底部排行 | 图鉴 | itemCatalog筹备页 |
| 主页原车辆改装中心 | 未配置 | unconfigured筹备页 |

副官页预留配置与出战，图鉴页预留物品资料与获取途径；未实现副官出战或实际图鉴数据。筹备页均有返回主页按钮，切换页面时隐藏旧页面。百科、其他导航与高难绝境轮回保持原入口。

## 原文字素材处理

直接修改swf/newui1130.swf：以SymbolClass 932（UI.main.MainMenuUI）的依赖范围定位文字定义911、914、923，分别替换技能/公会/排行；841主页文字改未配置。保留原格式、字号、色值、bounds与文字位置，向原宋体Font227补充缺失字形。不做遮罩、不加叠字、不重建按钮、不拉长底板。其他页面同名文字定义不改。

工具源码位于config/build/resource-overrides/entry-routes/PatchEntryLabels.java，输入为backups/entry-routes-before-20261102/swf/newui1130.swf。输出为swf/newui1130.swf并更新config/build/current-resource-manifest.sha256。

## 路由与验证范围

MainMenuUI旧skill/aide/top命令分别改到新目标，_MainUI主页arena按钮改到unconfigured。UIGroup的main_arena/arena别名也指向未配置，只有vehicleWorkshop明确进入改装中心。MainUI新增独立筹备页缓存与显示接口，在hideFuturePanels中统一隐藏。未删除旧技能、公会和排行榜底层类，未修改战斗、存档、芯核装载。

修改前备份backups/entry-routes-before-20261102。第一次构建因server.exe占用失败，等待用户正常退出后继续。按约定不自动启动游戏或服务，最终显示与点击效果由用户手动确认。

用户确认退出后最终构建成功（168项脚本补丁）。从最终game.swf导出4个修改类，10项静态核验通过；build/swf/newui1130.swf与源资源逐字节一致。4处文字另经原生格式对比，确认仅文本变化，字号、色值、字体和bounds保留。game.swf SHA256：877889b3232472e78a6883ab7c804f048b64beab5725c00595066546a973157a；newui1130.swf SHA256：3a9eafa7b95693ca5db51cc4db02070faaa0087c8f090bdc959f3a1734cd86f4。未进行游戏内实测。
