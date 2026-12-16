package UI.change
{
   import body.hero.CarDefine;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import gameAll.data.CarItemsData;
   import gameAll.high.HighArena_All;
   
   public class CarItemsTip extends Sprite
   {
      
      public var title_txt:TextField;
      
      public var txt:TextField;
      
      public function CarItemsTip()
      {
         super();
         this.txt.autoSize = "left";
         this.txt.wordWrap = true;
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function inData(aid:CarItemsData, noDefenceTypeB:Boolean = false) : *
      {
         var define0:CarDefine = aid.getDefine();
         var title_str0:String = define0.name;
         if(aid.skinB)
         {
            this.title_txt.htmlText = this.getColor("[皮肤] " + title_str0,"#00FFFF");
            this.txt.htmlText = this.getColor("无战斗属性","#00FFFF") + "<br />" + this.getFontColor("使用后覆盖实际战车外观，并采用该战车原版武器挂点。") + "<br />" + this.getColor("实际战车继续提供全部属性、技能和碰撞。","#FFFF00");
            return;
         }
         this.title_txt.htmlText = this.getColor(title_str0,"#FFFFFF");
         var str:String = "";
         var vehicleColor0:String = "#00FFFF";
         if(aid.getVehicleType() == CarDefine.VEHICLE_HEAVY) vehicleColor0 = "#FF0000";
         else if(aid.getVehicleType() == CarDefine.VEHICLE_MEDIUM) vehicleColor0 = "#FFFF00";
         else if(aid.getVehicleType() == CarDefine.VEHICLE_LIGHT) vehicleColor0 = "#00FF00";
         str += this.getFontColor("车辆类型：") + this.getColor(aid.getVehicleTypeLabel(),vehicleColor0) + "<br />";
         str += this.getFontColor("当前耐久：") + int(aid.getNowLife()) + "<br />";
         str += this.getFontColor("当前防御：") + int(aid.getNowDefence()) + "<br />";
         str += this.getFontColor("负载点数：") + (aid.getBaseLoadPoints() < 0 ? "未配置" : String(aid.getBaseLoadPoints())) + "<br />";
         str += this.getFontColor("能量点数：") + (aid.getBaseEnergyPoints() < 0 ? "未配置" : String(aid.getBaseEnergyPoints())) + "<br />";
         str += this.getColor(define0.description,"#FF66FF") + "<br />";
         this.txt.htmlText = str;
      }
      
      public function inData_byDefine(define0:CarDefine, specialType:String = "") : *
      {
         var da0:CarItemsData = new CarItemsData();
         da0.baseLabel = define0.id;
         da0.color = "green";
         this.inData(da0,true);
      }
      
      public function inData_byHighArena_All(d0:HighArena_All) : *
      {
         this.title_txt.text = d0.extra.name;
         var str:String = "";
         str += this.getColor("积分：" + d0.score,"#FFFF00") + "<br />";
         var nolevelStr:String = this.getColor("(比你高)","#FF0000");
         var dps0:Number = Math.round(Game.gameData.getAllDps());
         if(Math.round(Number(d0.extra.dps)) < dps0)
         {
            nolevelStr = this.getColor("(比你低)","#00FF00");
         }
         else if(Math.round(Number(d0.extra.dps)) == dps0)
         {
            nolevelStr = this.getColor("(打平)","#00FFFF");
         }
         str += this.getColor("战斗力：" + Math.round(Number(d0.extra.dps)),"#FF66FF") + nolevelStr + "<br />";
         str += this.getFontColor("耐久值：") + d0.extra.life + "<br />";
         str += this.getFontColor("防御值：") + d0.extra.defence;
         this.txt.htmlText = str;
      }
      
      public function inData_bySkill(btn0:SimpleButton) : *
      {
         trace("显示：" + btn0.name);
         var str:String = "sdfasdfadsf";
         this.txt.htmlText = str;
      }
      
      private function getFontColor(str:String) : String
      {
         var _color1:String = "#CCCCCC";
         return "<font color=\'" + _color1 + "\'>" + str + "</font>";
      }
      
      private function getColor(str:String, _color1:String = "#999999") : String
      {
         return "<font color=\'" + _color1 + "\'>" + str + "</font>";
      }
   }
}

