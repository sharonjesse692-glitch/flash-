package gameAll.data
{
   import body.hero.CarDefine;
   import gameAll.define.car.CarStrengthenDefine;
   
   public class CarItemsData extends ItemsData
   {
      
      public static var maxUpgrageNum:int = 0;
      
      public var baseLabel:String = "";
      
      private var _upgradeNum:String = "0";
      
      private var _strengthenNum:String = "0";
      
      public var affixLevel:int = 0;

      public var levelOverride:int = 0;
      
      public var color:String = "white";
      
      public var defenceType:String = "mixed";
      
      public var extraObj:Object = {};

      public var skinB:Boolean = false;
      
      private var _define:CarDefine = null;
      
      public function CarItemsData()
      {
         super();
      }
      
      override public function inData_byObj(obj:Object) : *
      {
         this.baseLabel = obj.baseLabel;
         super.inData_byObj(obj);
         this.upgradeNum = 0;
         this.strengthenNum = 0;
         this.affixLevel = 0;
         this.levelOverride = 0;
         this.color = "white";
         this.defenceType = "mixed";
         this.extraObj = {};
         this.skinB = obj.hasOwnProperty("skinB") && Boolean(obj.skinB);
      }
      
      public function swapToData(da0:CarItemsData) : *
      {
         var n:* = undefined;
         var pro0:String = null;
         var pro_arr:Array = ["baseLabel","upgradeNum","strengthenNum","affixLevel","levelOverride","color","defenceType","extraObj"];
         for(n in pro_arr)
         {
            pro0 = pro_arr[n];
            this[pro0] = da0[pro0];
         }
         this._define = null;
      }
      
      public function getArmsDefine() : CarDefine
      {
         return Game.defineGroup.getCarDefine(this.baseLabel);
      }
      
      public function getDefine() : CarDefine
      {
         if(Boolean(this._define))
         {
            return this._define;
         }
         this._define = this.getArmsDefine();
         return this._define;
      }
      
      public function getDefenceType() : String
      {
         return "mixed"; // 旧存档字段仅作兼容，不参与克制。
      }
      
      public function getVehicleType() : String
      {
         return this.getDefine().vehicleType;
      }

      public function getVehicleTypeLabel() : String
      {
         return this.getDefine().getVehicleTypeLabel();
      }

      public function getBaseLoadPoints() : int
      {
         return this.getDefine().baseLoadPoints < 0 ? 6 : this.getDefine().baseLoadPoints;
      }

      public function getBaseEnergyPoints() : int
      {
         return this.getDefine().baseEnergyPoints;
      }

      public function getExtraObjText() : String
      {
         return "";
      }
      
      public function getSellPrice() : int
      {
         return Game.newDG.getCarPrice_byLevel(this.getDefine().mustLevel);
      }

      public function getSkinSellPrice() : int
      {
         return this.getDefine().price;
      }
      
      public function fleshByDefine() : *
      {
         var d0:CarDefine = this.getDefine();
         type = "car";
         name = d0.id;
         cnName = d0.name;
         imgLabel = d0.getImgLabel();
      }

      public function convertToSkin() : *
      {
         this.skinB = true;
         this.upgradeNum = 0;
         this.strengthenNum = 0;
         this.affixLevel = 0;
         this.defenceType = "";
         this.extraObj = {};
         this.buyDate = "";
         this.newB = true;
      }
      
      public function setMcarNowLevel(lv0:int) : *
      {
         this.upgradeNum = 0;
      }
      
      private function getLevel_byUpgradeNum(num0:int) : int
      {
         return 1;
      }
      
      private function getInstallLevel_byUpgradeNum(num0:int) : int
      {
         return 1;
      }
      
      public function getNowLevel() : int
      {
         return 1;
      }
      
      public function getNowInstallLevel() : int
      {
         return 1;
      }
      
      public function getNowLife() : int
      {
         return this.skinB ? 0 : this.getDefine().baseLife;
      }
      
      public function getNowDefence() : int
      {
         return this.skinB ? 0 : this.getDefine().defenceValue;
      }
      
      public function getBaseLife() : int
      {
         return this.getNowLife();
      }
      
      public function getBaseDefence() : int
      {
         return this.getNowDefence();
      }
      
      public function getMaxUpgradeB() : Boolean
      {
         return true;
      }
      
      public function getMaxUpgradeLevel() : int
      {
         return 0;
      }
      
      public function getNextLevel() : int
      {
         return 1;
      }
      
      public function getNextBaseLife() : int
      {
         return this.skinB ? 0 : this.getDefine().baseLife;
      }
      
      public function getNextBaseDefence() : int
      {
         return this.skinB ? 0 : this.getDefine().defenceValue;
      }
      
      public function getNextMustHeroLevel() : int
      {
         return 1;
      }
      
      public function getNextMustM() : int
      {
         return 0;
      }
      
      public function getNowUpgradeText() : String
      {
         return "车辆等级系统已移除";
      }
      
      public function getNextUpgradeText() : String
      {
         return "无";
      }
      
      public function upgrade() : *
      {
         return;
      }
      
      public function getMaxStrengthenB() : Boolean
      {
         return true;
      }
      
      public function getMaxStrengthenLevel() : int
      {
         return 0;
      }
      
      public function getNowStrengthenDefine() : CarStrengthenDefine
      {
         return null;
      }
      
      public function getNextStrengthenDefine() : CarStrengthenDefine
      {
         return null;
      }
      
      public function getNowStrengthenText() : String
      {
         return "车辆强化系统已移除";
      }
      
      public function getNextStrengthenText() : String
      {
         return "无";
      }
      
      private function getOneStrengthenText(num0:*) : String
      {
         return "无";
      }
      
      public function strengthen() : *
      {
         return;
      }
      
      public function get strengthenNum() : Number
      {
         return 0;
      }
      
      public function set strengthenNum(v0:Number) : *
      {
         return;
      }
      
      public function get upgradeNum() : Number
      {
         return 0;
      }
      
      public function set upgradeNum(v0:Number) : *
      {
         return;
      }
   }
}

