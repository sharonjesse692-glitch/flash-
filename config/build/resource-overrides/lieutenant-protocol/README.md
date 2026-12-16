# 副官作战协议资源覆盖

PatchLieutenantProtocol.java以FFDec API读取输入SWF，查找已退役的green_chip符号，将20帧时间线改为引用协议PNG的同一份位图；保留类名和帧数。旧芯片统一引用blue_chip，无旧芯片逻辑复用。

参数顺序：输入SWF、协议PNG、输出SWF。Java17，classpath使用本机ffdec.jar。APPDATA需指向已有本机FFDec配置目录。输入输出应使用不同文件，核验后复制到swf/ui/items1060.swf并更新config/build/current-resource-manifest.sha256。

素材：assets/ui/lieutenant/protocol.png。修改前资源在backups/lieutenant-system-before-20261104。详情见docs/status/LIEUTENANT_SYSTEM.md。
