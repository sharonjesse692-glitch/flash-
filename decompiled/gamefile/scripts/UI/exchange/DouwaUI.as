package UI.exchange
{
   import com.adobe.serialization.json.JSON2;
   import data.TextWay;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   
   public class DouwaUI extends Sprite
   {
      
      public var code_txt:TextField;
      
      public var _btn:SimpleButton;
      
      public var goto_btn:SimpleButton;
      
      public var goto_btn2:SimpleButton;
      
      public var goto_btn3:SimpleButton;
      
      public var goto_btn4:SimpleButton;
      
      public var return_btn:SimpleButton;
      
      public var api:Douwa_Exchange_API = new Douwa_Exchange_API();

      private static const SUPPORT_URL:String = "https://ifdian.net/a/369158QW";

      private var supportPanel:Sprite;

      private var supportQR:Sprite;

      private var supportTitle:TextField;

      private var supportLink:TextField;

      private var supportLoader:Loader;
      
      public function DouwaUI()
      {
         super();
         this.disableCodeControls();
         this.showSupportPanel();
         this.return_btn.addEventListener(MouseEvent.CLICK,this.hide);
      }

      private function showSupportPanel() : void
      {
         this.visible = false;
         return;
      }

      private function hideLegacyText(container0:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var child0:* = null;
         for(i = 0; i < container0.numChildren; i++)
         {
            child0 = container0.getChildAt(i);
            if(child0 is TextField)
            {
               child0.visible = false;
            }
            else if(child0 is DisplayObjectContainer)
            {
               this.hideLegacyText(child0 as DisplayObjectContainer);
            }
         }
      }

      private function supportImageLoaded(event:Event) : void
      {
         var source0:Bitmap = this.supportLoader.content as Bitmap;
         if(source0 == null)
         {
            return;
         }
         var crop0:BitmapData = new BitmapData(270,270,false,16777215);
         var matrix0:Matrix = new Matrix();
         matrix0.translate(-150,-75);
         crop0.draw(source0.bitmapData,matrix0);
         var qr0:Bitmap = new Bitmap(crop0);
         qr0.smoothing = false;
         this.supportQR.addChild(qr0);
      }

      private function openSupportLink(event:MouseEvent) : void
      {
         this.visible = false;
         return;
      }

      private function disableCodeControls() : *
      {
         var buttons:Array = [this._btn,this.goto_btn,this.goto_btn2,this.goto_btn3,this.goto_btn4];
         var button0:SimpleButton = null;
         this.code_txt.type = TextFieldType.DYNAMIC;
         this.code_txt.selectable = false;
         this.code_txt.mouseEnabled = false;
         this.code_txt.text = "离线版已禁用兑换码";
         for each(button0 in buttons)
         {
            button0.mouseEnabled = false;
            button0.alpha = 0.35;
         }
      }
      
      public function gotoClick(e:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function gotoClick2(e:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function gotoClick3(e:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function gotoClick4(e:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function click(e:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function morePan() : *
      {
         this.visible = false;
         return;
      }
      
      public function yesFun(data0:*) : *
      {
         this.visible = false;
         return;
      }
      
      public function noFun() : *
      {
         Game.uiGroup.loadingUI.hide();
         Game.uiGroup.checkTip.showCheck2("网络错误！",2);
      }
      
      public function getGift() : *
      {
         this.visible = false;
         return;
      }
      
      public function getGift2() : *
      {
         this.visible = false;
         return;
      }
      
      public function getGift3() : *
      {
         this.visible = false;
         return;
      }
      
      public function getGift4() : *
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

