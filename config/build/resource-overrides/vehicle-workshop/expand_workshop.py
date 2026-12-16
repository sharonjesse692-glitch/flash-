from pathlib import Path
import shutil,json
P=Path(r'C:\Users\a lon\Documents\Codex\metalwartale3-reborn-main - 副本');W=Path(__file__).parent
B=P/'backups/workshop-full-layout-before-20261027'
for rel in ['decompiled/gamefile/scripts/UI/main/MainUI.as','docs/status/VEHICLE_WORKSHOP_UI.md','docs/README.md','docs/status/README.md']:
 q=B/rel;q.parent.mkdir(parents=True,exist_ok=True)
 if not q.exists():shutil.copy2(P/rel,q)
rel='decompiled/gamefile/scripts/UI/main/MainUI.as';s=(P/rel).read_text(encoding='utf-8-sig')
s=s.replace('      private var workshopArmorEquipped:Array', '      private const WORKSHOP_PAGE_SIZE:int = 30;\n\n      private var workshopArmorEquipped:Array',1)
a=s.index('      private function createVehicleWorkshop()');b=s.index('      private function workshopText(',a)
s=s[:a]+(W/'workshop_full_layout.as.txt').read_text(encoding='utf-8')+s[b:]
s=s.replace('// PSD 资源按原画布坐标排布；新系统状态只存在于本页面。','// PSD素材原尺寸使用，分区铺满内容区；新系统状态只存在于本页面。')
s=s.replace('每页15格','每页30格').replace('items0.length > 150','items0.length > this.WORKSHOP_PAGE_SIZE * 10').replace('for(i = 0; i < 15; i++)','for(i = 0; i < this.WORKSHOP_PAGE_SIZE; i++)').replace('index0 = page0 * 15 + i','index0 = page0 * this.WORKSHOP_PAGE_SIZE + i')
(P/rel).write_text(s,encoding='utf-8',newline='\r\n')
print('Full content layout installed. Backup:',B)
