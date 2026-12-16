assets.json 记录正式PNG与PSD图层及哈希的对应。psd-layers.json 保存原始分组和定位坐标。export_workshop_psd.py 可只读重新导出原PSD为临时图层PNG（需Pillow）。install_workshop.py 为本轮一次性安装记录，不要对已修改源码重复运行；重做安装需先恢复 backups/workshop-ui-before-20261027 对应文件。正常重建只运行根目录构建.bat。

本轮追加的 revise_workshop.py/workshop_revision_methods.as.txt 同为一次性修改记录，勿重复执行。已更新 assets.json/psd-layers.json 为最新PSD。使用图层名称匹配，含三项未装备状态和背包悬停高亮。

内容区重排记录：expand_workshop.py/workshop_full_layout.as.txt 是本轮一次性修改记录，勿重复运行；当前源码以 MainUI.as 为准。未修改PSD或PNG，边框改为原生绘制。
