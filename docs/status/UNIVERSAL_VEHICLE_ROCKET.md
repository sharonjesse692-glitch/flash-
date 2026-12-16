# 全车辆火箭喷射器与局内技能图标（2026-11-02）

玩家当前车辆默认拥有rocket，不依赖原技能升级等级或是否装备芯核。测试配置：maxNum=1、recoveryTime=5、coolingTime=5；不改变冲刺速度、持续时间、动画、音效或按键绑定。默认Q，原自定义按键仍按现有绑定工作。

SkillGroup在initSkillState和fleshSkillLevel结束后调用configurePlayerRocket。仅BB==Game.BG.hero时应用，将一级配置复制后覆盖次数与恢复参数并启用技能。不会修改原XML/共享等级定义，不影响罗杰、敌方AI的同名技能或玩家永久技能等级。关卡初始化及从旧技能等级刷新后均重新应用，旧等级0也拥有一次可用次数。

仍沿用OneSkill的次数型计时：使用消耗一次，numberTimer每次更新累计1/30秒，达到coolingTime后恢复一次。它是游戏逻辑帧计时，暂停时不按现实时间推进，并可能因开始、结束帧及浮点累计存在约1～3帧误差。本轮只统一参数到5秒，不改通用计时器；后续若需要精确秒表或车型差异，应另行调整。

SkillIconBox保留原索引数组与坐标，只将rocket图标可见；jump、plasma、change、lighting图标隐藏并在刷新时保持隐藏。rocket仍使用原技能图标、按键文字、次数和扇形冷却动画，位置不移动。原序章等剧情对整组技能栏的显隐控制保持。仅移除其他技能的局内展示，不禁用其按键或效果，不删除反重力动作。

修改SkillGroup、SkillIconBox，两类已在显式补丁清单内。修改前备份backups/universal-rocket-before-20261102。按约定不自动启动游戏或服务，需用户测试不同车辆、旧等级0、冲刺冷却及HUD显示。

根目录构建成功，最终SWF导出两修改类核验，6项静态检查通过。game.swf SHA256：d31e0508c2cb3bf660297047a593f5569fa85b02cc261d6f893d85aadd304c84。未进行游戏内实测。
