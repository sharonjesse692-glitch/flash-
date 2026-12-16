# 克制退役与车辆类型接口

## 本轮行为

HurtCount.getHurt原样返回输入伤害；旧倍率矩阵全部为1，仅为基线/接口兼容保留。敌人Enemy_AI与Mammoth_AI基于攻击属性的免疫判断删除。玩家、主副武器、车辆、敌人不再因mixed/motion/energy/boom之间的关系改变伤害。防御值及其比例减伤、暴击、技能减伤、护盾、阶段无敌不变。

旧attackType/defenceType字段及函数签名继续保留兼容。部分attackType还用于selfBoom等攻击行为分类，不能全局删除字符串。它们不等于新的车辆类型。旧装甲名称和图标从武器/车辆提示、背包/商店图标、敌人血条入口撤下，修改器旧装甲选择禁用。部分旧帮助或静态素材说明可能仍存在，未用遮罩重绘UI。

## 新接口

CarDefine.vehicleType：空字符串表示未配置，light=轻型车辆，medium=中型车辆，heavy=重型车辆。
CarDefine.baseLoadPoints：基础负载点数；CarDefine.baseEnergyPoints：基础能量点数。-1表示未配置，0为有效零点。仅接受非负32位整数。

CarItemsData提供getVehicleType、getVehicleTypeLabel、getBaseLoadPoints、getBaseEnergyPoints，均读取对应车辆定义，不新增旧存档字段。不使用旧type字段，因为其现有职责为商店币种/来源分类。既有车辆未擅自分配类型与点数。

车辆XML的car节点可选配置：
```xml
<vehicleType>light</vehicleType>
<baseLoadPoints>0</baseLoadPoints>
<baseEnergyPoints>0</baseEnergyPoints>
```
这是接口示例，不代表任何既有车辆已采用上述数值。能量点数属于未来装配预算，与当前武器弹药/能量条不同。芯核后续加点尚未实现。

## 回归与边界

需测试全部16组攻击/装甲组合均不再产生0.75或1.5倍率；指定属性免疫敌人可正常受伤；玩家防御值仍减伤；车辆提示展示三项新字段且未配置时不产生NaN；新旧存档正常加载。黄金鞭炮、芯片获取途径和其他武器数值不调整。

源码备份：backups/type-counter-before-20261024。

## 2026-10-24 构建核验

构建.bat全链路成功，136个显式脚本补丁、8个BinaryData补丁。最终build/game.swf SHA256：afee2faf79c6bb4abeeb032f983ceb3f6314be39c9ea843c0a3ab20570d66c20。

修改器JavaScript语法检查通过，根目录版本已同步至build/modifier.html。从最终SWF重新导出6个关键类，确认伤害入口原样返回、两个敌人受伤入口不再判断属性免疫、新车辆三类标签与点数解析接口以及提示文字已进入产物。运行所需服务端、普通/调试播放器、车辆/主副武器SWF存在。

未启动游戏、未进行实战与UI实机验证，未直接改写存档。未执行原版启动自检/冒烟脚本：其自检前会清理项目服务进程，冒烟会清理匹配窗口进程；本次以不终止用户会话的产物检查替代。仍需实机核对启动完成、提示排版、新旧存档加载、防御减伤及属性免疫取消效果。无需额外下载软件。