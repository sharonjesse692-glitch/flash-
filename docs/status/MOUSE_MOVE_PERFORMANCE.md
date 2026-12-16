# 局内鼠标移动卡顿排查及拖动监听清理

日期：2026-11-08。用户现象：局内移动鼠标即卡顿；尚未取得实时性能采样，不能确认唯一根因。

## 已确认的缺陷及调用链

UI/AllBack.as 的 closeSettings 原先只清理歌单条目拖动监听，没有清理 moveSlider、movePlaylistScrollDrag。UIGroup.gameStartFlesh/resumeGame会调用allback.stopAll，继而关闭设置，但上述舞台监听仍可能保留。若此前拖动未收到正常鼠标释放事件，则关闭后的隐藏设置仍可能处理每次MOUSE_MOVE。

残留moveSlider -> updateSliderFromStage -> applySoundSettings -> SoundGroup.setMusicVolume -> externalBGMSendVolume。当外部音乐后端可用时，每次移动都会生成音量请求；movePlaylistScrollDrag会重建歌单显示。三种拖动原先均调用updateAfterEvent额外要求渲染。该缺陷足以形成鼠标移动相关的额外开销，但需要特定拖动状态，尚未确认与用户现场完全相同。

## 本次最小修复

只改UI/AllBack.as。新增cancelMouseDrags统一清理三组舞台MOUSE_MOVE/MOUSE_UP监听和拖动临时状态；关闭设置时调用，必要时保存当前拖动中的音量设置。三种移动处理增加面板隐藏时退出保护，音量条增加索引保护。移除三个updateAfterEvent，拖动显示由正常游戏帧渲染。不改Game.as、镜头、瞄准、技能、伤害、输入按键和商城。

原文件与原game.swf已保存到backups/mouse-drag-cleanup。本次不更新独立0.1玩家包或其构建暂存目录。

## 验证

Node基于实际AS方法体的接口替身测试：关闭时6个监听全部移除、拖动状态复位、隐藏面板移动不更新/不请求、正常打开时音量条仍更新、无stage时安全退出，均通过。此测试验证事件逻辑，不等于Flash实际帧率测试。

完整构建通过后再从最终game.swf导出AllBack，复核新增逻辑；比较21项BinaryData与修改前一致。按用户要求，不自动启动游戏或服务，实际帧率与拖动交互由用户手测。

## 手动复测

1. 完全退出再重启开发版，直接进入相同关卡，不打开设置，不开火，移动鼠标。
2. 打开音量/歌单界面，拖动后关闭或切换，再回战斗移动鼠标。
3. 比较同关卡静止鼠标与移动鼠标的差异；若仍严重卡顿，则本次监听缺陷不是全部原因，继续对比鼠标回报率、镜头随动和场景渲染的成本。不要在没有测量前直接删改瞄准逻辑。
说明：未列入显式补丁的13项XML源码与修改前SWF已存在字节差异，故本次采用‘全部21项与修改前SWF一致、清单内8项与补丁源码一致’核对，没有改写这些既有资源。

最终验证：两次根目录构建成功且SHA256完全一致：bf79ac2fa1c81bc693bfcfae2480a12cb97543a419e3be6d6085e00437809dbf。最终SWF导出的AllBack通过相同逻辑回归；21项BinaryData与修复前一致，8项显式补丁与源码一致；178项运行资源校验通过。实际运行与帧率尚未测试。
