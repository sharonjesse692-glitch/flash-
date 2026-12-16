package gameAll.data
{
   import body.define.OneArmsDefine;
   import data.TextWay;
   
   public class ArmsItemsData extends ItemsData
   {

      public var baseLabel:String = "";
      
      public var type2:String = "arms";
      
      public var color:int = 0;
      
      private var _strengLevel:String = "";
      
      public var baseEnergy:Number = 0;
      
      public var baseEnergyRate:Number = 0;
      
      public var nowEnergy:Number = 0;
      
      public var maxEnergy:Number = 0;
      
      public var maxEnergyRate:Number = 0;
      
      public var add:AdditionalData = new AdditionalData();
      
      public var addSelf:AdditionalData = new AdditionalData();
      
      public var maxHoleNum:int = 4;
      
      public var nowHoleNum:int = 0;
      
      public var holeArr:Array = [];
      
      public var chipHole:* = new Object();
      
      public var dpsHurt:Number = 0;
      
      public var define:OneArmsDefine;

      public var researchMaxLevel:int = 0;
      
      public function ArmsItemsData()
      {
         super();
         this.strengLevel = 0;
      }
      
      public function fleshData() : *
      {
         var n:* = undefined;
         var addArr0:Array = null;
         var add1:AdditionalData = null;
         var add2:AdditionalData = null;
         var zuobi0:String = null;
         var fireFairyUnlockedNum:int = 0;
         var fireFairyEquippedNum:int = 0;
         // 火神炮保留独立备弹规则。
         var blockEnergyChipB:Boolean = this.define != null && this.define.id == "fireFairy";
         this.add = new AdditionalData();
         // 拓展模块尚未实现：旧晶体仅保留素材和槽位，不合并属性。
          this.add.addData(this.addSelf);
         if(blockEnergyChipB && Game.gameData != null && Game.gameData.armsItems != null)
         {
            for(n in Game.gameData.armsItems.armsState)
            {
               if(Game.gameData.armsItems.armsState[n] == "")
               {
                  fireFairyUnlockedNum++;
               }
            }
            fireFairyEquippedNum = Game.gameData.armsItems.equArr.length;
            this.maxEnergy = (fireFairyUnlockedNum - fireFairyEquippedNum + 1) * 100;
            if(this.maxEnergy < 100)
            {
               this.maxEnergy = 100;
            }
         }
         else
         {
            if(this.define != null && (this.define.id == "candle_atropos" || this.define.id == "strangler")) { this.baseEnergy=1000; this.maxEnergy=1000; }
            else this.maxEnergy = 2 * this.baseEnergy * (this.add.energy_max + 1);
         }
         this.maxEnergyRate = this.baseEnergyRate * (1 + this.add.energy_rate);
         var d0:OneArmsDefine = this.define;
         this.define.itemsData = this;
         this.define.fleshData();
         this.dpsHurt = 0; // 旧DPS加成不再参与基础攻击。
         if(Game.gameState != "gaming")
         {
            this.nowEnergy = this.maxEnergy;
         }
      }
      
      public function fillEnergy() : *
      {
         this.nowEnergy = this.maxEnergy;
      }

      public function hasInfiniteEnergy() : Boolean
      {
         return this.baseLabel == "soya" || this.define != null && this.define.id == "soya";
      }
      
      public function addEnergy(value:Number) : *
      {
         if((Game.gameData.modInfiniteEnergy || this.hasInfiniteEnergy()) && value < 0)
         {
            this.nowEnergy = this.maxEnergy;
            return;
         }
         this.nowEnergy += value * this.maxEnergy;
         if(this.nowEnergy < 0)
         {
            this.nowEnergy = 0;
         }
         else if(this.nowEnergy > this.maxEnergy)
         {
            this.nowEnergy = this.maxEnergy;
         }
      }
      
      public function setEnergy(value:Number) : *
      {
         if((Game.gameData.modInfiniteEnergy || this.hasInfiniteEnergy()) && value < 0)
         {
            this.nowEnergy = this.maxEnergy;
            return;
         }
         this.nowEnergy += value;
         if(this.nowEnergy < 0)
         {
            this.nowEnergy = 0;
         }
         else if(this.nowEnergy > this.maxEnergy)
         {
            this.nowEnergy = this.maxEnergy;
         }
      }
      
      public function getEnergyPer() : Number
      {
         if(Game.gameData.modInfiniteEnergy || this.hasInfiniteEnergy())
         {
            this.nowEnergy = this.maxEnergy;
            return 1;
         }
         return this.nowEnergy / this.maxEnergy;
      }
      
      override public function inData_byObj(obj:Object) : *
      {
         var n:* = undefined;
         var m:* = undefined;
         var pro0:String = null;
         var gd0:* = undefined;
         var gd1:* = undefined;
         var pro_arr:Array = ["baseLabel","type2","color","strengLevel","baseEnergy","baseEnergyRate","nowEnergy","nowHoleNum","dpsHurt"];
         for(n in pro_arr)
         {
            pro0 = pro_arr[n];
            this[pro0] = obj[pro0];
         }
         if(obj.hasOwnProperty("researchMaxLevel"))
         {
            this.researchMaxLevel = Math.max(0,int(obj.researchMaxLevel));
         }
         else
         {
            this.researchMaxLevel = Math.max(0,this.getLevel());
         }
         super.inData_byObj(obj);
         if(Boolean(obj.chipHole.hasOwnProperty("affixLevel")))
         {
            this.chipHole = new GoodsItemsData();
            this.chipHole.inData_byObj(obj.chipHole);
         }
         else
         {
            this.chipHole = new Object();
         }
         this.holeArr.length = 0;
         for(m in obj.holeArr)
         {
            gd0 = obj.holeArr[m];
            gd1 = new GoodsItemsData();
            if(Boolean(gd0.hasOwnProperty("affixLevel")))
            {
               gd1.inData_byObj(gd0);
            }
            else
            {
               gd1 = new Object();
            }
            this.holeArr.push(gd1);
         }
      }
      
      public function copy() : ArmsItemsData
      {
         var newid:ArmsItemsData = new ArmsItemsData();
         newid.inData_byObj(this);
         return newid;
      }
      
      public function getCritDps() : Number
      {
         return this.getCrit_pro() * this.getCrit_mul();
      }
      
      public function getCrit_pro() : Number
      {
         return this.add.crit_pro + this.define.crit_pro;
      }
      
      public function getCrit_mul() : Number
      {
         return this.add.crit_mul + this.define.crit_mul;
      }
      
      public function getLoadCost() : Number
      {
         if(this.define != null && this.define.xmlData.loadPoints.length() > 0)
            return Math.max(0,Number(this.define.xmlData.loadPoints));
         return 1;
      }

      public function upgradeStrengLevel(lv0:int = 1) : *
      {
         return;
      }
      
      public function getArmsDefine() : OneArmsDefine
      {
         if(this.baseLabel == null || this.baseLabel == "")
         {
            if(Boolean(imgLabel))
            {
               this.baseLabel = imgLabel.split("/")[1];
            }
         }
         var d0:OneArmsDefine = Game.defineGroup.getAD_byStr(this.baseLabel,"",this);
         d0.itemsData = this;
         return d0;
      }

      public function getPurpleChipGrowthLevel() : int
      {
         return 0;
      }

      public function getNativeGrowthLevel() : int
      {
         return 0;
      }

      public function getPurpleGrowthCalculatedLevel() : int
      {
         return this.define.originalCommonLevel;
      }

      public function canInstallPurpleChip() : Boolean
      {
         return false;
      }

      public function getPurpleChipBlockReason() : String
      {
         return "旧版属性芯片已停用。";
      }

      public function hasLevelGrowth() : Boolean
      {
         return false;
      }
      
      public function addData(aid:ArmsItemsData) : *
      {
         this.add.addData(aid.add);
      }
      
      public function inData_byDefine() : *
      {
         var oad:OneArmsDefine = this.getArmsDefine();
         if(oad.level > this.researchMaxLevel)
         {
            this.researchMaxLevel = oad.level;
         }
         this.inData_byOther(oad);
      }
      
      public function inData_byOther(oad:OneArmsDefine) : *
      {
         this.define = oad;
         name = oad.name;
         cnName = oad.name;
         imgLabel = oad.father + "/" + oad.imgLabel;
         this.baseEnergy = oad.energyUse;
         this.baseEnergyRate = oad.energyRate;
         this.addSelf.inData_byArr(oad.addArr);
         this.define.itemsData = this;
      }
      
      public function getLevel() : int
      {
         var arr2:Array = this.baseLabel.split("_lv");
         return int(arr2[1]) - 1;
      }

      public function getResearchMaxLevel() : int
      {
         return 0;
      }
      
      public function getID() : String
      {
         var arr2:Array = this.baseLabel.split("_lv");
         return String(arr2[0]);
      }
      
      public function get strengLevel() : Number
      {
         return 0;
      }
      
      public function set strengLevel(v0:Number) : *
      {
         return;
      }
      
      public function toString() : String
      {
         var n:String = null;
         var str:String = "";
         for(n in this)
         {
            str += n + ":" + this[n] + ",";
         }
         return "*** site:" + site + "   baseLabel:" + this.baseLabel;
      }
   }
}

