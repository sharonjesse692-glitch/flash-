# 玩家版 Defender 告警只读检查

检查日期：2026-11-08。范围：开发工程、隔离玩家构建源码、构建与启动脚本、Go依赖缓存及本机Defender日志。未恢复、运行、重编译被隔离文件，未改安全设置，未上传文件。仅新增此报告及文档索引。

## 结论

在所检查的服务端及启动器源码中未发现关闭安全软件、修改防护配置、远程下载执行、注入其他进程或注册开机启动的实现。尚不能据此证明最终二进制无恶意，也不能确定告警为误报。玩家包继续保持待核验状态，不应作为已验证可运行版本分发。

## 检测记录

Defender事件1116：Behavior:Win32/DefenseEvasion.A!ml，ThreatID 2147738096，类别“可疑行为”，来源“实时保护”。引擎1.1.26100.4，安全智能1.463.172.0。

00:31:31 玩家目录server.exe，关联进程为打包校验用Python；00:31:41、00:31:45关联进程为pwsh；00:31:57隔离构建目录server.exe，关联进程为pwsh。后续1117记录处理操作。这些记录与文件读取/哈希校验过程一致，未显示server.exe本身在这些事件中执行。不能把威胁通用描述当作已经执行攻击者命令的证据，也不能仅凭关联进程字段确定检测算法的触发原因。

打包时记录的server.exe SHA256：9506088bde9fc401b74d0b41faafabb2bb7920a77b6ac48b559481a5f4fbc20b。此值来自隔离前文件清单，目前因隔离无法重新读取确认。

## 源码与构建

- 隔离构建的server目录与开发源逐文件对比：仅http.go变化，新增player_release.go、player_release_test.go；符合关闭修改器路由及直接handler测试的预期。
- 服务端默认监听127.0.0.1，启动器明确传入127.0.0.1；支持host参数，故不是不可更改的硬限制。
- 服务端唯一exec.Command调用为explorer.exe，参数为游戏音乐目录；未经过cmd或PowerShell拼接。
- 服务端动态加载build/tools/audio/miniaudio.dll，调用ma_bridge_*音乐播放接口；属于需要进一步溯源的本地原生组件。
- 启动器启动本地server.exe与FlashPlayer.exe，隐藏后台服务窗口，退出时请求本地shutdown并清理自己持有的进程。
- 备用BAT使用PowerShell ExecutionPolicy Bypass启动隐藏服务，并通过taskkill/Stop-Process清理进程；相关逻辑应单独维护审查，当前没有证据证明它们引起本次告警，不能当作确认原因。
- 服务端写入主要为游戏存档、SQLite、备份与客户端日志，未见安全产品设置修改。
- build_server.bat为标准go build -trimpath -buildvcs=false，无UPX或自定义加壳、后置注入步骤。

## 已完成验证及局限

Go环境：C:/rjzt/GO/bin/go.exe，go1.27.3 windows/386，构建脚本目标为windows/amd64；GOFLAGS为空，GOTOOLCHAIN=auto。go mod verify返回all modules verified；隔离源码go vet ./...通过。模块校验能验证缓存与模块记录一致，不能替代依赖安全审计。Go可执行文件没有Authenticode签名，此事实本身不构成恶意证据；未取得对应官方发行压缩包作来源比对。

音频DLL SHA256：d022e69501d9589fe464038da818f3ebf4241511c3ea0c18d19f384071811e2d。项目内只找到DLL与MIT-0许可，未找到ma_bridge对应C/C++源码和可复现构建记录，无法完成源码到DLL的一致性验证。没有证据表明音频DLL引发本次告警。

被隔离的最终server.exe不能正常读取，未完成最终二进制反汇编、导入表或重新哈希复核。现有检查不构成全系统查毒或安全认证。

## 后续处理

保留隔离及玩家包待核验状态。建议通过微软官方样本提交渠道申请复核：https://www.microsoft.com/en-us/wdsi/filesubmission/ （以Software developer身份提交）；本次没有自动上传任何文件。继续发布前，应取得官方复核结果并补齐音频原生组件来源/构建材料，再核对最终文件及由用户手动测试。不要通过改名、压缩、修改二进制或关闭防护绕过当前检测。
## 用户恢复后的复核

用户恢复了隔离构建目录的server.exe，成功重新读取，其SHA256与上述隔离前记录完全一致。玩家包内对应文件缺失，因此补回同一原文件以继续包装校验；随后玩家目录再次被Defender拦截，00:48:22事件1116仍为Behavior:Win32/DefenseEvasion.A!ml。未运行该程序，未修改文件内容、重编译、添加排除或关闭防护；完整校验仍未通过，停止重复复制。

## 用户设置排除项后的完整性复核

用户报告已设置排除项。本次未更改安全配置；确认暂存server.exe哈希与原记录相同后，补回玩家目录缺失文件。完整文件清单校验通过，178资源SWF与UI一致，21项BinaryData一致，开发源入口仍保留；launch_game.bat --check sa通过，清除自检生成的空白存档。未执行游戏或服务。排除条件下通过文件读取并不构成Defender误报解除或最终安全结论。
