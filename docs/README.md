# 项目文档索引

- [车辆类型分配](status/VEHICLE_CLASSIFICATION_20261116.md)

- [无等级基线与武器负载测试](status/LEVEL_FREE_WEAPON_LOAD.md)

- [局内鼠标移动卡顿排查](status/MOUSE_MOVE_PERFORMANCE.md)

- [玩家版Defender告警检查](status/PLAYER_01_DEFENDER_AUDIT.md)

- [大修版0.1玩家测试包](status/OVERHAUL_0_1_PLAYER_TEST.md)

- [敌怪伤害反弹退役](status/ENEMY_REFLECTION_RETIREMENT.md)

- [烛流阿托罗斯主武器测试](status/CANDLE_ATROPOS_WEAPON.md)

- [六种Boss投影技能与四槽测试芯核](status/PROJECTION_SKILLS_SERIES.md)

- [投影X雷霆：商城、拖装与单次召唤技能](status/THUNDER_PROJECTION_CHIP.md)

- [弃置物品共享占位图](status/RETIRED_ITEM_PLACEHOLDER.md)

- [旧玩家技能退役、空技能框与车辆二段跳](status/LEGACY_PLAYER_SKILLS_RETIREMENT.md)

- [全车辆火箭喷射器与局内技能图标](status/UNIVERSAL_VEHICLE_ROCKET.md)

- [原版布局下的改装、副官、图鉴与未配置入口](status/ENTRY_ROUTE_REPLACEMENTS.md)

- [研发与导航布局试作记录（已退回，待重新设计）](status/RESEARCH_NAVIGATION_LAYOUT.md)

- [测试芯核：拾取解码、独立格位、出售与拖动装载](status/TEST_CORE_SYSTEM.md)

- [部分武器迁移至怀旧商城](status/NOSTALGIA_WEAPONS_SHOP.md)

这里用于整理项目已经确定的规则、技术事实和仍在讨论的玩法方案；新协作者与 AI Agent 从根目录 [AGENTS.md](../AGENTS.md)（协作红线）进入，再按下表按需查阅。
六个分区各有 README.md 索引；baselines/ 为校验数据目录（无 README，成员见下表说明）；新增、移动或废弃文档必须同步更新所属索引与本文（红线，见 AGENTS.md §3）。

## 分区结构

| 文档或路径 | 目标 | 说明 |
|---|---|---|
| [build/](build/README.md) | Human+AI | 构建入口、可复现构建、产物布局、黄金基线 |
| [runtime/](runtime/README.md) | Human+AI | 运行入口、开发启动、存档 |
| [gameplay/](gameplay/README.md) | Human+AI | 玩法规则（SSOT：SEAL_RULES）、路线图、长期设计 |
| [status/](status/README.md) | Human+AI | 项目状态、1.2 合并进度与差异台账 |
| [postmortems/](postmortems/README.md) | Human+AI | 事故复盘与排查手册 |
| [guides/](guides/README.md) | AI | AI 操作规程（弹速字段维护等） |
| [baselines/](baselines/) | Human+AI | 校验数据：sha256 清单、弹速名单 CSV 与核对说明（原位保留） |
| [COLLAB_WORKSPACE.md](COLLAB_WORKSPACE.md) | Human | （遗留）原作者机器本地工作区角色划分，路径仅原作者电脑有效 |
| [CURRENT_RESOURCE_MANIFEST.md](CURRENT_RESOURCE_MANIFEST.md) | Human+AI | 当前批准资源清单说明（配套 `config\build\current-resource-manifest.sha256` 的双清单校验机制） |
| [4399平台残留地图.md](4399平台残留地图.md) | Human+AI | 客户端 4399 平台残留集中地图（URL/ID/密钥常量、平台模块、仍会真实外发的请求、默认玩家名三处联动）；清理或排查平台代码前先读 |
| [BGM功能与修复总结.md](BGM功能与修复总结.md) | Human | BGM 功能与修复记录（2026-08-30 新增，暂置 docs 根） |
| 根目录[发布装包规范.txt](../发布装包规范.txt) | Human | 装包规范（玩家包内也随包附带；由装包脚本从根目录复制，故留在根目录） |
| [【重要必读】修改UI后卡在旧加载界面.md](【重要必读】修改UI后卡在旧加载界面.md) | Human+AI | UI 改动后卡旧加载界面的快速排查卡（红线 §4 入口，完整手册在 postmortems/） |
| [更新总结/](../更新总结/) | Human+AI | 所有更新的任务总结：版本（`版本更新总结/`、`版本索引.md`）、武器家族（`武器家族内容/`）、功能性更新、bug 维护、未完成重点任务 |

## 阅读顺序

1. 根目录 [AGENTS.md](../AGENTS.md)：红线与协作规则（AI 必读）。
2. [status/PROJECT_STATUS.md](status/PROJECT_STATUS.md)：现在完成了什么、还有哪些限制。
3. [runtime/BAT_RUNTIME.md](runtime/BAT_RUNTIME.md)：合作版如何被构建、启动与自检。
4. [gameplay/SEAL_RULES.md](gameplay/SEAL_RULES.md)：现行玩法规则定稿。
5. [postmortems/](postmortems/README.md)：改 UI、改启动链、动 SWF 前先看已知坑。
6. [gameplay/ROADMAP.md](gameplay/ROADMAP.md)：后续优先级与明确不采用的方向。
7. [gameplay/TACTICAL_MODE.md](gameplay/TACTICAL_MODE.md)：增加操作和配装深度的长期方案。

## 文档状态约定

- **已实现**：代码已进入正式 SWF，并通过至少一项自动检查。
- **已决定**：方向已经确定，但可能尚未全部实现。
- **候选**：值得实验，需先做原型或验证底层能力。
- **暂缓**：工作量或风险较高，目前不进入实现阶段。
- **不采用**：与离线版目标、平衡或技术结构冲突。

讨论形成新结论后，应先更新对应文档，再修改代码。若实现与文档不一致，以新提交中同步更新后的文档为准。

本地重置状态：[原版克制退役与车辆接口](status/TYPE_COUNTER_RETIREMENT.md)。

本地车辆调整：[车辆品质、等级与附加属性退役](status/VEHICLE_SYSTEM_RESET.md)。

本地重置：[原版奖励与等级系统退役](status/REWARDS_AND_LEVELS_RETIREMENT.md)。

- [主界面入口替换：车辆改装中心与绝境轮回](status/NAVIGATION_RESET.md)

- [车辆改装中心：内容区布局、装备状态与30格背包](status/VEHICLE_WORKSHOP_UI.md)

- [开发者测试关卡与敌怪召唤面板](status/DEVELOPER_TEST_LEVEL.md)（含首次加载工具栏显示修复）

- [副官系统：读档、装备与战斗修复](status/LIEUTENANT_SYSTEM.md)

- [绞杀者火箭巢接入](status/STRANGLER_WEAPON.md)

- [关卡循环杂兵退役](status/LEVEL_LOOP_RETIREMENT.md)

- [测试车辆装甲](status/VEHICLE_ARMOR_ITEMS.md)
