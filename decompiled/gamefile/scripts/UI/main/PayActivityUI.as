package UI.main
{
   import UI.button.SountoScrollBar;
   import UI.items.ItemsBox;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import gameAll.data.GiftData;
   
   public class PayActivityUI extends Sprite
   {
      
      public var return_btn:SimpleButton;
      
      public var pay_btn:SimpleButton;
      
      public var giftBox:ItemsBox = new ItemsBox();
      
      public var sBar:SountoScrollBar = new SountoScrollBar();
      
      public var con:Sprite;
      
      public var context:PayActivityContext = new PayActivityContext();
      
      public var coverShape:Shape = new Shape();
      
      public function PayActivityUI()
      {
         super();
         this.return_btn.addEventListener(MouseEvent.CLICK,this.hide);
      }
      
      public function show2(e:* = null) : *
      {
         this.visible = false;
         return;
      }
      
      public function fleshData() : *
      {
         var gd0:GiftData = Game.gameData.giftData;
         this.context.getGift2_btn.visible = !gd0.nationalDayPayB;
         this.context.getGift3_btn.visible = !gd0.nationalDayGiftB;
         var pay0:Number = Game.payController2.getTrueTotalRecharged() - Game.gameData.rankAdd.oldRecharged2;
         this.context.txt2.text = "当前版本累计充值：" + pay0;
         if(pay0 > 879)
         {
            this.context.getGift2_btn.mouseEnabled = true;
            this.context.getGift2_btn.alpha = 1;
         }
         else
         {
            this.context.getGift2_btn.mouseEnabled = false;
            this.context.getGift2_btn.alpha = 0.4;
         }
         var num0:int = gd0.killAirshipNum;
         this.context.txt3.text = "击杀个数：" + num0;
         if(num0 > 0)
         {
            this.context.getGift1_btn.mouseEnabled = true;
            this.context.getGift1_btn.alpha = 1;
         }
         else
         {
            this.context.getGift1_btn.mouseEnabled = false;
            this.context.getGift1_btn.alpha = 0.4;
         }
      }
      
      public function getGift(e:* = null) : *
      {
         this.visible = false;
         return;
      }
      
      private function affter_getGift(e:* = null) : *
      {
         this.visible = false;
         return;
      }
      
      public function pay(e:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function show(e:* = null) : *
      {
         this.visible = false;
         return;
      }
      
      public function hide(e:* = null) : *
      {
         this.visible = false;
      }
   }
}

