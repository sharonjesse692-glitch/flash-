from pathlib import Path
import json,hashlib,shutil,re
from PIL import Image
P=Path(r'C:\Users\a lon\Documents\Codex\metalwartale3-reborn-main - 副本');W=Path(__file__).parent
B=P/'backups/workshop-states-pages-before-20261027'
def backup(rel):
 p=P/rel;q=B/rel;q.parent.mkdir(parents=True,exist_ok=True)
 if not q.exists():shutil.copy2(p,q)
def write(rel,s):
 backup(rel);(P/rel).write_text(s,encoding='utf-8',newline='\r\n')
for rel in ['decompiled/gamefile/scripts/UI/main/MainUI.as','docs/status/VEHICLE_WORKSHOP_UI.md','docs/README.md','docs/status/README.md','config/build/resource-overrides/vehicle-workshop/assets.json','config/build/resource-overrides/vehicle-workshop/psd-layers.json']:
 backup(rel)
assets=json.loads((P/'config/build/resource-overrides/vehicle-workshop/assets.json').read_text(encoding='utf-8'))
data=json.loads((W/'workshop-layers/layers.json').read_text(encoding='utf-8'))
mapping={k:v['layer'] for k,v in assets['assets'].items()}
mapping.update({'armor-front-empty.png':'前装甲未显示','armor-core-empty.png':'核心装甲未显示','armor-rear-empty.png':'后装甲未显示','bag-slot-hover.png':'背包栏高亮'})
for filename,name in mapping.items():
 layer=next(x for x in data['layers'] if x['name']==name)
 rel='assets/ui/vehicle-workshop/'+filename
 if (P/rel).exists():backup(rel)
 image=Image.open(W/'workshop-layers'/layer['file']).convert('RGBA')
 if layer['opacity']<255:image.putalpha(image.getchannel('A').point(lambda a:a*layer['opacity']//255))
 image.save(P/rel)
assets['source_sha256']=data['source_sha256']
assets['assets']={k:{'layer':name,'sha256':hashlib.sha256((P/'assets/ui/vehicle-workshop'/k).read_bytes()).hexdigest()} for k,name in mapping.items()}
write('config/build/resource-overrides/vehicle-workshop/assets.json',json.dumps(assets,ensure_ascii=False,indent=2))
write('config/build/resource-overrides/vehicle-workshop/psd-layers.json',json.dumps(data,ensure_ascii=False,indent=2))
rel='decompiled/gamefile/scripts/UI/main/MainUI.as';s=(P/rel).read_text(encoding='utf-8-sig')
s=s.replace('   import UI.main.', '   import UI.main.')
s=s.replace('   import UI.task.TaskUI;','   import UI.task.TaskUI;\n   import UI.page.PageBox;')
fields='''      private var workshopArmorEquipped:Array = [false,false,false];
      private var workshopArmorParts:Array = [];
      private var workshopArmorSlots:Array = [];
      private var workshopBagSlots:Array = [];
      private var workshopPages:Object = {coreSkill:0,armor:0};
      private var workshopBackpackItems:Object = {coreSkill:[],armor:[]};
      private var workshopPageBox:PageBox;

'''
s=s.replace('      private var workshopSkillSlots:Array = [];',fields+'      private var workshopSkillSlots:Array = [];',1)
s=s.replace('      private function createVehicleWorkshop()', (W/'workshop_revision_methods.as.txt').read_text(encoding='utf-8')+'      private function createVehicleWorkshop()',1)
s=s.replace('         this.refreshWorkshopState();\n         this.vehicleWorkshopUI.visible = true;','         this.refreshWorkshopState();\n         this.refreshWorkshopArmor();\n         this.workshopPageBox.gotoPage(this.workshopPages[this.workshopBackpackType]);\n         this.vehicleWorkshopUI.visible = true;',1)
s=s.replace('         var preview0:Sprite = null;','         var vehicle0:Sprite = null;\n         var part0:Sprite = null;')
start=s.index('         preview0 = new Sprite();');end=s.index('         this.workshopImage(panel0,"points.png"',start)
block='''         vehicle0 = new Sprite();
         this.workshopImage(vehicle0,"vehicle-shadow.png",84,361);
         this.workshopImage(vehicle0,"vehicle.png",81,250);
         this.workshopArmorParts = [];
         this.workshopArmorSlots = [];
         for(i = 0; i < 3; i++)
         {
            part0 = new Sprite();
            this.workshopImage(part0,"armor-" + ["front","core","rear"][i] + ".png",[274,185,102][i],[254,242,243][i],"equipped").visible = false;
            this.workshopImage(part0,"armor-" + ["front","core","rear"][i] + "-empty.png",[274,185,102][i],[254,242,243][i],"unequipped");
            vehicle0.addChild(part0);
            this.workshopArmorParts.push(part0);
         }
         panel0.addChild(vehicle0);
         this.workshopArmorSlots.push(this.workshopSlot(panel0,"armor-slot-front.png","armor-slot-front-hover.png",346,199,54,54,""));
         this.workshopArmorSlots.push(this.workshopSlot(panel0,"armor-slot-core.png","armor-slot-core-hover.png",188,350,54,54,""));
         this.workshopArmorSlots.push(this.workshopSlot(panel0,"armor-slot-rear.png","armor-slot-rear-hover.png",54,323,54,54,""));
'''
s=s[:start]+block+s[end:]
s=s.replace('this.workshopText(panel0,"",22,197,100,19','this.workshopText(panel0,"",21,196,100,20')
s=s.replace('this.workshopText(panel0,"",22,215,100,18','this.workshopText(panel0,"",21,214,100,19')
s=s.replace('         for(i = 0; i < 15; i++)\n         {\n            slot0 = this.workshopSlot(panel0,"bag-slot.png","",','         this.workshopBagSlots = [];\n         for(i = 0; i < 15; i++)\n         {\n            slot0 = this.workshopSlot(panel0,"bag-slot.png","bag-slot-hover.png",')
s=s.replace('            slot0.name = "bagSlot" + i;','            slot0.name = "bagSlot" + i;\n            this.workshopText(slot0,"",4,17,48,35,11,0xE4F6FF).name = "itemLabel";\n            (slot0.getChildByName("itemLabel") as TextField).wordWrap = true;\n            this.workshopBagSlots.push(slot0);')
old='''         this.workshopText(panel0,"芯核 / 技能芯片",456,359,170,23,12,0xA6D8EB).name = "bagTitle";
         this.workshopText(panel0,"暂无物品",485,382,130,22,12,0x95B9C8);'''
new='''         this.workshopText(panel0,"",456,358,170,19,12,0xA6D8EB).name = "bagTitle";
         this.workshopPageBox = new PageBox();
         this.workshopPageBox.maxPage = 3;
         this.workshopPageBox.setTotalPage(10,0,false);
         this.workshopPageBox.x = 538;
         this.workshopPageBox.y = 379;
         panel0.addChild(this.workshopPageBox);
         this.workshopPageBox.fleshFun = this.workshopPageChanged;'''
assert old in s;s=s.replace(old,new)
old='''         (this.vehicleWorkshopUI.getChildByName("bagTitle") as TextField).text = this.workshopBackpackType == "armor" ? "装甲" : "芯核 / 技能芯片";'''
assert old in s;s=s.replace(old,'         this.workshopPageBox.gotoPage(this.workshopPages[this.workshopBackpackType]);')
write(rel,s)
print('Updated PSD assets:',len(mapping),'Backup:',B)
