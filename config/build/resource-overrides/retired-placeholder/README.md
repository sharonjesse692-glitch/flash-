# 弃置占位符共享资源

输入修改前items1060.swf、用户PNG、输出SWF三个参数；使用Java17和上级ffdec-runtime/ffdec.jar作为classpath，并设置APPDATA到上级.ffdec-profile。工具仅将blue_chip符号377的显示时间轴改为共用一个新PNG图像，保留20帧兼容原UI。

先备份再更新swf/items1060.swf及当前资源哈希清单，物品XML和运行数据引用需同步统一。不得覆盖不可变基线。完整范围见docs/status/RETIRED_ITEM_PLACEHOLDER.md。
