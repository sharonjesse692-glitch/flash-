package UI.gift
{
   import UI.ClickEvent;
   import UI.button.SountoScrollBar;
   import UI.explore.ExploreIconBox;
   import UI.label.LabelBox;
   import UI.task.TaskIcon;
   import data.StringToDefine;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import gameAll.data.GameData;
   import goods.GoodsDefine;
   
   public class OnePayGiftUI extends Sprite
   {
      
      public var taskName_txt:TextField;
      
      public var useNum_txt:TextField;
      
      public var buy_btn:SimpleButton;
      
      public var chongzhi_btn:SimpleButton;
      
      public var noBuy_btn:*;
      
      public var sBar:SountoScrollBar;
      
      public var itemsBox:ExploreIconBox = new ExploreIconBox();
      
      public var switchLabel:LabelBox = new LabelBox();
      
      public var listCover_mc:Sprite;
      
      public function OnePayGiftUI()
      {
         super();
         this.noBuy_btn.mouseEnabled = false;
         this.itemsBox.setLabelClass(TaskIcon);
         this.itemsBox.setNum(2,4,380,256);
         this.itemsBox.setTotalNum(8);
         this.itemsBox.x = 402;
         this.itemsBox.y = 99;
         this.addChild(this.itemsBox);
         this.buy_btn.addEventListener(MouseEvent.CLICK,this.getGift);
         this.chongzhi_btn.addEventListener(MouseEvent.CLICK,this.chongzhi);
         this.switchLabel.setLabelClass(PayGiftBtn);
         this.init();
      }
      
      public function init() : *
      {
         var n:* = undefined;
         var pay_arr:Array = Game.gameDefine.gift.onePay_arr;
         var name_arr:Array = [];
         for(n in pay_arr)
         {
            name_arr.push("一次充值满 " + pay_arr[n] + " M币");
         }
         this.switchLabel.addLabel(name_arr,35 * name_arr.length,false);
         this.switchLabel.x = 231;
         this.switchLabel.y = 150 + 18;
         addChild(this.switchLabel);
         this.switchLabel.addEventListener(ClickEvent.ON_CLICK,this.labelClick);
         addChild(this.sBar);
         this.sBar.setHigh(252);
         this.sBar.setTarget(this.switchLabel);
         this.switchLabel.mask = this.listCover_mc;
         this.buy_btn.addEventListener(MouseEvent.CLICK,this.getGift);
      }
      
      public function fleshData() : *
      {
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
      
      public function chooseLabel(index0:int) : *
      {
         this.switchLabel.showState(index0);
         this.showPay(index0);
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
            this.noBuy_btn.txt.text = "领取奖励";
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
   }
}

