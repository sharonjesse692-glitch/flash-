package gameAll.data
{
   import data.TextWay;
   import items.ItemsDefine;
   
   public class GoodsItemsData extends ItemsData
   {
      
      public var affixLevel:int = 0;
      
      private var _nowNum:String = "37";
      
      public var define:* = new Object();
      
      public var addArr:Array = [];
      
      public function GoodsItemsData()
      {
         super();
      }
      
      public function get nowNum() : int
      {
         return int(TextWay.getText(this._nowNum));
      }
      
      public function set nowNum(v0:int) : *
      {
         this._nowNum = TextWay.toCode(String(v0));
      }
      
      public function inData_byDefine(id:ItemsDefine) : *
      {
         imgLabel = id.imgLabel;
         name = id.name;
         cnName = id.cnName;
         type = id.type;
         this.define = id;
         if(type != "chip")
         {
            this.addArr = id.addArr;
         }
      
         if(this.type == "chip" || this.name.indexOf("chipBag") == 0)
         {
            this.imgLabel = "itemsUI/blue_chip";
            this.cnName = "旧芯片占位（已停用）";
            this.addArr = [];
         }
         else if(this.type == "crystal")
         {
            this.cnName = "拓展模块占位";
            this.addArr = [];
         }
      }
      
      override public function inData_byObj(obj0:Object) : *
      {
         var define0:ItemsDefine = null;
         super.inData_byObj(obj0);
         this.nowNum = obj0.nowNum;
         this.affixLevel = obj0.affixLevel;
         if(type == "chip")
         {
            this.addArr = obj0.addArr is Array ? obj0.addArr : [];
         }
         else
         {
            define0 = this.getDefine();
            if(define0 != null)
            {
               this.define = define0;
               this.addArr = define0.addArr;
            }
            else
            {
               define0 = new ItemsDefine();
               define0.type = type;
               define0.name = name;
               define0.cnName = cnName;
               define0.imgLabel = imgLabel;
               define0.addArr = obj0.addArr is Array ? obj0.addArr : [];
               this.define = define0;
               this.addArr = define0.addArr;
            }
         }
      
         if(this.type == "chip" || this.name.indexOf("chipBag") == 0)
         {
            this.imgLabel = "itemsUI/blue_chip";
            this.cnName = "旧芯片占位（已停用）";
            this.addArr = [];
         }
         else if(this.type == "crystal")
         {
            this.cnName = "拓展模块占位";
            this.addArr = [];
         }
      }
      
      public function copy(num:int = 0) : GoodsItemsData
      {
         var gid:GoodsItemsData = new GoodsItemsData();
         gid.inData_byObj(this);
         if(num >= 0)
         {
            gid.nowNum = num;
         }
         return gid;
      }
      
      public function inData_byMe() : *
      {
         this.define = this.getDefine();
      
         if(this.type == "chip" || this.name.indexOf("chipBag") == 0)
         {
            this.imgLabel = "itemsUI/blue_chip";
            this.cnName = "旧芯片占位（已停用）";
            this.addArr = [];
         }
         else if(this.type == "crystal")
         {
            this.cnName = "拓展模块占位";
            this.addArr = [];
         }
      }
      
      public function clearData() : *
      {
         this.define = null;
      }
      
      public function getSellPrice() : int
      {
         if(!this.define.hasOwnProperty("price"))
         {
            this.define = this.getDefine();
         }
         if(this.define.type == "chip")
         {
            return Game.gameDefine.getChipPrice(name,this.affixLevel);
         }
         return this.define.price * this.nowNum / 4;
      }
      
      public function getDefine() : ItemsDefine
      {
         return Game.itemsDefineGroup.getDefine(name);
      }
      
      public function getAddData() : AdditionalData
      {
         var ad0:AdditionalData = new AdditionalData();
         if(this.type != "chip" && this.type != "crystal")
         {
            ad0.inData_byArr(this.addArr);
         }
         return ad0;
      }

      public function isPurpleChip() : Boolean
      {
         return type == "chip" && name.indexOf("purple_chip") >= 0;
      }

      public function getPurpleGrowthLevel() : int
      {
         return 0;
      }
      
      public function getChipText() : String
      {
         return "0|";
      }
      
      public function inData_byChipText(str0:String) : *
      {
         this.affixLevel = 0;
         this.addArr = [];
         this.cnName = "旧芯片占位（已停用）";
      }
   }
}

