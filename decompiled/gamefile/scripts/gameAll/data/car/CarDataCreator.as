package gameAll.data.car
{
   import body.hero.CarDefine;
   import gameAll.data.CarItemsData;
   import items.ItemsBody;
   
   public class CarDataCreator
   {
      
      public static var colorArr:Array = ["white","blue","yellow","orange","green"];
      
      public static var colorCnArr:Array = ["白色","蓝色","金色","橙色","绿色","紫色"];
      
      public static var colorNumArr:Array = [[0],[2,4],[3,5],[5,7],[7],[7]];
      
      public static var colorMulArr:Array = [1,1.2,1.5,1.8,2.8,2.8];
      
      public static var colorColorArr:Array = ["#FFFFFF","#00FFFF","#FFFF00","#FF6600","#00FF00","#FF33FF"];
      
      public function CarDataCreator()
      {
         super();
      }
      
      public static function test() : *
      {
         for(var i:int = 0; i < 10; i++)
         {
            trace(getColorNum("blue"));
         }
      }
      
      public static function hitAddData(items0:ItemsBody) : *
      {
         var da0:CarItemsData = null;
         var lv0:int = items0.define.affixLevel + 1;
         var lv2:int = lv0 - Math.random() * 5;
         if(lv2 < 1)
         {
            lv2 = 1;
         }
         var enemyType0:String = items0.enemyType;
         var d0:CarDefine = Game.defineGroup.getCarDefine_byInstallLevel(lv2,"G");
         if(Boolean(d0))
         {
            da0 = Game.gameData.carItems.addItems(d0.id,true,null);
            if(!(Game.LG.state == "specialExtra" && Game.LG.index == 10))
            {
               setNormalData(da0,lv2,enemyType0);
            }
            return;
         }
         throw new Error("没找到等级" + lv2 + "的G币车。");
      }
      
      public static function getNormalData(lv0:int, color0:String) : CarItemsData
      {
         var d0:CarDefine = Game.defineGroup.getCarDefine_byInstallLevel(lv0,"G");
         var da0:CarItemsData = new CarItemsData();
         if(Boolean(d0))
         {
            da0.baseLabel = d0.id;
            setNormalData(da0,lv0,"super",color0);
            return da0;
         }
         throw new Error("没找到等级" + lv0 + "的G币车。");
      }
      
      public static function setNormalData(da0:CarItemsData, lv0:int, enemyType0:String, setColor0:String = "") : *
      {
         da0.affixLevel = 0;
         da0.levelOverride = 0;
         da0.color = "white";
         da0.extraObj = {};
         da0.defenceType = "mixed";
         da0.upgradeNum = 0;
         da0.strengthenNum = 0;
      }
      
      public static function setShopData(da0:CarItemsData, levelRange0:int = 9) : *
      {
         da0.affixLevel = 0;
         da0.levelOverride = 0;
         da0.color = "white";
         da0.extraObj = {};
         da0.defenceType = "mixed";
         da0.upgradeNum = 0;
         da0.strengthenNum = 0;
      }
      
      public static function setExchangeData(da0:CarItemsData, levelRange0:int = 9, color:String = "green") : *
      {
         da0.affixLevel = 0;
         da0.levelOverride = 0;
         da0.color = "white";
         da0.extraObj = {};
         da0.defenceType = "mixed";
         da0.upgradeNum = 0;
         da0.strengthenNum = 0;
      }
      
      public static function setCustomData(da0:CarItemsData) : *
      {
         da0.affixLevel = 0;
         da0.levelOverride = 0;
         da0.color = "white";
         da0.extraObj = {};
         da0.defenceType = "mixed";
         da0.upgradeNum = 0;
         da0.strengthenNum = 0;
      }
      
      public static function setUpgradeData(da0:CarItemsData) : *
      {
         da0.affixLevel = 0;
         da0.levelOverride = 0;
         da0.color = "white";
         da0.extraObj = {};
         da0.defenceType = "mixed";
         da0.upgradeNum = 0;
         da0.strengthenNum = 0;
      }
      
      public static function getColorNum(color0:String) : int
      {
         return 0;
      }
      
      public static function getColorCn(color0:String) : String
      {
         return "";
      }
      
      public static function getColorCEn(color0:String) : String
      {
         var index0:int = colorCnArr.indexOf(color0);
         return colorArr[index0];
      }
      
      public static function getColorColor(color0:String) : String
      {
         return "#FFFFFF";
      }
      
      public static function getColorMul(color0:String) : Number
      {
         return 1;
      }
   }
}

