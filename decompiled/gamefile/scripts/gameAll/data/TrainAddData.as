package gameAll.data
{
   import data.TextWay;
   
   public class TrainAddData
   {
      
      public var skillName:String = "jump";
      
      public var cnName:String = "";
      
      public var type:String = "normal";
      
      public var _value:Number = 0;
      
      public var _level:String = "0";
      
      public var maxLevel:int = 10000000;
      
      public var mustLevel:int = 2;
      
      private var _GCoin:Number = 100;
      
      private var _MCoin:int = 100;
      
      private var _items:Array = [];
      
      public var upgradeB:Boolean = false;
      
      public var d_value:int = 0;
      
      public var baseItems:String = "";
      
      public function TrainAddData()
      {
         super();
      }
      
      public function inData_byObj(obj:*) : *
      {
         this.init();
      }
      
      public function init() : *
      {
         this.level = 0;
         this._value = 0;
         this.fleshMustLevel();
      }
      
      public function getPer() : Number
      {
         if(this.value > 1)
         {
            return int(this.value * 100);
         }
         return int(this.value * 1000) / 10;
      }
      
      public function getNextPer() : Number
      {
         if(this.value > 1)
         {
            return int((this.value + 0.02) * 100);
         }
         return int((this.value + 0.02) * 1000) / 10;
      }
      
      public function fleshMustLevel() : *
      {
         this.mustLevel=1;
      }
      
      public function levelUp(num0:int = 1) : *
      {
         return;
      }
      
      public function get value() : Number
      {
         return 0;
      }
      
      public function get GCoin() : int
      {
         return 0;
      }
      
      public function get MCoin() : int
      {
         return 0;
      }
      
      public function set GCoin(num0:int) : *
      {
         this._GCoin = num0;
      }
      
      public function get items() : Array
      {
         return [];
      }
      
      public function set items(arr0:Array) : *
      {
         this._items = arr0;
      }
      
      public function getTrainB() : int
      {
         return 0; // 训练保留自身等级和费用，不再要求人物等级。
      }
      
      public function get level() : int
      {
         return int(TextWay.getText(this._level));
      }
      
      public function set level(v0:int) : *
      {
         this._level = TextWay.toCode(String(v0));
      }
      
      public function setLevel(lv0:int) : *
      {
         this.init();
      }
      
      public function isZuobi() : Boolean
      {
         return false;
      }
   }
}

