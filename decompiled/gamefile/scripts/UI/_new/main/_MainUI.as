package UI._new.main
{
   import UI.main.MainUI;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import gameAll.data.GameData;
   
   public class _MainUI extends Sprite
   {
      
      public var GD:GameData;
      
      public var payEntityGift_btn:SimpleButton;
      
      public var levelGift_btn:SimpleButton;
      
      public var turntable_btn:SimpleButton;
      
      public var payActivity_btn:SimpleButton;
      
      public var allGift_btn:SimpleButton;
      
      public var giftExchange_btn:SimpleButton;
      
      public var xuehuaExchange_btn:SimpleButton;
      
      public var btn_51:SimpleButton;
      
      public var grow_btn:SimpleButton;
      
      public var firstPayGift_btn:SimpleButton;
      
      public var conChoose_btn:SimpleButton;
      
      public var saveData_btn:SimpleButton;
      
      public var dailySign_btn:SimpleButton;
      
      public var rankGift_btn:SimpleButton;
      
      public var liveness_btn:SimpleButton;
      
      public var helper_btn:SimpleButton;
      
      public var notice_btn:SimpleButton;
      
      public var bbs_btn:SimpleButton;
      
      private var firstGift_y:int = 0;
      
      private var conArms_y:int = 0;
      
      public var chooseLevel_btn:SimpleButton;
      
      public var task_btn:SimpleButton;
      
      public var arena_btn:SimpleButton;
      
      public var extra_btn:SimpleButton;
      
      public var vip_btn:SimpleButton;
      
      public var bigBtn_arr:Array;
      
      public var sever_txt:TextField;
      
      public var saveDelay_txt:TextField;
      
      public var SAVEDATA_TIME:int = 60;
      
      public var saveData_t:Number;

      private var growNewBadge:DisplayObject;

      private var autoRestartButton:Sprite;

      private var autoNextButton:Sprite;

      private var developerTestButton:Sprite;
      
      public function _MainUI()
      {
         var n:* = undefined;
         this.bigBtn_arr = [];
         this.saveData_t = this.SAVEDATA_TIME;
         super();
         this.GD = Game.gameData;
         this.mouseEnabled = false;
         this.bigBtn_arr = [this.chooseLevel_btn,this.task_btn,this.arena_btn,this.extra_btn,this.vip_btn];
         for(n in this.bigBtn_arr)
         {
            this.bigBtn_arr[n].addEventListener(MouseEvent.CLICK,this.bigBtnClick);
         }
         this.startSaveDelay();
         this.firstGift_y = this.firstPayGift_btn.y;
         this.conArms_y = this.conChoose_btn.y;
         this.growNewBadge = this.findGrowNewBadge();
         if(this.growNewBadge != null)
         {
            this.growNewBadge.visible = false;
         }
         this.removeRetiredEntries();
         this.createAutoLevelControls();
         this.createDeveloperTestEntry();
      }

      private function createDeveloperTestEntry() : void
      {
         if(!MainUI.DEVELOPER_TEST_ENABLED) return;
         var button0:Sprite=new Sprite();
         var text0:TextField=new TextField();
         button0.x=24; button0.y=430; button0.buttonMode=true; button0.mouseChildren=false;
         button0.graphics.lineStyle(1,0x2986AA);
         button0.graphics.beginFill(0x0C3042); button0.graphics.drawRect(0,0,180,30); button0.graphics.endFill();
         text0.defaultTextFormat=new TextFormat("宋体",14,0xFFFF00);
         text0.text="开发者测试关卡"; text0.x=13; text0.y=5; text0.width=164; text0.height=25;
         button0.addChild(text0); button0.addEventListener(MouseEvent.CLICK,this.developerTestClick);
         this.developerTestButton=button0; addChild(button0);
      }

      private function developerTestClick(e:MouseEvent) : void
      {
         if(MainUI.DEVELOPER_TEST_ENABLED) Game.uiGroup.mainUI.enterDeveloperTest();
      }

      private function removeRetiredEntries() : void
      {
         var entries:Array = [this.conChoose_btn,this.giftExchange_btn,this.btn_51,this.firstPayGift_btn,this.levelGift_btn,this.allGift_btn,this.grow_btn,this.dailySign_btn,this.rankGift_btn,this.liveness_btn,this.helper_btn,this.notice_btn,this.bbs_btn,this.payActivity_btn,this.payEntityGift_btn,this.turntable_btn];
         var areas:Array = [];
         var entry:DisplayObject = null;
         var child:DisplayObject = null;
         var area:Rectangle = null;
         var bounds:Rectangle = null;
         var i:int = 0;
         for each(entry in entries)
         {
            if(entry != null && entry.parent == this)
            {
               areas.push(entry.getBounds(this));
               if(entry is SimpleButton) (entry as SimpleButton).mouseEnabled = false;
               entry.visible = false;
               removeChild(entry);
            }
         }
         // 旧标签有独立的时间轴对象：随对应按钮移除，不添加遮罩。
         i = this.numChildren - 1;
         while(i >= 0)
         {
            child = this.getChildAt(i);
            bounds = child.getBounds(this);
            for each(area in areas)
            {
               if(bounds.width > 0 && bounds.height > 0 && bounds.width <= area.width + 8 && bounds.height <= area.height + 8 && area.contains(bounds.x + bounds.width / 2,bounds.y + bounds.height / 2))
               {
                  child.visible = false;
                  removeChild(child);
                  break;
               }
            }
            i--;
         }
         if(this.growNewBadge != null && this.growNewBadge.parent == this) removeChild(this.growNewBadge);
      }

      private function createAutoLevelControls() : *
      {
         this.autoRestartButton = this.makeAutoLevelButton("自动重新挑战","autoRestartLevel",24,350);
         this.autoNextButton = this.makeAutoLevelButton("自动进入下一关","autoNextLevel",24,388);
         addChild(this.autoRestartButton);
         addChild(this.autoNextButton);
         this.refreshAutoLevelControls();
      }

      private function makeAutoLevelButton(label0:String, key0:String, x0:Number, y0:Number) : Sprite
      {
         var button0:Sprite = new Sprite();
         var text0:TextField = new TextField();
         button0.name = key0;
         button0.x = x0;
         button0.y = y0;
         button0.buttonMode = true;
         button0.mouseChildren = false;
         button0.graphics.beginFill(0,0);
         button0.graphics.drawRect(0,0,114,36);
         button0.graphics.endFill();
         this.addAutoLevelImage(button0,"ui/auto-level/button-normal.png","normal");
         this.addAutoLevelImage(button0,"ui/auto-level/button-selected.png","selected");
         text0.defaultTextFormat = new flash.text.TextFormat("_sans",14,16777215,true,null,null,null,null,"center");
         text0.width = 114;
         text0.height = 24;
         text0.y = 7;
         text0.text = label0;
         text0.mouseEnabled = false;
         button0.addChild(text0);
         button0.addEventListener(MouseEvent.CLICK,this.autoLevelButtonClick);
         return button0;
      }

      private function addAutoLevelImage(target0:Sprite, path0:String, role0:String) : *
      {
         var loader0:Loader = new Loader();
         loader0.name = role0;
         loader0.mouseEnabled = false;
         loader0.contentLoaderInfo.addEventListener(Event.COMPLETE,this.autoLevelImageComplete);
         loader0.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.autoLevelImageError);
         target0.addChild(loader0);
         loader0.load(new URLRequest(path0));
      }

      private function autoLevelImageComplete(e:Event) : *
      {
         var loader0:Loader = e.target.loader as Loader;
         loader0.content.width = 114;
         loader0.content.height = 36;
         this.refreshAutoLevelControls();
      }

      private function autoLevelImageError(e:IOErrorEvent) : *
      {
      }

      private function autoLevelButtonClick(e:MouseEvent) : *
      {
         if(e.currentTarget == this.autoRestartButton)
         {
            Game.gameData.autoRestartLevel = !Game.gameData.autoRestartLevel;
            if(Game.gameData.autoRestartLevel)
            {
               Game.gameData.autoNextLevel = false;
            }
         }
         else
         {
            Game.gameData.autoNextLevel = !Game.gameData.autoNextLevel;
            if(Game.gameData.autoNextLevel)
            {
               Game.gameData.autoRestartLevel = false;
            }
         }
         this.refreshAutoLevelControls();
         Game.uiGroup.saveDataNoUI();
      }

      private function refreshAutoLevelControls() : *
      {
         this.setAutoLevelButtonState(this.autoRestartButton,Game.gameData.autoRestartLevel);
         this.setAutoLevelButtonState(this.autoNextButton,Game.gameData.autoNextLevel);
      }

      private function setAutoLevelButtonState(button0:Sprite, selected0:Boolean) : *
      {
         var child0:DisplayObject = null;
         var i0:int = 0;
         if(button0 == null)
         {
            return;
         }
         while(i0 < button0.numChildren)
         {
            child0 = button0.getChildAt(i0);
            if(child0.name == "normal") child0.visible = !selected0;
            if(child0.name == "selected") child0.visible = selected0;
            i0++;
         }
      }

      private function findGrowNewBadge() : DisplayObject
      {
         var child:DisplayObject = null;
         var i:int = 0;
         while(i < this.numChildren)
         {
            child = this.getChildAt(i);
            if(Math.abs(child.x - 553.4) < 1 && Math.abs(child.y - 168.95) < 1 && child.width >= 30 && child.width <= 34 && child.height >= 30 && child.height <= 34)
            {
               return child;
            }
            i++;
         }
         return null;
      }

      private function replaceButtonText(button:SimpleButton, oldValues:Array, newValue:String) : void
      {
         this.replaceDisplayText(button.upState,oldValues,newValue);
         this.replaceDisplayText(button.overState,oldValues,newValue);
         this.replaceDisplayText(button.downState,oldValues,newValue);
         this.replaceDisplayText(button.hitTestState,oldValues,newValue);
      }

      private function replaceDisplayText(display:DisplayObject, oldValues:Array, newValue:String) : void
      {
         var field:TextField = display as TextField;
         var container:DisplayObjectContainer = null;
         var oldValue:String = null;
         var i:int = 0;
         if(field != null)
         {
            for each(oldValue in oldValues)
            {
               if(field.text.indexOf(oldValue) >= 0)
               {
                  field.text = field.text.replace(oldValue,newValue);
               }
            }
            return;
         }
         container = display as DisplayObjectContainer;
         if(container != null)
         {
            while(i < container.numChildren)
            {
               this.replaceDisplayText(container.getChildAt(i),oldValues,newValue);
               i++;
            }
         }
      }
      
      public function initEvent(mainUI:MainUI) : *
      {
         this.saveData_btn.addEventListener(MouseEvent.CLICK,Game.uiGroup.saveData);
      }
      
      public function fleshData() : *
      {
         if(this.developerTestButton!=null) this.developerTestButton.visible=MainUI.DEVELOPER_TEST_ENABLED;
         if(MainUI.developerSessionActive && Game.gameState=="no") Game.uiGroup.mainUI.finishDeveloperTest();
         this.fleshBtn();
         this.refreshAutoLevelControls();
      }
      
      public function fleshBtn() : *
      {
         this.removeRetiredEntries();
      }
      
      public function startSaveDelay() : *
      {
         this.saveData_t = -1000;
         this.saveData_btn.alpha = 1;
         this.saveData_btn.mouseEnabled = true;
         this.saveDelay_txt.visible = false;
      }
      
      private function bigBtnClick(e:*) : *
      {
         var name0:String = e.currentTarget.name.split("_btn")[0];
         if(e.currentTarget == this.arena_btn) name0 = "unconfigured";
         if(e.currentTarget == this.vip_btn) name0 = "desperationCycle";
         Game.uiGroup.show(name0);
      }
      
      public function FTimer1s() : *
      {
         var exp_str0:String = this.GD.rankAdd.getExpTime();
         var expMul:int = this.GD.rankAdd.expMul;
         if(expMul == 0)
         {
            exp_str0 = "";
         }
         var sname:Array = ["双线二区","双线三区","双线一区"];
         this.sever_txt.text = "当前版本号：" + Game.versionNumber + "\n" + exp_str0;
         Game.uiGroup.gamingUI.expTime_txt.text = exp_str0;
         this.saveData_btn.alpha = 1;
         this.saveData_btn.mouseEnabled = true;
         this.saveDelay_txt.visible = false;
      }
   }
}

