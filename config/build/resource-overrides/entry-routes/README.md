# 导航入口文字替换

通过PatchEntryLabels.java修改newui1130.swf中的4处原生文字定义，保留原字体、颜色、尺寸和位置；不重建导航。输入备份位置及完整行为说明见docs/status/ENTRY_ROUTE_REPLACEMENTS.md。

运行时设置APPDATA为项目上级的.ffdec-profile，使用Java17及上级ffdec-runtime/ffdec.jar作为classpath。传入输入SWF和新输出SWF两个参数，成功后用输出更新swf/newui1130.swf和当前资源SHA256清单，再走根目录构建.bat。不要覆盖不可变基线。
