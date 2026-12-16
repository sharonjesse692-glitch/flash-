# 车辆改装中心界面（2026-10-27，内容区重排后）

## 当前布局

- 参考用户最新 PSD 与游戏截图，使用游戏960×560坐标重新布局，取消640×420原尺寸居中限制。
- 左侧技能区：(18,72)，602×166；左侧装甲区：(18,246)，602×232；右侧背包区：(634,40)，310×438。
- 分区下缘至478，悬停提示位于480至497，原版下方导航栏位于约500起的区域，页面不覆盖导航。
- 依据PSD样式用原生图形绘制青色切角边框，不拉伸整张框架图。34项PSD PNG保留原尺寸。
- 技能芯片槽保持4个、56×56；技能图标预览位4个、58×58；装甲槽保持3个、54×54；芯核槽74×88。只重排位置。
- 移除本页面专属返回按钮，沿用原版首页：MainMenuUI.show("main") → UIGroup.show("startGame") → hideFuturePanels。

## 背包与交互

- 芯核·技能与装甲背包分别10页，每页5列×6行，共30格；每类最多300格。创建栏位、页偏移、容量检查统一使用 WORKSHOP_PAGE_SIZE=30。
- 复用原版PageBox / PageButton。总页数10，数字窗口同时显示5页；上一页、下一页、数字选择与边界禁用仍使用原逻辑。切换分类时保存并恢复各自页码。
- 槽位高亮随鼠标移入/移出显示；禁用的技能槽不能交互。背包栏使用新版PSD“背包栏高亮”。
- 两个背包默认空。setWorkshopBackpackItems(type,items) 接受coreSkill或armor，最多300项，当前以物品名称展示；不读取旧芯片或晶体背包、不写存档。
- gotoWorkshopBackpackPage(page) 接受1至10。跨页或切换分类时先定位数字窗口，再调用原版gotoPage。

## 装备状态与规则接口

- 车辆区域展示三个装甲部位的装备状态。setWorkshopArmorEquipment(frontEquipped,coreEquipped,rearEquipped) 决定前、核心、后装甲“显示/未显示”图片互斥切换；默认未装备为PSD黑色轮廓。
- 车辆及槽位贴图未缩放；按新位置绘制部位连接线。没有“车辆预览”文字。
- configureVehicleWorkshop(skillSlots,energyUsed,energyLimit,loadUsed,loadLimit) 提供独立配置；未配置点数显示“未配置”。芯核2槽时左侧前2个锁定、右侧2个开放。
- isWorkshopSkillSlotOpen只检查槽位；canWorkshopEquipSkill只检查能量；canWorkshopEquipArmor只检查负载。实际装备物品与持久化系统尚未接入，不以点击空槽模拟装备。

## 素材、备份与构建

原PSD只读：车辆改装中心UI.psd。图层与SHA256记录在config/build/resource-overrides/vehicle-workshop/；34项正式素材在assets/ui/vehicle-workshop/，构建复制至build/ui/vehicle-workshop/。定位提示不作为素材显示。
本轮备份：backups/workshop-full-layout-before-20261027；更早的界面与状态修正分别位于workshop-ui-before-20261027、workshop-states-pages-before-20261027。
正常构建仅运行根目录构建.bat；源码唯一位置为decompiled/gamefile/scripts/UI/main/MainUI.as。本轮未修改PNG、原版导航、其他页面和玩家存档。

## 验证

已生成已/未装备布局参考图并核对内容区与导航边界；参考图不是运行截图。构建与最终SWF核验结果完成后追加。

验证完成：根目录构建通过（163项脚本补丁、8项BinaryData、177项SWF资源）；最终MainUI导出、内容边界、30格分页索引、原素材及PSD完整性共15项核验通过；普通游戏启动前检查通过。仍未运行Flash实际交互，需玩家手动验收。game.swf SHA256：2b47e92102c9f6b91e8baeed6f86c516cc1656164d3494458677829c9aaea805。
