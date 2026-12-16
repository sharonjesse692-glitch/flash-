package UI.gift
{
   import UI.ClickEvent;
   import UI.button.SountoScrollBar;
   import UI.explore.ExploreIconBox;
   import UI.label.LabelBox;
   import UI.task.TaskIcon;
   import data.StringToDefine;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import gameAll.data.GameData;
   import goods.GoodsDefine;
   
   public class PayGiftUI extends Sprite
   {
      
      public var taskName_txt:TextField;
      
      public var MCoin_txt:TextField;
      
      public var buy_btn:SimpleButton;
      
      public var chongzhi_btn:SimpleButton;
      
      public var noBuy_btn:*;
      
      public var sBar:SountoScrollBar;
      
      public var itemsBox:ExploreIconBox = new ExploreIconBox();
      
      public var switchLabel:LabelBox = new LabelBox();
      
      public var listCover_mc:Sprite;
      
      public var dingzhi_mc:MovieClip;
      
      public var return_btn:SimpleButton;
      
      private var legacyTextFixed:Boolean = false;
      
      public function PayGiftUI()
      {
         super();
         this.noBuy_btn.mouseEnabled = false;
         this.itemsBox.setLabelClass(TaskIcon);
         this.itemsBox.setNum(2,4,380,256);
         this.itemsBox.setTotalNum(8);
         this.itemsBox.x = 402;
         this.itemsBox.y = 114;
         this.addChild(this.itemsBox);
         this.buy_btn.addEventListener(MouseEvent.CLICK,this.getGift);
         this.chongzhi_btn.visible = false;
         this.chongzhi_btn.mouseEnabled = false;
         this.switchLabel.setLabelClass(PayGiftBtn);
         this.dingzhi_mc.stop();
         this.dingzhi_mc.visible = false;
         this.init();
         this.return_btn.addEventListener(MouseEvent.CLICK,this.close);
      }
      
      public function init() : *
      {
         var n:* = undefined;
         var pay_arr:Array = Game.gameDefine.gift.pay_arr;
         var name_arr:Array = [];
         for(n in pay_arr)
         {
            name_arr.push("累计获得 " + pay_arr[n] + " M币");
         }
         this.switchLabel.addLabel(name_arr,30 * name_arr.length,false,"new_pay");
         this.switchLabel.x = 267;
         this.switchLabel.y = 180;
         addChild(this.switchLabel);
         this.switchLabel.addEventListener(ClickEvent.ON_CLICK,this.labelClick);
         addChild(this.sBar);
         this.sBar.setHigh(252);
         this.sBar.setTarget(this.switchLabel);
         this.switchLabel.mask = this.listCover_mc;
         this.buy_btn.addEventListener(MouseEvent.CLICK,this.getGift);
         addChild(this.dingzhi_mc);
      }
      
      public function fleshData() : *
      {
         if(!this.legacyTextFixed && this.parent is DisplayObjectContainer)
         {
            this.replaceLegacyText(this.parent as DisplayObjectContainer);
            this.legacyTextFixed = true;
         }
         this.showPay(this.switchLabel.nowIndex);
      }
      
      public function labelClick(event:ClickEvent) : *
      {
         this.showPay(event.index);
      }
      
      public function chongzhi(e:* = null) : *
      {
         this.visible = false;
         return;
      }
      
      public function showPay(index0:int) : *
      {
         this.visible = false;
         return;
      }
      
      public function showBtn(num0:int) : *
      {
         this.buy_btn.visible = false;
         this.noBuy_btn.visible = false;
         if(num0 == 0)
         {
            this.buy_btn.visible = true;
         }
         else if(num0 == 1)
         {
            this.noBuy_btn.visible = true;
            this.noBuy_btn.txt.text = "已领取";
         }
         else if(num0 == 2)
         {
            this.noBuy_btn.visible = true;
            this.noBuy_btn.txt.text = "未满足条件，不能领取";
         }
      }
      
      public function getGift(e:* = null) : *
      {
         this.visible = false;
         return;
      }
      
      public function hide(e:* = null) : *
      {
         visible = false;
      }
      
      public function close(e:* = null) : *
      {
         Game.uiGroup.show("startGame");
      }
      
      private function replaceLegacyText(container:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var child:DisplayObject = null;
         var field:TextField = null;
         while(i < container.numChildren)
         {
            child = container.getChildAt(i);
            if(child is TextField)
            {
               field = child as TextField;
               if(field.text.indexOf("累计充值值礼包") >= 0)
               {
                  field.text = field.text.replace("累计充值值礼包","累计MB奖励");
               }
               if(field.text.indexOf("累计充值礼包") >= 0)
               {
                  field.text = field.text.replace("累计充值礼包","累计MB奖励");
               }
               if(field.text.indexOf("累计充值奖励") >= 0)
               {
                  field.text = field.text.replace("累计充值奖励","累计MB奖励");
               }
               if(field.text.indexOf("累计MB礼包") >= 0)
               {
                  field.text = field.text.replace("累计MB礼包","累计MB奖励");
               }
               if(field.text.indexOf("1元=10M币") >= 0)
               {
                  field.text = field.text.replace("1元=10M币","");
               }
            }
            else if(child is DisplayObjectContainer)
            {
               this.replaceLegacyText(child as DisplayObjectContainer);
            }
            i++;
         }
      }
   }
}

