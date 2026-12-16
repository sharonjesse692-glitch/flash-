package UI.main
{
   import UI._new.main._MainUI;
   import UI._new.icon.NormalAllIcon;
   import UI.exchange.DouwaUI;
   import UI.gift.AllGiftUI;
   import UI.gift.FirstPayGiftUI;
   import UI.gift.GrowGiftUI;
   import UI.gift.LeveLGiftUI;
   import UI.gift.LivenessUI;
   import UI.gift.PayEntityGift;
   import UI.gift.Prize51;
   import UI.gift.SnowExchange;
   import UI.gift.ViewGameTurntable;
   import UI.honor.HonorUI;
   import UI.rank.RankGiftUI;
   import UI.task.TaskUI;
   import UI.page.PageBox;
   import UI.change.CtrlArmsList;
   import UI.ClickEvent;
   import flash.display.Sprite;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.geom.Point;
   import flash.events.IOErrorEvent;
   import flash.events.Event;
   import flash.text.TextFieldType;
   import net.SWFLoaderManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import gameAll.data.GameData;
   
   public class MainUI extends Sprite
   {
      
      // 开发版true；正式版改为false后重新构建，隐藏入口并禁止进入测试场景。
      public static var DEVELOPER_TEST_ENABLED:Boolean = true;
      public static var developerSessionActive:Boolean = false;
      private var devSaved:Object;
      private var devOverlay:Sprite;
      private var devPanel:Sprite;
      private var devRows:Array = [];
      private var devFiltered:Array = [];
      private var devHistory:Array = [];
      private var devPage:int = 0;
      private var devPageLabel:TextField;
      private var devSearch:TextField;
      private var devStatus:TextField;
      private var devPending:Array;
      private var devLoading:Boolean = false;

      private const WORKSHOP_PAGE_SIZE:int = 30;

      private var armorDragFrom:int=-2;
      private var armorDragType:int=-1;
      private var workshopArmorEquipped:Array = [false,false,false];
      private var workshopArmorParts:Array = [];
      private var workshopArmorSlots:Array = [];
      private var workshopBagSlots:Array = [];
      private var workshopPages:Object = {coreSkill:0,armor:0};
      private var workshopBackpackItems:Object = {coreSkill:[],armor:[]};
      private var workshopPageBox:PageBox;

      private var workshopSkillSlots:Array = [];
      private var workshopSkillPreviews:Array = [];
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

      public var vehicleWorkshopUI:Sprite;
      private var testCoreSlot:Sprite;
      private var coreMenu:CtrlArmsList;
      private var corePressPoint:Point;
      private var coreDrag:Sprite;
      private var coreDragFromSlot:Boolean = false;
      private var thunderDragFrom:int = -2;
      private var projectionDragSkill:int = -1;
      private var workshopImageFiles:flash.utils.Dictionary = new flash.utils.Dictionary(true);

      public var desperationCycleUI:Sprite;
      private var reservedEntryPanels:Object = {};

      public var notice_mc:NoticeUI = new NoticeUI();
      
      public var gettingUI:GettingUI = new GettingUI();
      
      public var livenessUI:LivenessUI;
      
      public var honorUI:HonorUI;
      
      public var taskUI:TaskUI = new TaskUI();
      
      public var allGiftUI:AllGiftUI = new AllGiftUI();
      
      public var douwa_mc:DouwaUI = new DouwaUI();
      
      public var xuehua_mc:SnowExchange = new SnowExchange();
      
      public var mc_51:Prize51 = new Prize51();
      
      public var grow_mc:GrowGiftUI = new GrowGiftUI();
      
      public var conChooseUI:ConChooseUI;
      
      public var payActivityUI:PayActivityUI = new PayActivityUI();
      
      public var rankGiftUI:RankGiftUI = new RankGiftUI();
      
      public var firstPayUI:FirstPayGiftUI = new FirstPayGiftUI();
      
      public var entityGift:PayEntityGift = new PayEntityGift();
      
      public var levelGift:LeveLGiftUI = new LeveLGiftUI();
      
      public var turntable:ViewGameTurntable = new ViewGameTurntable();
      
      public var _main:_MainUI = new _MainUI();
      
      public var isSended:Boolean = false;
      
      public var isSendInt:int = 0;
      
      public var isSendInt2:int = 0;
      
      public function MainUI()
      {
         super();
         this.init();
         this.mouseEnabled = false;
      }
      
      public function init() : *
      {
         addChild(this.notice_mc);
         addChild(this.douwa_mc);
         addChild(this.xuehua_mc);
         addChild(this.mc_51);
         addChild(this.grow_mc);
         this.notice_mc.return_btn.addEventListener(MouseEvent.CLICK,this.hideNotice);
         Game.gameSprite.topUIL.addChild(this.taskUI);
         this.taskUI.visible = false;
         addChild(this.allGiftUI);
         this.allGiftUI.visible = false;
         this.livenessUI = new LivenessUI();
         addChild(this.livenessUI);
         this.livenessUI.visible = false;
         this.honorUI = new HonorUI();
         Game.gameSprite.topUIL.addChild(this.honorUI);
         addChild(this.conChooseUI);
         this.conChooseUI.visible = false;
         addChild(this.payActivityUI);
         this.payActivityUI.visible = false;
         addChild(this.rankGiftUI);
         this.rankGiftUI.visible = false;
         addChild(this.firstPayUI);
         this.firstPayUI.visible = false;
         addChild(this.entityGift);
         this.entityGift.visible = false;
         addChild(this.levelGift);
         this.levelGift.visible = false;
         addChild(this.turntable);
         this.turntable.visible = false;
         addChildAt(this._main,0);
         this._main.initEvent(this);
         this.hideAll();
         this.startSaveDelay();
      }
      
      public function sendGiftOldPlayer() : void
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      private function getOldGift() : void
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function fleshData() : *
      {
         this._main.fleshData();
      }
      
      public function showGiftExchange(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showXuehuaExchange(e:* = null) : *
      {
         this.xuehua_mc.show();
      }
      
      public function showGift_51(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showGrow(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function volumeClick(e:*) : *
      {
      }
      
      public function showHonor(e:* = null, label0:String = "ac") : *
      {
         this.honorUI.visible = true;
         this.honorUI.showLabel(label0);
         if(this.honorUI.ac.labelList.small_arr.length == 0)
         {
            this.honorUI.ac.labelList.chooseLabel(0,0);
         }
         this.hide();
      }
      
      public function showTurnTableUI(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showLevelGiftUI(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showPayEntityGiftUI(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showPayActivityUI(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      // 新系统独立入口；暂不连接旧竞技场或会员逻辑。
      public function enterDeveloperTest(e:* = null) : void
      {
         if(developerSessionActive && Game.gameState=="no") this.finishDeveloperTest();
         if(!DEVELOPER_TEST_ENABLED || developerSessionActive || Game.gameState != "no") return;
         this.devSaved = {};
         for each(var key0:String in ["nowDifficult","nowGameLevel","nowGameEnemyLevel","nowLife","gameTime","nowGetExp","nowGCoin","nowScore","nowAchieve","nowKillNum","bulletNum","hitBulletNum","nowHurtNum","lifeRateB","lifeRateB2"])
         {
            this.devSaved[key0] = Game.gameData[key0];
         }
         developerSessionActive = true;
         Game.gameData.nowDifficult = 0;
         this.devHistory = [];
         Game.eventGroup.chosenLevel(0,"developerTest");
      }

      public function showDeveloperOverlay() : void
      {
         if(!DEVELOPER_TEST_ENABLED || !developerSessionActive || Game.LG.state != "developerTest") return;
         if(this.devOverlay != null && this.devOverlay.parent != null)
         {
            if(this.devPanel.visible) { Game.eventGroup.pauseGame(); Game.ME.showMouse(); }
            return;
         }
         if(this.devOverlay == null) this.createDeveloperOverlay();
         Game.gameSprite.goHomeL.addChild(this.devOverlay);
         this.devOverlay.visible = true;
         this.devPanel.visible = true;
         this.devOverlay.addEventListener(Event.ENTER_FRAME,this.devOverlayTimer);
         Game.eventGroup.pauseGame();
         Game.ME.showMouse();
         this.devStatus.text="打开面板时暂停；收起后开始战斗。";
         this.refreshDeveloperList();
      }

      private function createDeveloperOverlay() : void
      {
         this.devOverlay = new Sprite();
         this.devOverlay.addChild(this.devButton("召唤面板",280,8,110,this.toggleDeveloperPanel));
         this.devOverlay.addChild(this.devButton("清空敌怪",398,8,110,this.clearDeveloperEnemies));
         this.devOverlay.addChild(this.devButton("退出测试",516,8,110,this.exitDeveloperTest));
         this.devOverlay.addChild(this.devButton("记录",634,8,70,this.showDeveloperHistory));
         this.workshopText(this.devOverlay,"开发测试 · 等级固定1 · 不保存",280,38,260,24,12,0xFFFF00);
         this.devPanel = new Sprite();
         this.devPanel.x = 550; this.devPanel.y = 48;
         this.drawWorkshopFrame(this.devPanel,0,0,390,456);
         this.workshopText(this.devPanel,"敌怪召唤（点击名称）",12,9,350,24,16,0xFFFF00);
         this.devSearch = this.workshopText(this.devPanel,"",12,39,364,26,14,0xFFFFFF);
         this.devSearch.type = TextFieldType.INPUT;
         this.devSearch.mouseEnabled = true; this.devSearch.selectable = true;
         this.devSearch.background = true; this.devSearch.backgroundColor = 0x102F40;
         this.devSearch.border = true; this.devSearch.borderColor = 0x2986AA;
         this.devSearch.addEventListener(Event.CHANGE,this.developerSearchChanged);
         this.devRows = [];
         for(var i:int = 0; i < 9; i++)
         {
            var row0:Sprite = this.devButton("",12,73+i*28,364,this.developerRowClick);
            row0.name = String(i);
            this.devPanel.addChild(row0); this.devRows.push(row0);
         }
         this.devPanel.addChild(this.devButton("上一页",12,331,90,this.developerPrevious));
         this.devPanel.addChild(this.devButton("下一页",286,331,90,this.developerNext));
         this.devPageLabel = this.workshopText(this.devPanel,"",116,335,165,24,13,0xA6D8EB);
         this.devStatus = this.workshopText(this.devPanel,"打开面板时暂停；收起后开始战斗。",12,367,364,74,12,0xC3EAF5);
         this.devStatus.wordWrap = true;
         this.devStatus.selectable = true; this.devStatus.mouseEnabled = true;
         this.devOverlay.addChild(this.devPanel);
         this.devFiltered = Game.defineGroup.enemyNameList.concat();
      }

      private function devButton(label0:String, x0:Number, y0:Number, width0:Number, callback0:Function) : Sprite
      {
         var button0:Sprite = new Sprite();
         button0.x=x0; button0.y=y0; button0.mouseChildren=false; button0.buttonMode=true;
         button0.graphics.lineStyle(1,0x2986AA);
         button0.graphics.beginFill(0x0C3042); button0.graphics.drawRect(0,0,width0,24); button0.graphics.endFill();
         this.workshopText(button0,label0,6,2,width0-10,23,13,0xFFFFFF).name="label";
         button0.addEventListener(MouseEvent.CLICK,callback0);
         button0.addEventListener(MouseEvent.ROLL_OVER,this.devButtonOver);
         button0.addEventListener(MouseEvent.ROLL_OUT,this.devButtonOut);
         return button0;
      }

      private function devButtonOver(e:MouseEvent) : void { (e.currentTarget as Sprite).alpha=0.7; }
      private function devButtonOut(e:MouseEvent) : void { (e.currentTarget as Sprite).alpha=1; }

      private function toggleDeveloperPanel(e:* = null) : void
      {
         if(this.devLoading) return;
         this.devPanel.visible = !this.devPanel.visible;
         if(this.devPanel.visible) { Game.eventGroup.pauseGame(); Game.ME.showMouse(); }
         else { Game.stage0.focus = Game.stage0; Game.eventGroup.resumeGame(); }
      }

      private function developerSearchChanged(e:Event) : void
      {
         var query0:String = this.devSearch.text.toLowerCase();
         this.devFiltered = [];
         for each(var entry0:Array in Game.defineGroup.enemyNameList)
         {
            if(String(entry0[0]).toLowerCase().indexOf(query0)>=0 || String(entry0[1]).toLowerCase().indexOf(query0)>=0) this.devFiltered.push(entry0);
         }
         this.devPage = 0; this.refreshDeveloperList();
      }

      private function refreshDeveloperList() : void
      {
         var count0:int = this.devFiltered.length;
         this.devPageLabel.text = (this.devPage+1)+" / "+Math.max(1,Math.ceil(count0/9))+"  共"+count0+"种";
         for(var i:int=0;i<9;i++)
         {
            var index0:int=this.devPage*9+i;
            var row0:Sprite=this.devRows[i];
            row0.visible=index0<count0;
            if(row0.visible)
            {
               var entry0:Array=this.devFiltered[index0];
               (row0.getChildByName("label") as TextField).text=String(entry0[0])+"  Lv.1  ["+entry0[1]+"]";
               if(entry0[1]=="LightingBall" || entry0[1]=="SevenBall" || entry0[1]=="sax_14k") (row0.getChildByName("label") as TextField).text="[缺资源] "+(row0.getChildByName("label") as TextField).text;
            }
         }
      }

      private function developerPrevious(e:* = null) : void
      {
         if(this.devLoading) return;
         this.devPage=Math.max(0,this.devPage-1); this.refreshDeveloperList();
      }
      private function developerNext(e:* = null) : void
      {
         if(this.devLoading) return;
         this.devPage=Math.min(Math.max(0,Math.ceil(this.devFiltered.length/9)-1),this.devPage+1); this.refreshDeveloperList();
      }

      private function developerRowClick(e:MouseEvent) : void
      {
         if(!DEVELOPER_TEST_ENABLED || !developerSessionActive || this.devLoading) return;
         var index0:int=this.devPage*9+int(e.currentTarget.name);
         if(index0<0 || index0>=this.devFiltered.length) return;
         this.devPending=this.devFiltered[index0];
         var id0:String=String(this.devPending[1]);
         if(id0=="LightingBall" || id0=="SevenBall" || id0=="sax_14k")
         {
            this.recordDeveloperSpawn("缺少独立动画资源，未生成："+this.devPending[0]); return;
         }
         if(Game.BG.getLiveEnemy().length+Game.BG.GundamFunnel_arr.length>=30) { this.devStatus.text="场上最多30个敌怪，请先清场。"; return; }
         if(id0=="GundamFunnel") { this.spawnDeveloperEnemy(); return; }
         this.devLoading=true;
         this.devStatus.text="正在加载 "+this.devPending[0]+"……";
         Game.swfLoaderManager.addEventListener(Event.COMPLETE,this.developerEnemyLoaded);
         Game.swfLoaderManager.addEventListener(SWFLoaderManager.CRITICAL_LOAD_FAILED,this.developerEnemyFailed);
         Game.swfLoaderManager.addSWFLoader("swf/enemy/"+id0+".swf",id0,"测试敌怪");
         Game.swfLoaderManager.startLoad();
      }

      private function developerEnemyLoaded(e:Event) : void
      {
         this.removeDeveloperLoadListeners();
         if(developerSessionActive) this.spawnDeveloperEnemy();
      }
      private function developerEnemyFailed(e:Event) : void
      {
         this.removeDeveloperLoadListeners();
         if(developerSessionActive) this.recordDeveloperSpawn("资源加载失败："+this.devPending[0]);
      }
      private function removeDeveloperLoadListeners() : void
      {
         Game.swfLoaderManager.removeEventListener(Event.COMPLETE,this.developerEnemyLoaded);
         Game.swfLoaderManager.removeEventListener(SWFLoaderManager.CRITICAL_LOAD_FAILED,this.developerEnemyFailed);
         this.devLoading=false;
      }

      private function spawnDeveloperEnemy() : void
      {
         if(!developerSessionActive || Game.LG.state!="developerTest") return;
         var b0:* = null;
         var id0:String=String(this.devPending[1]);
         try
         {
            if(id0=="GundamFunnel") b0=Game.BG.addGundamFunnel();
            else if(id0=="Satellite_small") b0=Game.BG.addSmallSatellite();
            else if(id0=="Engineers") b0=Game.BG.addEngineers();
            else b0=Game.BG.getUnit(String(this.devPending[0]));
            if(b0==null) throw new Error("没有创建入口");
            b0.x=Math.min(4450,Game.BG.hero.img.x+300);
            b0.y=Game.BGHit.getMinY(b0.img.x)-30;
            if(id0!="GundamFunnel")
            {
               if(b0.define.isAir()) b0.y-=180;
               Game.eventGroup.bodyAdd(b0,0,false);
               if(b0.hasOwnProperty("we_AI") && b0.we_AI!=null) b0.we_AI.enabled=false;
               for each(var arr0:Array in [Game.BG.weLand_arr,Game.BG.weAir_arr])
               {
                  var i0:int=arr0.indexOf(b0);
                  if(i0>=0) { arr0.splice(i0,1); Game.BG.Ostrich_arr.push(b0); }
               }
               b0.ai.attackBody(Game.BG.hero);
            }
            else b0.define.setLevel(0);
            this.recordDeveloperSpawn("已召唤 "+this.devPending[0]+" Lv.1  生命"+int(b0.define.maxLife)+" 攻击基数"+int(b0.define.hurt_0));
            Game.eventGroup.pauseGame();
         }
         catch(error:Error)
         {
            if(b0!=null && b0.hasOwnProperty("toDie")) { try { b0.toDie(); } catch(ignored:*) {} }
            try { Game.BG.clearAllEnemy(); Game.BG.delAllLifeBar(); } catch(clearError:*) {}
            this.recordDeveloperSpawn("召唤失败，已尝试清场 "+this.devPending[0]+"："+error.message);
         }
      }

      private function recordDeveloperSpawn(message0:String) : void
      {
         this.devHistory.push(message0);
         if(this.devHistory.length>100) this.devHistory.shift();
         this.devStatus.text=message0+"\n本次记录 "+this.devHistory.length+" 条；收起面板后战斗。";
         trace("[developer-test] "+message0);
      }

      private function clearDeveloperEnemies(e:* = null) : void
      {
         if(!developerSessionActive || this.devLoading) return;
         Game.BG.clearAllEnemy(); Game.BG.delAllLifeBar();
         this.recordDeveloperSpawn("已清空敌怪和子弹；不发放奖励。");
      }

      private function devOverlayTimer(e:Event) : void
      {
         if(!developerSessionActive) return;
         if(Game.gameState=="no") { this.finishDeveloperTest(); return; }
         if(!this.devPanel.visible && this.devOverlay.parent!=null) this.devOverlay.parent.setChildIndex(this.devOverlay,this.devOverlay.parent.numChildren-1);
      }

      public function exitDeveloperTest(e:* = null) : void
      {
         if(!developerSessionActive) return;
         if(this.devLoading) { this.removeDeveloperLoadListeners(); Game.swfLoaderManager.stopLoad(); }
         Game.eventGroup.closeLevel(false,true,false);
         this.finishDeveloperTest();
         Game.uiGroup.show("startGame");
      }

      public function finishDeveloperTest() : void
      {
         if(!developerSessionActive) return;
         if(this.devOverlay!=null)
         {
            this.devOverlay.removeEventListener(Event.ENTER_FRAME,this.devOverlayTimer);
            if(this.devOverlay.parent!=null) this.devOverlay.parent.removeChild(this.devOverlay);
         }
         this.removeDeveloperLoadListeners();
         Game.LG.state="normal";
         if(this.devSaved!=null) for(var key0:String in this.devSaved) Game.gameData[key0]=this.devSaved[key0];
         this.devSaved=null;
         developerSessionActive=false;
         this.devPending=null;
      }

      public function getDeveloperSpawnHistory() : Array { return this.devHistory.concat(); }

      private function showDeveloperHistory(e:* = null) : void
      {
         this.devPanel.visible=true; Game.eventGroup.pauseGame(); Game.ME.showMouse();
         this.devStatus.text=this.devHistory.length==0 ? "暂无召唤记录。" : this.devHistory.join("\n");
         this.devStatus.scrollV=this.devStatus.maxScrollV;
      }

      public function showVehicleWorkshop() : void
      {
         if(this.vehicleWorkshopUI == null)
         {
            this.vehicleWorkshopUI = this.createVehicleWorkshop();
            Game.gameSprite.topUIL.addChild(this.vehicleWorkshopUI);
         }
         this.refreshTestCore();
         this.refreshWorkshopState();
         this.refreshWorkshopArmor();
         this.selectWorkshopBackpackPage(this.workshopPages[this.workshopBackpackType]);
         this.vehicleWorkshopUI.visible = true;
      }

      public function showDesperationCycle() : void
      {
         if(this.desperationCycleUI == null)
         {
            this.desperationCycleUI = this.createFuturePanel("高难  绝境轮回","高难模式功能筹备中。",0xFF9900);
            Game.gameSprite.topUIL.addChild(this.desperationCycleUI);
         }
         this.desperationCycleUI.visible = true;
      }

      
      public function showCompanionPanel() : void
      {
         if(!Game.gameData.lieutenantUnlocked) { Game.uiGroup.checkTip.showCheck2("需要使用【副官作战协议】激活副官系统。\n测试协议可在商城道具页购买，售价1000G币。",2); return; }
         Game.uiGroup._changeUI.configureCompanion(true);
         Game.uiGroup._changeUI.visible=true;
         Game.uiGroup.allback.showInfo();
         Game.uiGroup._changeUI.fleshData();
      }

      public function showReservedEntry(id0:String) : void
      {
         if(id0=="lieutenantSystem") { this.showCompanionPanel(); return; }
         var titles0:Object = {lieutenantSystem:"副官系统",itemCatalog:"物品图鉴",unconfigured:"未配置"};
         var descriptions0:Object = {lieutenantSystem:"副官系统筹备中，后续用于副官配置与出战。",itemCatalog:"物品图鉴筹备中，后续用于查询物品资料与获取途径。",unconfigured:"此入口暂未配置。"};
         if(!titles0.hasOwnProperty(id0)) return;
         if(this.reservedEntryPanels[id0] == null)
         {
            this.reservedEntryPanels[id0] = this.createFuturePanel(titles0[id0],descriptions0[id0],0xFFFF00);
            Game.gameSprite.topUIL.addChild(this.reservedEntryPanels[id0]);
         }
         this.reservedEntryPanels[id0].visible = true;
      }

      public function hideFuturePanels() : void
      {
         for each(var reserved0:Sprite in this.reservedEntryPanels) reserved0.visible = false;
         this.hideCoreMenu();
         this.cancelCoreDrag();
         if(Game.uiGroup != null && Game.uiGroup.tipBox != null) Game.uiGroup.tipBox.hide();
         if(this.vehicleWorkshopUI != null) this.vehicleWorkshopUI.visible = false;
         if(this.desperationCycleUI != null) this.desperationCycleUI.visible = false;
      }

      // PSD素材原尺寸使用，分区铺满内容区；新系统状态只存在于本页面。
      public function configureVehicleWorkshop(skillSlots:int, energyUsed:Number = -1, energyLimit:Number = -1, loadUsed:Number = -1, loadLimit:Number = -1) : void
      {
         this.workshopSlotCount = Math.max(0,Math.min(4,skillSlots));
         this.workshopEnergyUsed = energyUsed;
         this.workshopEnergyLimit = energyLimit;
         this.workshopLoadUsed = loadUsed;
         this.workshopLoadLimit = loadLimit;
         if(this.vehicleWorkshopUI != null) this.refreshWorkshopState();
      }

      public function canWorkshopEquipSkill(energyCost:Number) : Boolean
      {
         return energyCost >= 0 && this.workshopEnergyUsed >= 0 && this.workshopEnergyLimit >= 0 && this.workshopEnergyUsed + energyCost <= this.workshopEnergyLimit;
      }

      public function canWorkshopEquipArmor(loadCost:Number) : Boolean
      {
         return loadCost >= 0 && this.workshopLoadUsed >= 0 && this.workshopLoadLimit >= 0 && this.workshopLoadUsed + loadCost <= this.workshopLoadLimit;
      }

      public function isWorkshopSkillSlotOpen(index0:int) : Boolean
      {
         return index0 >= 0 && index0 < 4 && this.workshopSlotCount >= 0 && index0 >= 4 - this.workshopSlotCount;
      }

      // 装甲状态顺序：前装甲、核心装甲、后装甲；默认均未装备。
      public function setWorkshopArmorEquipment(frontEquipped:Boolean, coreEquipped:Boolean, rearEquipped:Boolean) : void
      {
         this.workshopArmorEquipped = [frontEquipped,coreEquipped,rearEquipped];
         if(this.vehicleWorkshopUI != null) this.refreshWorkshopArmor();
      }

      private function refreshWorkshopArmor() : void
      {
         var i:int = 0;
         var part0:Sprite = null;
         for(i = 0; i < 3; i++)
         {
            part0 = this.workshopArmorParts[i];
            part0.getChildByName("equipped").visible = this.workshopArmorEquipped[i];
            part0.getChildByName("unequipped").visible = !this.workshopArmorEquipped[i];
            (this.workshopArmorSlots[i].getChildByName("tip") as TextField).text = ["前装甲","核心装甲","后装甲"][i] + (this.workshopArmorEquipped[i] ? "：已装备" : "：未装备") + "；装备仅检查负载点数";
         }
      }

      // 每个背包固定10页，每页30格；新物品系统通过此接口提供数据。
      public function setWorkshopBackpackItems(type0:String, items0:Array) : Boolean
      {
         if(type0 != "coreSkill" && type0 != "armor") return false;
         if(items0 == null || items0.length > this.WORKSHOP_PAGE_SIZE * 10) return false;
         this.workshopBackpackItems[type0] = items0.concat();
         if(this.vehicleWorkshopUI != null) this.refreshWorkshopBackpack();
         return true;
      }

      public function gotoWorkshopBackpackPage(page0:int) : void
      {
         if(page0 < 1 || page0 > 10) return;
         this.workshopPages[this.workshopBackpackType] = page0 - 1;
         if(this.workshopPageBox != null) this.selectWorkshopBackpackPage(page0 - 1);
      }

      private function selectWorkshopBackpackPage(page0:int) : void
      {
         // 原控件只逐页滚动数字窗口；切换分类时先定位到目标页附近。
         this.workshopPageBox.firstPage = Math.max(0,Math.min(this.workshopPageBox.totalPage - this.workshopPageBox.maxPage,page0 - int(this.workshopPageBox.maxPage / 2)));
         this.workshopPageBox.gotoPage(page0);
      }

      private function workshopPageChanged() : void
      {
         this.workshopPages[this.workshopBackpackType] = this.workshopPageBox.nowPage;
         this.refreshWorkshopBackpack();
      }

      private function refreshWorkshopBackpack() : void
      {
         var i:int = 0;
         var index0:int = 0;
         var item0:* = null;
         var name0:String = "";
         var slot0:Sprite = null;
         var items0:Array = this.workshopBackpackItems[this.workshopBackpackType];
         var page0:int = this.workshopPages[this.workshopBackpackType];
         var label0:TextField = this.vehicleWorkshopUI.getChildByName("bagTitle") as TextField;
         label0.text = (this.workshopBackpackType == "armor" ? "装甲" : "芯核·技能") + "  " + (page0 + 1) + "/10";
         for(i = 0; i < this.WORKSHOP_PAGE_SIZE; i++)
         {
            index0 = page0 * this.WORKSHOP_PAGE_SIZE + i;
            slot0 = this.workshopBagSlots[i];
            item0 = index0 < items0.length ? items0[index0] : null;
            name0 = "";
            if(item0 != null) name0 = item0.hasOwnProperty("name") ? String(item0.name) : String(item0);
            (slot0.getChildByName("itemLabel") as TextField).text = name0;
            (slot0.getChildByName("tip") as TextField).text = name0 == "" ? "空栏位 " + (index0 + 1) : name0;
            slot0.getChildByName("hover").visible = false;
            var icon0:DisplayObject = slot0.getChildByName("testCoreIcon");
            if(icon0 != null && (item0 == null || !item0.hasOwnProperty("id") || item0.id != "test_core_v1" && !item0.hasOwnProperty("projectionSkill") && !item0.hasOwnProperty("armorType"))) slot0.removeChild(icon0);
            if(item0 != null && item0.hasOwnProperty("id") && item0.id == "test_core_v1")
            {
               this.addTestCoreImage(slot0,6,1);
               (slot0.getChildByName("itemLabel") as TextField).text = "";
               (slot0.getChildByName("itemLabel") as TextField).y = 35;
               (slot0.getChildByName("tip") as TextField).text = gameAll.data.GameData.description;
            }
            else if(item0 != null && item0.hasOwnProperty("id") && item0.hasOwnProperty("projectionSkill"))
            {
               this.workshopImage(slot0,"thunder-chip.png",8,12,"testCoreIcon");
               (slot0.getChildByName("itemLabel") as TextField).text="";
               (slot0.getChildByName("tip") as TextField).text=Game.gameData.projectionDescription(int(item0.projectionSkill));
            }
            else if(item0!=null && item0.hasOwnProperty("armorType"))
            {
               this.workshopImage(slot0,"armor-item-"+item0.armorType+".png",5,5,"testCoreIcon");
               (slot0.getChildByName("itemLabel") as TextField).text="";
            }
            else (slot0.getChildByName("itemLabel") as TextField).y = 17;
         }
         if(this.workshopHintText != null) this.workshopHintText.text = "";
      }

      private function addTestCoreImage(parent0:Sprite, x0:Number, y0:Number) : void
      {
         var loader0:Loader = this.workshopImage(parent0,"test-core.png",x0,y0,"testCoreIcon");
         loader0.scaleX = 0.6; loader0.scaleY = 0.6;
      }

      public function refreshTestCore() : void
      {
         var items0:Array = this.workshopBackpackItems.coreSkill;
         var kept0:Array = [];
         for each(var item0:* in items0)
         {
            if(item0 == null || !item0.hasOwnProperty("id") || item0.id != "test_core_v1" && !item0.hasOwnProperty("projectionSkill")) kept0.push(item0);
         }
         for(var coreIndex0:int = Game.gameData.testCoreCount - (Game.gameData.testCoreEquipped ? 1 : 0) - 1; coreIndex0 >= 0; coreIndex0--) kept0.unshift({id:"test_core_v1",name:"测试芯核",instanceIndex:coreIndex0});
         for(var skillIndex0:int=0;skillIndex0<6;skillIndex0++)
         {
            for(var owned0:int=int(Game.gameData.projectionCounts[skillIndex0])-Game.gameData.projectionEquippedCount(skillIndex0)-1;owned0>=0;owned0--) kept0.push({id:GameData.projectionDefinitions[skillIndex0].id,name:GameData.projectionDefinitions[skillIndex0].name,projectionSkill:skillIndex0});
         }
         this.workshopBackpackItems.coreSkill = kept0;
         var armorBag0:Array=[];
         for(var armorType0:int=0;armorType0<6;armorType0++)
            for(var armorN0:int=0;armorN0<int(Game.gameData.armorCounts[armorType0])-Game.gameData.armorEquippedCount(armorType0);armorN0++) armorBag0.push({id:"armor_test_"+armorType0,name:GameData.armorNames[armorType0],armorType:armorType0});
         this.workshopBackpackItems.armor=armorBag0;
         this.configureVehicleWorkshop(Game.gameData.testCoreEquipped ? 4 : 0,Game.gameData.projectionEquippedCount(),Game.gameData.testCoreEquipped ? 99 : 0,Game.gameData.getWeaponLoadUsed(),Game.gameData.getWeaponLoadLimit());
         if(this.vehicleWorkshopUI == null) return;
         var old0:DisplayObject = this.testCoreSlot.getChildByName("testCoreIcon");
         if(old0 != null && !Game.gameData.testCoreEquipped) this.testCoreSlot.removeChild(old0);
         if(Game.gameData.testCoreEquipped) this.addTestCoreImage(this.testCoreSlot,15,20);
         (this.testCoreSlot.getChildByName("tip") as TextField).text = Game.gameData.testCoreEquipped ? gameAll.data.GameData.description + "；拖回背包卸载" : "未装载芯核；将背包芯核拖到此处装载";
         this.setWorkshopArmorEquipment(int(Game.gameData.armorSlots[0])>=0,int(Game.gameData.armorSlots[1])>=0,int(Game.gameData.armorSlots[2])>=0);
         for(var armorSlot0:int=0;armorSlot0<3;armorSlot0++)
         {
            var armorBox0:Sprite=this.workshopArmorSlots[armorSlot0];
            var armorOld0:DisplayObject=armorBox0.getChildByName("armorIcon");
            if(armorOld0!=null && int(Game.gameData.armorSlots[armorSlot0])<0) armorBox0.removeChild(armorOld0);
            if(int(Game.gameData.armorSlots[armorSlot0])>=0) this.workshopImage(armorBox0,"armor-item-"+Game.gameData.armorSlots[armorSlot0]+".png",4,4,"armorIcon");
         }
         this.refreshWorkshopBackpack();
      }

      private function showCoreMenu(x0:Number, y0:Number) : void
      {
         if(this.coreMenu == null)
         {
            this.coreMenu = new CtrlArmsList();
            this.coreMenu.addEventListener(ClickEvent.ON_CLICK,this.coreMenuClick);
            Game.gameSprite.goHomeL.addChild(this.coreMenu);
         }
         this.coreMenu.fleshName([3]);
         this.coreMenu.visible = true;
         var point0:Point = Game.gameSprite.goHomeL.globalToLocal(new Point(x0,y0));
         this.coreMenu.x = Math.min(point0.x,Game.stageWidth - this.coreMenu.width);
         this.coreMenu.y = Math.min(point0.y,460 - this.coreMenu.height);
         Game.stage0.addEventListener(MouseEvent.MOUSE_DOWN,this.coreMenuOutside,true);
      }

      private function coreMenuOutside(e:MouseEvent) : void
      {
         if(this.coreMenu != null && !this.coreMenu.hitTestPoint(e.stageX,e.stageY,true)) this.hideCoreMenu();
      }

      private function hideCoreMenu() : void
      {
         if(this.coreMenu == null) return;
         this.coreMenu.visible = false;
         Game.stage0.removeEventListener(MouseEvent.MOUSE_DOWN,this.coreMenuOutside,true);
      }

      private function coreMenuClick(e:ClickEvent) : void
      {
         this.hideCoreMenu();
         if(e.index != 3 || Game.gameState != "no") return;
         Game.uiGroup.checkTip.showCheck("你确定要卖出 <font color='#FFFF00'>测试芯核</font> 吗？\n出售价格为：<font color='#FFFF00'>1000</font> G币。",this.sellOneTestCore);
      }

      private function sellOneTestCore() : void
      {
         if(Game.gameState != "no" || Game.gameData.testCoreCount - (Game.gameData.testCoreEquipped ? 1 : 0) < 1) return;
         Game.gameData.testCoreCount--;
         Game.gameData.addCoin(1000);
         Game.SG.playSound("sellItems");
         this.refreshTestCore();
         Game.uiGroup.infoUI.fleshData();
         Game.uiGroup.saveDataNoUI("出售测试芯核");
      }

      private function isCoreBagSlot(slot0:Sprite) : Boolean
      {
         if(this.workshopBackpackType != "coreSkill" || slot0.name.indexOf("bagSlot") != 0) return false;
         var index0:int = this.workshopPages.coreSkill * this.WORKSHOP_PAGE_SIZE + int(slot0.name.replace("bagSlot",""));
         var items0:Array = this.workshopBackpackItems.coreSkill;
         return index0 < items0.length && items0[index0] != null && items0[index0].hasOwnProperty("id") && items0[index0].id == "test_core_v1";
      }

      private function beginCoreDrag(e:MouseEvent) : void
      {
         var slot0:Sprite = e.currentTarget as Sprite;
         if(Game.gameState != "no" || this.coreDrag != null) return;
         var armorSlot0:int=this.workshopArmorSlots.indexOf(slot0);
         var armorType0:int=this.armorBagType(slot0);
         if(armorSlot0>=0 || armorType0>=0) { this.beginArmorDrag(e,armorSlot0,armorType0); return; }
         if(this.isThunderBagSlot(slot0) || slot0.name.indexOf("skillSlot") == 0)
         {
            this.beginThunderDrag(e); return;
         }
         this.thunderDragFrom=-2;
         this.coreDragFromSlot = slot0 == this.testCoreSlot;
         if(this.coreDragFromSlot ? !Game.gameData.testCoreEquipped : !this.isCoreBagSlot(slot0)) return;
         this.hideCoreMenu();
         this.corePressPoint = new Point(e.stageX,e.stageY);
         Game.uiGroup.tipBox.hide();
         this.coreDrag = new Sprite();
         this.coreDrag.mouseEnabled = false; this.coreDrag.mouseChildren = false;
         this.addTestCoreImage(this.coreDrag,-22,-22);
         Game.gameSprite.goHomeL.addChild(this.coreDrag);
         var point0:Point = Game.gameSprite.goHomeL.globalToLocal(new Point(e.stageX,e.stageY));
         this.coreDrag.x = point0.x; this.coreDrag.y = point0.y;
         this.coreDrag.startDrag(true);
         Game.stage0.addEventListener(MouseEvent.MOUSE_UP,this.endCoreDrag);
         Game.stage0.addEventListener(Event.MOUSE_LEAVE,this.cancelCoreDrag);
         Game.stage0.addEventListener(Event.DEACTIVATE,this.cancelCoreDrag);
         Game.SG.playSound("dragDown");
      }

      private function endCoreDrag(e:MouseEvent) : void
      {
         if(this.coreDrag == null) return;
         if(this.armorDragFrom != -2) { this.endArmorDrag(e); return; }
         if(this.thunderDragFrom != -2) { this.endThunderDrag(e); return; }
         var changed0:Boolean = false;
         if(Game.gameState == "no" && this.vehicleWorkshopUI != null && this.vehicleWorkshopUI.visible)
         {
            if(!this.coreDragFromSlot && !Game.gameData.testCoreEquipped && this.testCoreSlot.hitTestPoint(e.stageX,e.stageY,true))
            {
               Game.gameData.testCoreEquipped = Game.gameData.testCoreCount > 0;
               changed0 = Game.gameData.testCoreEquipped;
            }
            else if(this.coreDragFromSlot && this.workshopBackpackType == "coreSkill")
            {
               for each(var slot0:Sprite in this.workshopBagSlots)
               {
                  if(slot0.hitTestPoint(e.stageX,e.stageY,true))
                  {
                     if(Game.gameData.getWeaponLoadUsed()>Game.gameData.getWeaponLoadLimit(false))
                     {
                        Game.uiGroup.checkTip.showCheck2("请先卸下部分武器，再卸下芯核。",2);
                        break;
                     }
                     Game.gameData.testCoreEquipped = false; Game.gameData.thunderChipSlot=-1; Game.gameData.projectionSlots=[-1,-1,-1,-1]; changed0 = true; break;
                  }
               }
            }
         }
         var showMenu0:Boolean = !changed0 && !this.coreDragFromSlot && this.corePressPoint != null && Point.distance(this.corePressPoint,new Point(e.stageX,e.stageY)) < 5;
         this.cancelCoreDrag();
         if(showMenu0) this.showCoreMenu(e.stageX,e.stageY);
         if(changed0)
         {
            this.refreshTestCore();
            Game.gameData.fleshAdd_byItems();
            Game.uiGroup.infoUI.fleshData();
            Game.uiGroup.saveDataNoUI();
         }
      }

      private function cancelCoreDrag(e:Event = null) : void
      {
         if(this.coreDrag == null) return;
         Game.stage0.removeEventListener(MouseEvent.MOUSE_UP,this.endCoreDrag);
         Game.stage0.removeEventListener(Event.MOUSE_LEAVE,this.cancelCoreDrag);
         Game.stage0.removeEventListener(Event.DEACTIVATE,this.cancelCoreDrag);
         this.coreDrag.stopDrag();
         if(this.coreDrag.parent != null) this.coreDrag.parent.removeChild(this.coreDrag);
         this.coreDrag = null; this.armorDragFrom=-2; this.armorDragType=-1;
      }

      private function createVehicleWorkshop() : Sprite
      {
         var panel0:Sprite = new Sprite();
         var i:int = 0;
         var x0:Number = 0;
         var slot0:Sprite = null;
         var vehicle0:Sprite = null;
         var part0:Sprite = null;
         // 游戏内容区使用960宽坐标；下方原导航栏保持可点击。
         panel0.x = 0;
         panel0.y = 0;
         this.drawWorkshopFrame(panel0,18,72,602,166);
         this.drawWorkshopFrame(panel0,18,246,602,232);
         this.drawWorkshopFrame(panel0,634,40,310,438);
         this.workshopText(panel0,"车辆改装中心",30,36,350,28,20,0xFFFF00);
         this.workshopSkillSlots = [];
         this.workshopSkillPreviews = [];
         for(i = 0; i < 4; i++)
         {
            x0 = [50,178,402,530][i];
            slot0 = this.workshopSlot(panel0,"skill-slot.png","",x0,84,56,56,"技能芯片槽 " + (i + 1));
            slot0.name = "skillSlot" + i;
            this.workshopImage(slot0,"skill-locked.png",0,0,"locked");
            slot0.addEventListener(MouseEvent.MOUSE_DOWN,this.beginCoreDrag);
            this.workshopSkillSlots.push(slot0);
            this.workshopSkillPreviews.push(this.workshopSlot(panel0,"skill-preview" + (i + 1) + ".png","skill-preview" + (i + 1) + "-hover.png",[49,177,401,529][i],166,58,58,"技能预览 " + (i + 1)));
         }
         this.testCoreSlot = this.workshopSlot(panel0,"core.png","core-hover.png",282,110,74,88,"芯核：点击卸下已装载芯核");
         this.testCoreSlot.addEventListener(MouseEvent.MOUSE_DOWN,this.beginCoreDrag);
         vehicle0 = new Sprite();
         vehicle0.x = 105;
         vehicle0.y = 61;
         this.workshopImage(vehicle0,"vehicle-shadow.png",84,361);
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
         // 重新连接槽位与装甲部位，不拉伸PSD里的槽位或车辆图片。
         panel0.graphics.lineStyle(1,0x00BBE6,0.9);
         panel0.graphics.moveTo(226,355);
         panel0.graphics.lineTo(196,355);
         panel0.graphics.lineTo(159,394);
         panel0.graphics.moveTo(342,400);
         panel0.graphics.lineTo(345,420);
         panel0.graphics.moveTo(423,346);
         panel0.graphics.lineTo(470,346);
         panel0.graphics.lineTo(549,324);
         panel0.addChild(vehicle0);
         this.workshopArmorSlots.push(this.workshopSlot(panel0,"armor-slot-front.png","armor-slot-front-hover.png",522,270,54,54,""));
         this.workshopArmorSlots.push(this.workshopSlot(panel0,"armor-slot-core.png","armor-slot-core-hover.png",318,420,54,54,""));
         this.workshopArmorSlots.push(this.workshopSlot(panel0,"armor-slot-rear.png","armor-slot-rear-hover.png",132,394,54,54,""));
         for each(var armorSlotBox0:Sprite in this.workshopArmorSlots) armorSlotBox0.addEventListener(MouseEvent.MOUSE_DOWN,this.beginCoreDrag);
         this.workshopImage(panel0,"points.png",34,260);
         this.workshopEnergyText = this.workshopText(panel0,"",41,260,100,20,12,0xE4F6FF);
         this.workshopLoadText = this.workshopText(panel0,"",41,278,100,19,12,0xE4F6FF);
         this.workshopText(panel0,"车辆装甲",166,260,180,24,14,0xA6D8EB);
         this.workshopCoreTab = this.workshopSlot(panel0,"tab-core.png","tab-core-hover.png",644,43,68,30,"芯核与技能芯片背包");
         this.workshopCoreTab.name = "coreSkill";
         this.workshopText(this.workshopCoreTab,"芯核·技能",4,7,64,22,12,0xFFFFFF);
         this.workshopCoreTab.addEventListener(MouseEvent.CLICK,this.workshopTabClick);
         this.workshopArmorTab = this.workshopSlot(panel0,"tab-armor.png","tab-armor-hover.png",716,43,68,30,"装甲背包");
         this.workshopArmorTab.name = "armor";
         this.workshopText(this.workshopArmorTab,"装甲",19,7,48,22,12,0xFFFFFF);
         this.workshopArmorTab.addEventListener(MouseEvent.CLICK,this.workshopTabClick);
         this.workshopBagSlots = [];
         for(i = 0; i < this.WORKSHOP_PAGE_SIZE; i++)
         {
            slot0 = this.workshopSlot(panel0,"bag-slot.png","bag-slot-hover.png",644 + i % 5 * 58,84 + int(i / 5) * 60,56,56,"背包栏位");
            slot0.name = "bagSlot" + i;
            slot0.addEventListener(MouseEvent.MOUSE_DOWN,this.beginCoreDrag);
            this.workshopText(slot0,"",4,17,48,35,11,0xE4F6FF).name = "itemLabel";
            (slot0.getChildByName("itemLabel") as TextField).wordWrap = true;
            this.workshopBagSlots.push(slot0);
         }
         this.workshopText(panel0,"",794,48,140,22,12,0xA6D8EB).name = "bagTitle";
         this.workshopPageBox = new PageBox();
         this.workshopPageBox.maxPage = 5;
         this.workshopPageBox.setTotalPage(10,0,false);
         this.workshopPageBox.x = 789;
         this.workshopPageBox.y = 447;
         panel0.addChild(this.workshopPageBox);
         this.workshopPageBox.fleshFun = this.workshopPageChanged;
         this.workshopHintText = this.workshopText(panel0,"",30,480,900,17,12,0xC3EAF5);
         return panel0;
      }

      private function drawWorkshopFrame(panel0:Sprite, x0:Number, y0:Number, width0:Number, height0:Number) : void
      {
         // 沿用PSD青色切角边框，按新分区直接绘制，避免整图缩放失真。
         panel0.graphics.lineStyle(3,0x078BA6);
         panel0.graphics.beginFill(0x061A27,0.98);
         panel0.graphics.moveTo(x0 + 6,y0);
         panel0.graphics.lineTo(x0 + width0 - 6,y0);
         panel0.graphics.lineTo(x0 + width0,y0 + 6);
         panel0.graphics.lineTo(x0 + width0,y0 + height0 - 6);
         panel0.graphics.lineTo(x0 + width0 - 6,y0 + height0);
         panel0.graphics.lineTo(x0 + 6,y0 + height0);
         panel0.graphics.lineTo(x0,y0 + height0 - 6);
         panel0.graphics.lineTo(x0,y0 + 6);
         panel0.graphics.lineTo(x0 + 6,y0);
         panel0.graphics.endFill();
      }

      private function workshopText(parent0:Sprite, text0:String, x0:Number, y0:Number, w0:Number, h0:Number, size0:int, color0:uint) : TextField
      {
         var field0:TextField = new TextField();
         field0.defaultTextFormat = new TextFormat("宋体",size0,color0);
         field0.text = text0; field0.x = x0; field0.y = y0;
         field0.width = w0; field0.height = h0;
         field0.selectable = false; field0.mouseEnabled = false;
         parent0.addChild(field0);
         return field0;
      }

      private function workshopImage(parent0:Sprite, file0:String, x0:Number, y0:Number, name0:String = "") : Loader
      {
         var old0:Loader=name0=="" ? null : parent0.getChildByName(name0) as Loader;
         if(old0 != null && this.workshopImageFiles[old0]==file0) return old0;
         if(old0 != null) parent0.removeChild(old0);
         var loader0:Loader = new Loader();
         loader0.x = x0; loader0.y = y0; loader0.name = name0;
         if(name0 != "") this.workshopImageFiles[loader0]=file0;
         loader0.mouseEnabled = false; loader0.mouseChildren = false;
         loader0.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.workshopImageError);
         parent0.addChild(loader0);
         loader0.load(new URLRequest("ui/vehicle-workshop/" + file0));
         return loader0;
      }

      private function workshopImageError(e:IOErrorEvent) : void
      {
         if(this.workshopHintText != null) this.workshopHintText.text = "部分界面素材未加载，请重新构建后启动。";
      }

      private function workshopSlot(parent0:Sprite, normal0:String, hover0:String, x0:Number, y0:Number, w0:Number, h0:Number, tip0:String) : Sprite
      {
         var slot0:Sprite = new Sprite();
         var hit0:Sprite = new Sprite();
         var image0:Loader = null;
         slot0.x = x0; slot0.y = y0;
         slot0.mouseChildren = false; slot0.buttonMode = true;
         hit0.name = "hit";
         hit0.graphics.beginFill(0,0);
         hit0.graphics.drawRect(0,0,w0,h0);
         hit0.graphics.endFill();
         slot0.addChild(hit0);
         this.workshopImage(slot0,normal0,0,0,"normal");
         if(hover0 != "")
         {
            image0 = this.workshopImage(slot0,hover0,0,0,"hover");
            image0.visible = false;
         }
         this.workshopText(slot0,tip0,0,0,1,1,1,0).visible = false;
         slot0.getChildAt(slot0.numChildren - 1).name = "tip";
         slot0.addEventListener(MouseEvent.ROLL_OVER,this.workshopSlotOver);
         slot0.addEventListener(MouseEvent.ROLL_OUT,this.workshopSlotOut);
         parent0.addChild(slot0);
         return slot0;
      }

      private function workshopSlotOver(e:MouseEvent) : void
      {
         var slot0:Sprite = e.currentTarget as Sprite;
         var hover0:DisplayObject = slot0.getChildByName("hover");
         if(hover0 != null) hover0.visible = true;
         var armorType0:int=this.armorBagType(slot0);
         var armorIndex0:int=this.workshopArmorSlots.indexOf(slot0);
         if(armorIndex0>=0) armorType0=int(Game.gameData.armorSlots[armorIndex0]);
         if(this.coreDrag==null && armorType0>=0)
         {
            Game.uiGroup.itemsTip.showArmor(armorType0);
            Game.uiGroup.itemsTip.visible=true;
            var armorPoint0:Point=slot0.localToGlobal(new Point());
            Game.uiGroup.tipBox.showDialog(Game.uiGroup.itemsTip,slot0,armorPoint0.x,armorPoint0.y,-1);
         }
         else if(this.coreDrag == null && ((slot0 == this.testCoreSlot && Game.gameData.testCoreEquipped) || this.isCoreBagSlot(slot0)))
         {
            Game.uiGroup.itemsTip.showTestCore(slot0 == this.testCoreSlot);
            Game.uiGroup.itemsTip.visible = true;
            var point0:Point = slot0.localToGlobal(new Point());
            Game.uiGroup.tipBox.showDialog(Game.uiGroup.itemsTip,slot0,point0.x,point0.y,-1);
            this.workshopHintText.text = "";
         }
         else if(this.coreDrag == null && (this.isThunderBagSlot(slot0) || slot0.getChildByName("thunderSkill") != null || slot0.getChildByName("thunderPreview") != null))
         {
            var tipSkill0:int=this.isThunderBagSlot(slot0) ? this.projectionBagSkill(slot0) : -1;
            if(tipSkill0<0) for(var ti0:int=0;ti0<4;ti0++) if(slot0 == this.workshopSkillSlots[ti0] || slot0 == this.workshopSkillPreviews[ti0]) tipSkill0=Game.gameData.projectionAtSlot(ti0);
            Game.uiGroup.itemsTip.showProjectionChip(tipSkill0);
            Game.uiGroup.itemsTip.visible=true;
            var thunderPoint0:Point=slot0.localToGlobal(new Point());
            Game.uiGroup.tipBox.showDialog(Game.uiGroup.itemsTip,slot0,thunderPoint0.x,thunderPoint0.y,-1);
         }
         else this.workshopHintText.text = (slot0.getChildByName("tip") as TextField).text;
      }

      private function workshopSlotOut(e:MouseEvent) : void
      {
         Game.uiGroup.tipBox.hide();
         var slot0:Sprite = e.currentTarget as Sprite;
         var hover0:DisplayObject = slot0.getChildByName("hover");
         if(hover0 != null) hover0.visible = false;
         this.workshopHintText.text = "";
      }

      private function workshopTabClick(e:MouseEvent) : void
      {
         this.workshopBackpackType = e.currentTarget.name;
         this.selectWorkshopBackpackPage(this.workshopPages[this.workshopBackpackType]);
         this.workshopCoreTab.alpha = this.workshopBackpackType == "coreSkill" ? 1 : 0.65;
         this.workshopArmorTab.alpha = this.workshopBackpackType == "armor" ? 1 : 0.65;
      }

      private function refreshWorkshopState() : void
      {
         var i:int = 0;
         var slot0:Sprite = null;
         var open0:Boolean = false;
         for(i = 0; i < 4; i++)
         {
            slot0 = this.workshopSkillSlots[i];
            open0 = this.isWorkshopSkillSlotOpen(i);
            slot0.mouseEnabled = open0;
            slot0.buttonMode = open0;
            slot0.getChildByName("locked").visible = !open0;
            var chipArt0:DisplayObject=slot0.getChildByName("thunderSkill");
            if(chipArt0 != null && Game.gameData.projectionAtSlot(i)<0) slot0.removeChild(chipArt0);
            if(Game.gameData.projectionAtSlot(i)>=0) this.workshopImage(slot0,"thunder-chip.png",8,12,"thunderSkill");
            var preview0:Sprite=this.workshopSkillPreviews[i];
            var previewArt0:DisplayObject=preview0.getChildByName("thunderPreview");
            if(previewArt0 != null && Game.gameData.projectionAtSlot(i)<0) preview0.removeChild(previewArt0);
            if(Game.gameData.projectionAtSlot(i)>=0)
            {
               var previewLoader0:Loader=this.workshopImage(preview0,"projection-preview-"+Game.gameData.projectionAtSlot(i)+".png",4,4,"thunderPreview");
               previewLoader0.contentLoaderInfo.addEventListener(Event.COMPLETE,this.fitThunderPreview);
            }
            (preview0.getChildByName("tip") as TextField).text=Game.gameData.projectionAtSlot(i)>=0 ? Game.gameData.projectionDescription(Game.gameData.projectionAtSlot(i)) : "技能预览 "+(i+1);
            (slot0.getChildByName("tip") as TextField).text=Game.gameData.projectionAtSlot(i)>=0 ? Game.gameData.projectionDescription(Game.gameData.projectionAtSlot(i))+"；拖回背包卸下" : "技能芯片槽 "+(i+1);
         }
         this.workshopEnergyText.text = this.workshopEnergyLimit < 0 || this.workshopEnergyUsed < 0 ? "能量 未配置" : "能量 " + this.workshopEnergyUsed + "/" + this.workshopEnergyLimit;
         this.workshopLoadText.text = this.workshopLoadLimit < 0 || this.workshopLoadUsed < 0 ? "负载 未配置" : "负载 " + this.workshopLoadUsed + "/" + this.workshopLoadLimit;
         this.workshopArmorTab.alpha = this.workshopBackpackType == "armor" ? 1 : 0.65;
         this.workshopCoreTab.alpha = this.workshopBackpackType == "coreSkill" ? 1 : 0.65;
      }

      private function createFuturePanel(title0:String, message0:String, color0:uint) : Sprite
      {
         var panel0:Sprite = new Sprite();
         var titleText:TextField = new TextField();
         var messageText:TextField = new TextField();
         var back0:Sprite = new Sprite();
         var backText:TextField = new TextField();
         panel0.graphics.beginFill(0x061A27,0.98);
         panel0.graphics.lineStyle(1,0x2986AA);
         panel0.graphics.drawRect(100,60,600,390);
         panel0.graphics.endFill();
         titleText.defaultTextFormat = new TextFormat("宋体",22,color0);
         titleText.text = title0;
         titleText.x = 135; titleText.y = 88; titleText.width = 500; titleText.height = 36;
         titleText.selectable = false;
         panel0.addChild(titleText);
         messageText.defaultTextFormat = new TextFormat("宋体",16,0xD9EDF5);
         messageText.text = message0;
         messageText.x = 135; messageText.y = 155; messageText.width = 500; messageText.height = 60;
         messageText.selectable = false;
         panel0.addChild(messageText);
         back0.graphics.lineStyle(1,0x2986AA);
         back0.graphics.beginFill(0x0C3042);
         back0.graphics.drawRect(0,0,120,34);
         back0.graphics.endFill();
         backText.defaultTextFormat = new TextFormat("宋体",16,0xFFFFFF);
         backText.text = "返回主界面";
         backText.x = 12; backText.y = 6; backText.width = 110; backText.height = 26;
         back0.addChild(backText);
         back0.x = 135; back0.y = 385;
         back0.mouseChildren = false;
         back0.buttonMode = true;
         back0.addEventListener(MouseEvent.CLICK,this.futurePanelBack);
         panel0.addChild(back0);
         return panel0;
      }

      private function futurePanelBack(e:MouseEvent) : void
      {
         Game.uiGroup.show("startGame");
      }

      public function showVip(e:* = null) : *
      {
         Game.uiGroup.show("desperationCycle");
      }
      
      public function showDailySign(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showHelper(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showNotice(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function hideNotice(e:* = null) : *
      {
         this.notice_mc.visible = false;
      }
      
      public function showTask(e:* = null) : *
      {
         this.taskUI.visible = true;
         this.taskUI.fleshData_first();
         this.taskUI.challengeUI.fleshData();
         this.taskUI.collectUI.fleshData();
         this.taskUI.weekUI.fleshData();
         this.hide();
      }
      
      public function showConChooseUI(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showRankGift(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function hideRankGift(e:* = null) : *
      {
         this.rankGiftUI.visible = false;
      }
      
      public function rankGiftPan(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function showAllGift(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function affterShowAllGift() : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function gotoBBS(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function startSaveDelay() : *
      {
         this._main.startSaveDelay();
      }
      
      public function startGettingPan(e:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      private function getNowTime_affterTotalRecharged() : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function hideAll() : *
      {
         this.hideCoreMenu();
         this.cancelCoreDrag();
         if(Game.uiGroup != null && Game.uiGroup.tipBox != null) Game.uiGroup.tipBox.hide();
         this.hideNotice();
         this.livenessUI.visible = false;
         this.taskUI.visible = false;
         this.allGiftUI.visible = false;
         this.douwa_mc.hide();
         this.xuehua_mc.hide();
         this.mc_51.hide();
         this.grow_mc.Hide();
         this.honorUI.hide();
         this.conChooseUI.visible = false;
         this.payActivityUI.visible = false;
         this.hideRankGift();
         this.firstPayUI.hide();
         this.allGiftUI.hide();
      }
      
      public function hide() : *
      {
         this.visible = false;
         Game.uiGroup.allback.hideInfo();
         Game.uiGroup.allback.hidePlayerBox();
      }
      
      public function showGettingUI(event:* = null) : *
      {
      }
      
      public function showLivenessUI(event:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function getNewGift(event:* = null) : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function getNewGift2() : *
      {
         return; // 原版奖励及废弃入口退役，保留调用签名。
      }
      
      public function FTimer1s() : *
      {
         this._main.FTimer1s();
         if(Game.gameData.groupData.isZuobi())
         {
            Game.uiGroup.zuobile("修改了游戏中的数值！");
         }
      }

      private function armorBagType(slot0:Sprite) : int
      {
         if(this.workshopBackpackType!="armor" || slot0.name.indexOf("bagSlot")!=0) return -1;
         var i0:int=int(this.workshopPages.armor)*this.WORKSHOP_PAGE_SIZE+int(slot0.name.substr(7));
         var a0:Array=this.workshopBackpackItems.armor;
         return i0>=0 && i0<a0.length && a0[i0].hasOwnProperty("armorType") ? int(a0[i0].armorType) : -1;
      }
      private function beginArmorDrag(e:MouseEvent,from0:int,type0:int) : void
      {
         if(from0>=0) type0=int(Game.gameData.armorSlots[from0]);
         if(type0<0) return;
         this.hideCoreMenu(); Game.uiGroup.tipBox.hide();
         this.armorDragFrom=from0; this.armorDragType=type0;
         this.coreDrag=new Sprite(); this.coreDrag.mouseEnabled=false; this.coreDrag.mouseChildren=false;
         this.workshopImage(this.coreDrag,"armor-item-"+type0+".png",-22,-23);
         Game.gameSprite.goHomeL.addChild(this.coreDrag);
         var p0:Point=Game.gameSprite.goHomeL.globalToLocal(new Point(e.stageX,e.stageY));
         this.coreDrag.x=p0.x; this.coreDrag.y=p0.y; this.coreDrag.startDrag(true);
         Game.stage0.addEventListener(MouseEvent.MOUSE_UP,this.endCoreDrag);
         Game.stage0.addEventListener(Event.MOUSE_LEAVE,this.cancelCoreDrag);
         Game.stage0.addEventListener(Event.DEACTIVATE,this.cancelCoreDrag);
      }
      private function endArmorDrag(e:MouseEvent) : void
      {
         var changed0:Boolean=false;
         if(Game.gameState=="no" && this.vehicleWorkshopUI!=null && this.vehicleWorkshopUI.visible)
         {
            for(var i0:int=0;i0<3;i0++) if(this.workshopArmorSlots[i0].hitTestPoint(e.stageX,e.stageY,true))
            {
               changed0=Game.gameData.moveArmor(this.armorDragType,this.armorDragFrom,i0);
               if(!changed0 && this.armorDragFrom<0 && int(Game.gameData.armorSlots[i0])<0) Game.uiGroup.checkTip.showCheck2("负载点数不足，无法装备装甲。",2);
               break;
            }
            if(!changed0 && this.armorDragFrom>=0 && this.workshopBackpackType=="armor")
               for each(var slot0:Sprite in this.workshopBagSlots) if(slot0.hitTestPoint(e.stageX,e.stageY,true)) { changed0=Game.gameData.moveArmor(this.armorDragType,this.armorDragFrom,-1); break; }
         }
         this.cancelCoreDrag();
         if(changed0) { this.refreshTestCore(); Game.gameData.fleshAdd_byItems(); Game.uiGroup.infoUI.fleshData(); Game.uiGroup.saveDataNoUI("装卸车辆装甲"); }
      }
      private function fitThunderPreview(e:Event) : void
      {
         var loader0:Loader=e.currentTarget.loader;
         var scale0:Number=Math.min(50/loader0.content.width,50/loader0.content.height);
         loader0.scaleX=scale0; loader0.scaleY=scale0;
         loader0.x=(58-loader0.width)/2; loader0.y=(58-loader0.height)/2;
      }
      private function thunderDescription() : String
      {
         return "投影X雷霆：雷电降临；6道雷电每道造成芯核攻击500%伤害，保留敌方减伤。攻击结束退场。冷却30秒；装备占用能量1点，局内不消耗。";
      }
      private function isThunderBagSlot(slot0:Sprite) : Boolean { return this.projectionBagSkill(slot0)>=0; }
      private function beginThunderDrag(e:MouseEvent) : void
      {
         var slot0:Sprite=e.currentTarget as Sprite;
         var from0:int=this.isThunderBagSlot(slot0) ? -1 : int(slot0.name.replace("skillSlot",""));
         this.projectionDragSkill=from0<0 ? this.projectionBagSkill(slot0) : Game.gameData.projectionAtSlot(from0);
         if(this.projectionDragSkill<0) return;
         this.thunderDragFrom=from0;
         Game.uiGroup.tipBox.hide();
         this.coreDrag=new Sprite(); this.coreDrag.mouseEnabled=false; this.coreDrag.mouseChildren=false;
         this.workshopImage(this.coreDrag,"thunder-chip.png",-20,-12);
         Game.gameSprite.goHomeL.addChild(this.coreDrag);
         var point0:Point=Game.gameSprite.goHomeL.globalToLocal(new Point(e.stageX,e.stageY));
         this.coreDrag.x=point0.x; this.coreDrag.y=point0.y; this.coreDrag.startDrag(true);
         Game.stage0.addEventListener(MouseEvent.MOUSE_UP,this.endCoreDrag);
         Game.stage0.addEventListener(Event.MOUSE_LEAVE,this.cancelCoreDrag);
         Game.stage0.addEventListener(Event.DEACTIVATE,this.cancelCoreDrag);
      }
      private function endThunderDrag(e:MouseEvent) : void
      {
         var changed0:Boolean=false;
         if(Game.gameState == "no" && this.vehicleWorkshopUI != null && this.vehicleWorkshopUI.visible)
         {
            for(var i0:int=0;i0<4;i0++)
            {
               if(this.workshopSkillSlots[i0].hitTestPoint(e.stageX,e.stageY,true) && this.isWorkshopSkillSlotOpen(i0) && Game.gameData.testCoreEquipped && (this.thunderDragFrom >= 0 || this.canWorkshopEquipSkill(1)))
               { var oldSkill0:int=Game.gameData.projectionAtSlot(i0);
                 if(this.thunderDragFrom>=0) Game.gameData.projectionSlots[this.thunderDragFrom]=oldSkill0;
                 Game.gameData.projectionSlots[i0]=this.projectionDragSkill; changed0=true; break; }
            }
            if(!changed0 && this.thunderDragFrom >= 0 && this.workshopBackpackType == "coreSkill")
            {
               for each(var slot0:Sprite in this.workshopBagSlots)
               {
                  if(slot0.hitTestPoint(e.stageX,e.stageY,true)) { Game.gameData.projectionSlots[this.thunderDragFrom]=-1; changed0=true; break; }
               }
            }
         }
         this.cancelCoreDrag(); this.thunderDragFrom=-2;
         if(changed0) { this.refreshTestCore(); Game.uiGroup.saveDataNoUI("调整雷霆技能芯片"); }
      }

      private function projectionBagSkill(slot0:Sprite) : int
      {
         if(this.workshopBackpackType != "coreSkill" || slot0.name.indexOf("bagSlot") != 0) return -1;
         var index0:int=this.workshopPages.coreSkill*this.WORKSHOP_PAGE_SIZE+int(slot0.name.replace("bagSlot",""));
         var item0:* =this.workshopBackpackItems.coreSkill[index0];
         return item0 != null && item0.hasOwnProperty("projectionSkill") ? int(item0.projectionSkill) : -1;
      }
   }
}
