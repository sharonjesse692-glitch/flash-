package UI._new.change
{
   import UI.ClickEvent;
   import UI._new.icon.ChangeIconBox;
   import UI._new.icon.NormalAllIcon;
   import UI.page.PageBox;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   import gameAll.data.ArmsItemsData;
   import gameAll.data.CarItemsData;
   
   public class _ChangeUI extends Sprite
   {
      
      public var bag:_BagUI;
      
      public var armsBox:ChangeIconBox;
      
      public var subBox:ChangeIconBox;
      
      public var carBox:ChangeIconBox;
      
      public var dragCtrl:_DragController;
      

      public var companionMode:Boolean=false;
      private var companionMainView:gameAll.data.ArmsItemsDataGroup;
      private var companionSubView:gameAll.data.ArmsItemsDataGroup;
      private var companionCarView:gameAll.data.CarItemsDataGroup;
      private var companionDeployButton:UI.change.CtrlArmsButton;
      private var companionPreview:UI.top.HighPlayerBox;

      public function configureCompanion(enabled0:Boolean) : void
      {
         this.dragCtrl.stopDraging(); this.dragCtrl.clear(); CtrlListCtrl.hideList();
         this.companionMode=enabled0;
         this.armsBox.horizontalB=enabled0; this.subBox.horizontalB=enabled0;
         this.bag.oneSell_box.visible=false; this.bag.oneSellCar_box.visible=false;
         var gd0:* = Game.gameData;
         if(enabled0) gd0.ensureCompanionWeaponData();
         if(enabled0)
         {
            this.companionMainView=new gameAll.data.ArmsItemsDataGroup();
            this.companionMainView.arr=gd0.armsItems.arr; this.companionMainView.equArr=gd0.lieutenantMain.equArr;
            this.companionMainView.bagMaxNum=gd0.armsItems.bagMaxNum; this.companionMainView.equMaxNum=2;
            this.companionMainView.armsState=["","","lock","lock","lock","lock","lock","lock"];
            this.companionSubView=new gameAll.data.ArmsItemsDataGroup();
            this.companionSubView.arr=gd0.subItems.arr; this.companionSubView.equArr=gd0.lieutenantSub.equArr;
            this.companionSubView.bagMaxNum=gd0.subItems.bagMaxNum; this.companionSubView.equMaxNum=2;
            this.companionSubView.armsState=["","","lock","lock","lock","lock","lock","lock"];
            this.companionCarView=new gameAll.data.CarItemsDataGroup();
            this.companionCarView.arr=gd0.carItems.arr; this.companionCarView.equArr=gd0.lieutenantCar.equArr;
            this.companionCarView.bagMaxNum=gd0.carItems.bagMaxNum;
         }
         this.armsBox.setDataGroup(enabled0 ? this.companionMainView : gd0.armsItems,"arms","equip");
         this.subBox.setDataGroup(enabled0 ? this.companionSubView : gd0.subItems,"sub","equip");
         this.carBox.setDataGroup(enabled0 ? this.companionCarView : gd0.carItems,"car","equip");
         this.bag.armsBox.setDataGroup(enabled0 ? this.companionMainView : gd0.armsItems,"arms");
         this.bag.subBox.setDataGroup(enabled0 ? this.companionSubView : gd0.subItems,"sub");
         this.bag.carBox.setDataGroup(enabled0 ? this.companionCarView : gd0.carItems,"car");
         this.armsBox.fleshNum(); this.subBox.fleshNum();
         if(this.companionDeployButton==null)
         {
            this.companionDeployButton=new UI.change.CtrlArmsButton(); this.companionDeployButton.x=42; this.companionDeployButton.y=472;
            var buttonScale0:Number=Math.min(1,24/Math.max(1,this.companionDeployButton.height)); this.companionDeployButton.scaleX=buttonScale0; this.companionDeployButton.scaleY=buttonScale0;
            this.companionDeployButton.addEventListener(flash.events.MouseEvent.CLICK,this.toggleCompanionDeploy); addChild(this.companionDeployButton);
         }
         if(this.companionPreview==null) { this.companionPreview=new UI.top.HighPlayerBox(); addChild(this.companionPreview); }
         this.companionPreview.visible=enabled0;
         if(!enabled0) this.companionPreview.clear();
         this.companionDeployButton.visible=enabled0;
         Game.uiGroup.allback.info.mouseChildren=!enabled0;
         if(enabled0) this.bag.showLabel("car");
         else { this.companionMainView=null; this.companionSubView=null; this.companionCarView=null; Game.uiGroup.allback.info.fleshData(); }
      }
      private function toggleCompanionDeploy(event0:*) : void
      {
         Game.gameData.lieutenantDeploy=!Game.gameData.lieutenantDeploy;
         Game.uiGroup.saveDataNoUI("切换副官出战"); this.refreshCompanionDisplay();
      }
      private function syncCompanionViews() : void
      {
         if(!this.companionMode) return;
         var gd0:* = Game.gameData;
         this.companionMainView.arr=gd0.armsItems.arr; this.companionMainView.equArr=gd0.lieutenantMain.equArr;
         this.companionSubView.arr=gd0.subItems.arr; this.companionSubView.equArr=gd0.lieutenantSub.equArr;
         this.companionCarView.arr=gd0.carItems.arr; this.companionCarView.equArr=gd0.lieutenantCar.equArr;
      }
      private function refreshCompanionDisplay() : void
      {
         Game.uiGroup.allback.info.showCompanion();
         Game.uiGroup.allback.info.mouseChildren=false;
         this.companionPreview.scaleX=1; this.companionPreview.scaleY=1;
         this.companionPreview.fleshCompanion();
         var bounds0:flash.geom.Rectangle=this.companionPreview.getBounds(this.companionPreview);
         if(bounds0.width>0 && bounds0.height>0)
         {
            var scale0:Number=Math.min(1,245/bounds0.width,145/bounds0.height);
            this.companionPreview.scaleX=scale0; this.companionPreview.scaleY=scale0;
            this.companionPreview.x=35+(245-bounds0.width*scale0)/2-bounds0.x*scale0;
            this.companionPreview.y=165+(145-bounds0.height*scale0)/2-bounds0.y*scale0;
         }
         this.companionDeployButton.setText(Game.gameData.lieutenantDeploy ? "副官：出战" : "副官：休战");
      }
      private function isCompanionBox(box0:ChangeIconBox) : Boolean
      {
         return box0!=null && (box0.dataGroup===this.companionMainView || box0.dataGroup===this.companionSubView || box0.dataGroup===this.companionCarView);
      }
      private function validCompanionSlot(box0:ChangeIconBox, index0:int) : Boolean
      {
         if(!this.isCompanionBox(box0) || index0<0) return false;
         return box0.dataType!="equip" ? index0<box0.dataGroup.bagMaxNum : index0<(box0.type=="car" ? 1 : 2);
      }
      private function companionIconUp(event0:ClickEvent) : void
      {
         var target0:NormalAllIcon=event0.goal;
         var targetBox0:ChangeIconBox=event0.target as ChangeIconBox;
         var source0:NormalAllIcon=this.dragCtrl.dragTarget;
         var sourceBox0:ChangeIconBox=this.dragCtrl.dragFather;
         this.dragCtrl.stopDraging();
         var moved0:Boolean=false;
         if(source0!=null && source0!=target0 && sourceBox0!=null && targetBox0!=null && sourceBox0.dataGroup===targetBox0.dataGroup && source0.state=="fill" && target0.state!="lock" && this.validCompanionSlot(sourceBox0,source0.index) && this.validCompanionSlot(targetBox0,target0.index))
         {
            var skin0:Boolean=source0.itemsData is CarItemsData && source0.itemsData.skinB && targetBox0.dataType=="equip";
            var swappedSkin0:Boolean=target0.itemsData is CarItemsData && target0.itemsData.skinB && sourceBox0.dataType=="equip";
            if(skin0 || swappedSkin0) Game.uiGroup.checkTip.showCheck2("车身皮肤不能作为副官车身装备。",2);
            else { moved0=Game.gameData.moveCompanionItem(sourceBox0.type,sourceBox0.dataType=="equip",source0.index,targetBox0.dataType=="equip",target0.index,String(source0.itemsData.id)); }
         }
         if(source0===target0 && this.isCompanionBox(targetBox0) && target0.state=="fill") CtrlListCtrl.iconClick(target0,targetBox0);
         this.dragCtrl.clear(); Game.uiGroup.itemsIconOut();
         if(moved0) { Game.uiGroup.saveDataNoUI("副官拖动装备"); this.fleshData(); }
      }
      public function companionContextAction(index0:int) : void
      {
         var box0:ChangeIconBox=CtrlListCtrl.father; var icon0:NormalAllIcon=CtrlListCtrl.icon;
         if(!this.companionMode || !this.isCompanionBox(box0) || icon0==null || icon0.itemsData==null || !this.validCompanionSlot(box0,icon0.index)) return;
         var group0:* = box0.dataGroup;
         if(index0==1 && box0.dataType=="equip")
         {
            var bagSite0:int=group0.findBagSpace();
            if(bagSite0<0) { Game.uiGroup.checkTip.showCheck2("共享背包已满，请先整理背包。",2); return; }
            if(!Game.gameData.moveCompanionItem(box0.type,true,icon0.index,false,bagSite0,String(icon0.itemsData.id))) return;
         }
         else if(index0==0 && box0.dataType=="bag")
         {
            if(icon0.itemsData is CarItemsData && icon0.itemsData.skinB) { Game.uiGroup.checkTip.showCheck2("车身皮肤不能作为副官车身装备。",2); return; }
            var equipSite0:int=0; var limit0:int=box0.type=="car" ? 1 : 2;
            for(var site0:int=0;site0<limit0;site0++) { var occupied0:Boolean=false; for each(var item0:* in group0.equArr) if(item0.site==site0) occupied0=true; if(!occupied0) { equipSite0=site0; break; } }
            if(!Game.gameData.moveCompanionItem(box0.type,false,icon0.index,true,equipSite0,String(icon0.itemsData.id))) return;
         }
         else return;
         Game.uiGroup.saveDataNoUI("副官菜单装备"); this.fleshData();
      }

      public function _ChangeUI()
      {
         var n:* = undefined;
         this.armsBox = new ChangeIconBox();
         this.subBox = new ChangeIconBox();
         this.carBox = new ChangeIconBox();
         this.dragCtrl = new _DragController();
         super();
         this.mouseEnabled = false;
         this.armsBox.horizontalB = false;
         this.armsBox.setSize(2,4,1,1);
         this.armsBox.setDataGroup(Game.gameData.armsItems,"arms","equip");
         this.armsBox.x = 336;
         this.armsBox.y = 157;
         this.armsBox.fleshNum();
         this.armsBox.page.visible = false;
         addChild(this.armsBox);
         this.subBox.horizontalB = false;
         this.subBox.setSize(2,4,1,1);
         this.subBox.setDataGroup(Game.gameData.subItems,"sub","equip");
         this.subBox.x = 336;
         this.subBox.y = 330;
         this.subBox.fleshNum();
         this.subBox.page.visible = false;
         addChild(this.subBox);
         this.carBox.setSize(1,1,1,1);
         this.carBox.setDataGroup(Game.gameData.carItems,"car","equip");
         this.carBox.x = 42;
         this.carBox.y = 380;
         this.carBox.page.visible = false;
         addChild(this.carBox);
         addChild(this.dragCtrl);
         for(n in this.bag.box_arr)
         {
            this.addEvent(this.bag.box_arr[n]);
         }
         this.addEvent(this.armsBox);
         this.addEvent(this.subBox);
         this.addEvent(this.carBox);
      }
      
      public function fleshData(bagFleshB:Boolean = true) : *
      {
         this.syncCompanionViews();
         this.armsBox.fleshData();
         this.subBox.fleshData();
         this.carBox.fleshData();
         if(bagFleshB)
         {
            this.bag.fleshData();
         }
         if(Game.gameState == "no")
         {
            Game.uiGroup.menu.visible = true;
         }
         else
         {
            Game.uiGroup.menu.visible = false;
         }
         Game.uiGroup.allback.fleshByGameState();
         if(this.companionMode) this.refreshCompanionDisplay();
         this.bag.fleshByGameState();
      }
      
      public function addOutEvent(box0:ChangeIconBox) : *
      {
         box0.addEventListener(ClickEvent.ON_OVER,Game.uiGroup.itemsIconOver);
         box0.addEventListener(ClickEvent.ON_OUT,Game.uiGroup.itemsIconOut);
      }
      
      private function addEvent(box0:ChangeIconBox) : *
      {
         this.addOutEvent(box0);
         box0.addEventListener(ClickEvent.ON_DOWN,this.iconDown);
         box0.addEventListener(ClickEvent.ON_UP,this.iconUp);
         box0.addEventListener(ClickEvent.ON_OVER,this.iconOver);
         box0.addEventListener(ClickEvent.ON_OUT,this.iconOut);
      }
      
      private function iconDown(e:ClickEvent) : *
      {
         if(getTimer() - PageBox.lastUISwitchAt < 220)
         {
            return;
         }
         var icon0:NormalAllIcon = e.goal;
         if(this.companionMode && !this.isCompanionBox(e.target as ChangeIconBox)) return;
         if(icon0.state == "fill")
         {
            this.dragCtrl.startDraging(e.goal,e.target);
         }
      }
      
      private function iconUp(e:ClickEvent) : *
      {
         if(this.companionMode) { this.companionIconUp(e); return; }
         var moveB0:Boolean = false;
         var arms_d0:ArmsItemsData = null;
         var arms_d1:ArmsItemsData = null;
         var car_d0:CarItemsData = null;
         var car_d1:CarItemsData = null;
         this.dragCtrl.stopDraging();
         if(getTimer() - PageBox.lastUISwitchAt < 220)
         {
            this.dragCtrl.clear();
            Game.uiGroup.itemsIconOut();
            this.bag.oneSell_box.visible = false;
            this.bag.oneSellCar_box.visible = false;
            CtrlListCtrl.hideList();
            return;
         }
         var ic2:NormalAllIcon = e.goal;
         var now_ic:NormalAllIcon = this.dragCtrl.dragTarget;
         var fa2:* = e.target;
         var fa0:ChangeIconBox = this.dragCtrl.dragFather;
         var canDragUpB:Boolean = false;
         if(Boolean(this.dragCtrl.dragTarget) && ic2.state != "lock")
         {
            if(!(fa0.type == "car" && fa0.dataType == "equip" && ic2.state != "fill"))
            {
               if(ic2 != this.dragCtrl.dragTarget)
               {
                  moveB0 = true;
                  if(fa2.allType == "arms")
                  {
                     if(!(now_ic.itemsData is ArmsItemsData))
                     {
                        return;
                     }
                     arms_d0 = now_ic.itemsData;
                     arms_d1 = ic2.itemsData;
                     if(fa2.dataType == "equip")
                     {
                        if(false)
                        {
                           moveB0 = false;
                        }
                     }
                     if(this.dragCtrl.dragFather.dataType == "equip")
                     {
                        if(Boolean(arms_d1))
                        {
                           if(false)
                           {
                              moveB0 = false;
                           }
                        }
                     }
                     if(!moveB0)
                     {
                        Game.uiGroup.checkTip.showCheck2("武器装备等级太高，无法装备。",2);
                     }
                  }
                  else if(fa2.allType == "car")
                  {
                     if(!(now_ic.itemsData is CarItemsData))
                     {
                        return;
                     }
                     car_d0 = now_ic.itemsData;
                     car_d1 = ic2.itemsData;
                     if(fa2.dataType == "equip")
                     {
                        if(car_d0.skinB)
                        {
                           moveB0 = false;
                           Game.uiGroup.checkTip.showCheck2("战车皮肤没有属性，不能装备到战车栏。",2);
                        }
                        else if(car_d0.getNowInstallLevel() > Game.gameData.level + 1)
                        {
                           moveB0 = false;
                        }
                     }
                     if(this.dragCtrl.dragFather.dataType == "equip")
                     {
                        if(Boolean(car_d1))
                        {
                           if(car_d1.skinB)
                           {
                              moveB0 = false;
                              Game.uiGroup.checkTip.showCheck2("战车皮肤没有属性，不能与已装备战车交换。",2);
                           }
                           else if(car_d1.getNowInstallLevel() > Game.gameData.level + 1)
                           {
                              moveB0 = false;
                           }
                        }
                     }
                     if(!moveB0 && !car_d0.skinB && !(car_d1 != null && car_d1.skinB))
                     {
                        Game.uiGroup.checkTip.showCheck2("车身装备等级太高，无法装备。",2);
                     }
                  }
                  if(moveB0)
                  {
                     canDragUpB = true;
                     MoveIconCtrl.move(this.dragCtrl.dragTarget,this.dragCtrl.dragFather,ic2,fa2);
                     this.dragCtrl.dragFather.fleshData();
                     if(fa2 != this.dragCtrl.dragFather)
                     {
                        fa2.fleshData();
                     }
                  }
               }
            }
         }
         if(ic2.state == "fill" && !canDragUpB)
         {
            CtrlListCtrl.iconClick(ic2,fa2);
            CtrlListCtrl.fleshFun = this.fleshData;
         }
         if(ic2.state == "lock")
         {
            CtrlListCtrl.unlockClick(ic2,fa2);
         }
         this.dragCtrl.clear();
         Game.uiGroup.itemsIconOut();
         this.bag.oneSell_box.visible = false;
         Game.gameData.fleshAdd_byItems();
         Game.uiGroup.allback.info.fleshData();
         if(Game.gameState != "no")
         {
            Game.eventGroup.fleshArms();
            Game.eventGroup.fleshSub();
            Game.eventGroup.fleshCar();
         }
      }
      
      private function iconOver(e:ClickEvent) : *
      {
      }
      
      private function iconOut(e:ClickEvent) : *
      {
      }
   }
}

