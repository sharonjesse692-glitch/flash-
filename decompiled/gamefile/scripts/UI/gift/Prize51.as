package UI.gift
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.getTimer;
   
   public class Prize51 extends Sprite
   {
      
      public var return_btn:SimpleButton;
      
      public var txt_xuehuacount:TextField;
      
      public var txt_icount_1:TextField;
      
      public var txt_icount_2:TextField;
      
      public var txt_icount_3:TextField;
      
      public var txt_icount_4:TextField;
      
      public var txt_icount_5:TextField;
      
      public var txt_icount_6:TextField;
      
      public var change_1:SimpleButton;
      
      public var change_2:SimpleButton;
      
      public var change_3:SimpleButton;
      
      public var mc_box:MovieClip;
      
      public var mc_light:MovieClip;
      
      private var _state:int = 0;
      
      public function Prize51()
      {
         super();
         this.mc_box.gotoAndStop(1);
         this.change_2.mouseEnabled = false;
         this.change_3.mouseEnabled = false;
         this.return_btn.addEventListener(MouseEvent.CLICK,this.hide);
         this.change_1.addEventListener(MouseEvent.CLICK,this.changePage);
         this.change_2.addEventListener(MouseEvent.CLICK,this.changePage);
         this.change_3.addEventListener(MouseEvent.CLICK,this.changePage);
         this.Init_1();
      }
      
      private function changePage(e:MouseEvent) : void
      {
         var name:String = e.currentTarget.name;
         var id:int = int(name.split("_")[1]);
         if(id == 1)
         {
            this.Init_1();
         }
         else if(id == 2)
         {
            this.Init_2();
         }
         else if(id == 3)
         {
            this.Init_3();
         }
      }
      
      private function Init_1() : void
      {
         this.mc_box.gotoAndStop(1);
         this.mc_light.x = this.change_1.x;
         this.mc_light.y = this.change_1.y;
         this.mc_box.btn_1.addEventListener(MouseEvent.CLICK,this.exchange1);
         this.mc_box.btn_2.addEventListener(MouseEvent.CLICK,this.exchange2);
         this.mc_box.btn_3.addEventListener(MouseEvent.CLICK,this.exchange3);
         this.mc_box.btn_4.addEventListener(MouseEvent.CLICK,this.exchange4);
         this.mc_box.btn_5.addEventListener(MouseEvent.CLICK,this.exchange5);
         this.mc_box.btn_6.addEventListener(MouseEvent.CLICK,this.exchange6);
         // Offline: Children's Day exchange has no daily limited counts.
         this.mc_box["txt_icount_" + 1].text = "无限";
         this.mc_box["txt_icount_" + 2].text = "无限";
         this.mc_box["txt_icount_" + 3].text = "无限";
         this.mc_box["txt_icount_" + 4].text = "无限";
         this.mc_box["txt_icount_" + 5].text = "无限";
         this.mc_box["txt_icount_" + 6].text = "无限";
      }
      
      private function Init_2() : void
      {
         this.mc_box.gotoAndStop(2);
         this.mc_light.x = this.change_2.x;
         this.mc_light.y = this.change_2.y;
         this.mc_box.btn2_1.addEventListener(MouseEvent.CLICK,this.getLogin);
         var hasc:int = 1 - Game.gameData.giftData.GetPrize51_2ByID(1);
         if(hasc <= 0)
         {
            this.mc_box.btn2_1.alpha = 0.3;
            this.mc_box.btn2_1.mouseEnabled = false;
         }
      }
      
      private function Init_3() : void
      {
         this.mc_light.x = this.change_3.x;
         this.mc_light.y = this.change_3.y;
         this.mc_box.gotoAndStop(3);
         this.mc_box.btn3_1.addEventListener(MouseEvent.CLICK,this.getCharge);
         this.mc_box.btn3_2.addEventListener(MouseEvent.CLICK,this.getCharge);
         this.mc_box.btn3_3.addEventListener(MouseEvent.CLICK,this.getCharge);
         this.mc_box.btn_pay.addEventListener(MouseEvent.CLICK,Game.uiGroup.pay);
         var hasc1:int = 1 - Game.gameData.giftData.GetPrize51_2ByID(2);
         var hasc2:int = 1 - Game.gameData.giftData.GetPrize51_2ByID(3);
         var hasc3:int = 1 - Game.gameData.giftData.GetPrize51_2ByID(4);
         if(hasc1 <= 0)
         {
            this.mc_box.btn3_1.alpha = 0.3;
            this.mc_box.btn3_1.mouseEnabled = false;
         }
         if(hasc2 <= 0)
         {
            this.mc_box.btn3_2.alpha = 0.3;
            this.mc_box.btn3_2.mouseEnabled = false;
         }
         if(hasc3 <= 0)
         {
            this.mc_box.btn3_3.alpha = 0.3;
            this.mc_box.btn3_3.mouseEnabled = false;
         }
      }
      
      private function getCharge(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function getLogin(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function exchange1(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function exchange2(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function exchange3(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function exchange4(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function exchange5(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      protected function exchange6(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }
      
      private function init() : void
      {
         var xuehua:int = Game.gameData.materialsItems.getNumByBase("ertongaixin");
         this.txt_xuehuacount.text = xuehua + "个";
      }
      
      protected function exchange_2() : void
      {
         this.visible = false;
         return;
      }
      
      public function hide(e:* = null) : *
      {
         visible = false;
      }
      
      public function show() : void
      {
         this.visible = false;
         return;
      }
   }
}

