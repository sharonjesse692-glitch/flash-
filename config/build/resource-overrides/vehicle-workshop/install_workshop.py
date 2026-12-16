from pathlib import Path
import shutil,json,hashlib,re
P=Path(r'C:\Users\a lon\Documents\Codex\metalwartale3-reborn-main - 副本')
W=Path(__file__).parent;B=P/'backups/workshop-ui-before-20261027'
def backup(rel):
 p=P/rel;q=B/rel;q.parent.mkdir(parents=True,exist_ok=True)
 if not q.exists():shutil.copy2(p,q)
def write(rel,text):
 (P/rel).write_text(text,encoding='utf-8',newline='\r\n')
for rel in ['decompiled/gamefile/scripts/UI/main/MainUI.as','scripts/prepare_build_runtime.bat','swf/newui1130.swf','config/build/current-resource-manifest.sha256','config/build/resource-overrides/navigation-reset/PatchNavigationText.java','docs/README.md','docs/status/README.md']:
 backup(rel)
assets={'frame':'00','tab-core':'02','tab-core-hover':'03','tab-armor':'04','tab-armor-hover':'05','core':'08','core-hover':'09','vehicle-shadow':'12','vehicle':'19','armor-rear':'16','armor-core':'17','armor-front':'18','bag-slot':'27','armor-slot-front':'30','armor-slot-core':'31','armor-slot-rear':'32','armor-slot-front-hover':'33','armor-slot-core-hover':'34','armor-slot-rear-hover':'35','skill-preview4':'38','skill-preview4-hover':'39','skill-preview3':'40','skill-preview3-hover':'41','skill-preview2':'42','skill-preview2-hover':'43','skill-preview1':'44','skill-preview1-hover':'45','skill-slot':'51','skill-locked':'52','points':'55'}
out=P/'assets/ui/vehicle-workshop';out.mkdir(parents=True,exist_ok=True)
from PIL import Image
data=json.loads((W/'workshop-layers/layers.json').read_text(encoding='utf-8'))
for name,index in assets.items():
 layer=next(x for x in data['layers'] if x.get('file')==index+'.png')
 image=Image.open(W/'workshop-layers'/(index+'.png'))
 if layer['opacity']<255:image.putalpha(image.getchannel('A').point(lambda a:a*layer['opacity']//255))
 image.save(out/(name+'.png'))
meta=P/'config/build/resource-overrides/vehicle-workshop';meta.mkdir(parents=True,exist_ok=True)
(meta/'psd-layers.json').write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf-8')
shutil.copy2(W/'export_workshop_psd.py',meta/'export_workshop_psd.py')
shutil.copy2(W/'install_workshop.py',meta/'install_workshop.py')
(meta/'assets.json').write_text(json.dumps({'source':'车辆改装中心UI.psd','source_sha256':data['source_sha256'],'assets':{k+'.png':{'layer':next(x['name'] for x in data['layers'] if x.get('file')==v+'.png'),'sha256':hashlib.sha256((out/(k+'.png')).read_bytes()).hexdigest()} for k,v in assets.items()}},ensure_ascii=False,indent=2),encoding='utf-8')
rel='decompiled/gamefile/scripts/UI/main/MainUI.as';s=(P/rel).read_text(encoding='utf-8-sig')
s=s.replace('   import flash.display.Sprite;','   import flash.display.Sprite;\n   import flash.display.DisplayObject;\n   import flash.display.Loader;\n   import flash.events.IOErrorEvent;')
fields='''      private var workshopSkillSlots:Array = [];
      private var workshopSlotCount:int = -1;
      private var workshopEnergyUsed:Number = -1;
      private var workshopEnergyLimit:Number = -1;
      private var workshopLoadUsed:Number = -1;
      private var workshopLoadLimit:Number = -1;
      private var workshopEnergyText:TextField;
      private var workshopLoadText:TextField;
      private var workshopHintText:TextField;
      private var workshopCoreTab:Sprite;
      private var workshopArmorTab:Sprite;
      private var workshopBackpackType:String = "coreSkill";

'''
s=s.replace('      public var vehicleWorkshopUI:Sprite;',fields+'      public var vehicleWorkshopUI:Sprite;',1)
s=s.replace('this.vehicleWorkshopUI = this.createFuturePanel("车辆改装中心","新版车辆养成形态功能筹备中。",0xFFFF00);','this.vehicleWorkshopUI = this.createVehicleWorkshop();')
s=s.replace('         this.vehicleWorkshopUI.visible = true;','         this.refreshWorkshopState();\n         this.vehicleWorkshopUI.visible = true;',1)
s=s.replace('this.createFuturePanel("绝境轮回",','this.createFuturePanel("高难  绝境轮回",')
s=s.replace('      private function createFuturePanel(', (W/'workshop_methods.as.txt').read_text(encoding='utf-8')+'      private function createFuturePanel(',1)
write(rel,s)
rel='scripts/prepare_build_runtime.bat';s=(P/rel).read_text(encoding='utf-8-sig')
anchor='if not exist "%REPO_ROOT%\\assets\\ui\\support\\afdian-support.jpg" goto missing_input'
addition='''rem Vehicle workshop PNG assets exported from the user PSD.
if not exist "%BUILD_DIR%\\ui\\vehicle-workshop" mkdir "%BUILD_DIR%\\ui\\vehicle-workshop"
if not exist "%REPO_ROOT%\\assets\\ui\\vehicle-workshop\\frame.png" goto missing_input
for %%F in ("%REPO_ROOT%\\assets\\ui\\vehicle-workshop\\*.png") do (
  copy /y "%%~fF" "%BUILD_DIR%\\ui\\vehicle-workshop\\%%~nxF" >nul
  if errorlevel 1 goto copy_failed
)

'''
assert anchor in s;s=s.replace(anchor,addition+anchor);write(rel,s)
rel='config/build/resource-overrides/navigation-reset/PatchNavigationText.java';s=(P/rel).read_text(encoding='utf-8-sig')
s=s.replace('f==vipFont?"绝境轮回"','f==vipFont?"高难  绝境轮回"')
s=s.replace('xmax 3500\\nymax 400','xmax 4100\\nymax 440').replace('height 320\\nletterspacing 71','height 380\\nletterspacing 0').replace('y 320\\n]绝境轮回','y 350\\n]高难  绝境轮回')
write(rel,s)
print('Installed',len(assets),'PSD assets. Backup:',B)
