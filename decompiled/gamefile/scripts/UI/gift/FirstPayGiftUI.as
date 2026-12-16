package UI.gift
{
   import UI.icon.ItemsArmsIcon;
   import UI.icon.ItemsCarIcon;
   import body.define.OneArmsDefine;
   import body.hero.CarDefine;
   import flash.display.SimpleButton;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import gameAll.data.ArmsItemsData;
   import gameAll.data.CarItemsData;
   import gameAll.data.car.CarDataCreator;
   
   public class FirstPayGiftUI extends Sprite
   {
      
      public var carIcon:ItemsCarIcon = new ItemsCarIcon();
      
      public var armsIcon:ItemsArmsIcon = new ItemsArmsIcon();
      
      public var getGift_btn:SimpleButton;
      
      public var return_btn:SimpleButton;
      
      public function FirstPayGiftUI()
      {
         super();
         addChild(this.carIcon);
         this.carIcon.x = 238;
         this.carIcon.y = 250;
         addChild(this.armsIcon);
         this.armsIcon.x = 564;
         this.armsIcon.y = 277;
         this.getGift_btn.addEventListener(MouseEvent.CLICK,this.getFirstGift);
         this.return_btn.addEventListener(MouseEvent.CLICK,this.hide);
      }
      
      public function show(e:* = null) : *
      {
         this.visible = false;
         return;
      }

      private function replaceFirstPayText(container:DisplayObjectContainer) : void
      {
         var child:DisplayObject = null;
         var field:TextField = null;
         for(var i:int = 0; i < container.numChildren; i++)
         {
            child = container.getChildAt(i);
            if(child is TextField)
            {
               field = child as TextField;
               if(field.text.indexOf("首充礼包") >= 0)
               {
                  field.text = field.text.replace("首充礼包","新手礼包");
               }
            }
            else if(child is DisplayObjectContainer)
            {
               this.replaceFirstPayText(child as DisplayObjectContainer);
            }
         }
      }
      
      public function hide(e:* = null) : *
      {
         this.visible = false;
      }
      
      public function fleshData() : *
      {
         var d1:OneArmsDefine = Game.defineGroup.getAD_byStr(Game.gameDefine.liveness.firstArms);
         var d2:CarDefine = Game.defineGroup.getCarDefine(Game.gameDefine.liveness.getFirstCar(Game.nowSaveIndex));
         this.armsIcon.clearData();
         this.armsIcon.inData_byDefine(d1);
         this.carIcon.clearData();
         this.carIcon.inData_byDefine(d2);
         if(Game.gameData.livenessData.firstGetB)
         {
            this.getGift_btn.mouseEnabled = false;
            this.getGift_btn.alpha = 0.4;
         }
         else
         {
            this.getGift_btn.mouseEnabled = true;
            this.getGift_btn.alpha = 1;
         }
      }
      
      public function getFirstGift(event:MouseEvent = null) : *
      {
         this.visible = false;
         return;
      }
   }
}

