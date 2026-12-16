package UI.items
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import gameAll.data.AdditionalData;
   import gameAll.data.GoodsItemsData;
   import items.ItemsDefine;
   import gameAll.data.GameData;
   
   public class ItemsInfoTip extends Sprite
   {
      
      public var title_txt:TextField;
      
      public var titleTxt2:TextField;
      
      public var txt:TextField;
      
      public var dpsTxt:TextField;
      
      public var dpsTxt2:TextField;
      
      internal var colorArr:Array = ["#FFFFFF","#00FFFF","#FFFF00","#FF6600","#66FF00"];
      
      public function ItemsInfoTip()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.title_txt.autoSize = "center";
         this.title_txt.wordWrap = false;
         this.txt.autoSize = "left";
         this.txt.wordWrap = true;
      }
      
      public function showThunderChip() : void
      {
         this.title_txt.htmlText=this.getFontColor("投影X雷霆","#00FFFF");
         this.titleTxt2.text="";
         if(this.dpsTxt != null) this.dpsTxt.text="";
         if(this.dpsTxt2 != null) this.dpsTxt2.text="";
         this.txt.htmlText=this.getFontColor("技能：雷电降临\n","#FFFF00")+this.getFontColor("6道雷电，每道造成芯核攻击500%的基础伤害，保留敌方减伤。召唤雷霆在玩家前方释放一次，攻击结束退场。\n\n冷却：30秒\n装备能量占用：1\n局内无能量消耗\n\n拖至开放技能槽装备，拖回背包卸下。","#CCCCCC");
      }
      public function showTestCore(equipped0:Boolean, coreType0:String = "base") : void
      {
         this.title_txt.htmlText = this.getFontColor("测试芯核","#00FFFF");
         this.titleTxt2.text = "";
         if(this.dpsTxt != null) this.dpsTxt.text = "";
         if(this.dpsTxt2 != null) this.dpsTxt2.text = "";
         this.txt.htmlText = this.getFontColor("芯核类型：","#CCCCCC") + this.getFontColor(coreType0 == "boss" ? "BOSS芯核" : (coreType0 == "special" ? "特殊芯核" : "基础芯核"),coreType0 == "boss" ? "#FF0000" : (coreType0 == "special" ? "#FF9900" : "#00FF00")) + "\n\n" +
            this.getFontColor("装载后效果：\n","#FFFF00") +
            this.getFontColor("攻击 +90000\n耐久 +90000\n防御 +90000\n射击 +200%\n控制 +200%\n体能 +200%\n防御 +200%","#FF99FF") + "\n\n" +
            this.getFontColor("负载点数：99\n能量点数：99\n技能槽位：4","#00FFFF") + "\n\n" +
            this.getFontColor(equipped0 ? "拖回背包卸载" : "拖至中央芯核槽装载；单击可出售","#CCCCCC");
      }

      public function inData(aid:GoodsItemsData) : *
      {
         if(aid!=null && GameData.armorIndex(aid.name)>=0) { this.showArmor(GameData.armorIndex(aid.name)); return; }
         if(aid != null && (aid.type == "chip" || aid.type == "crystal" || aid.name.indexOf("chipBag") == 0))
         {
            this.title_txt.text = aid.type == "crystal" ? "拓展模块占位" : "旧芯片占位（已停用）";
            this.titleTxt2.text = "";
            this.txt.text = aid.type == "crystal" ? "保留晶体图片作为模块占位，当前无属性加成。" : "旧版属性芯片已退役，仅作兼容占位，无属性、成长或技能效果。";
            return;
         }

         var add0:AdditionalData = null;
         var define0:ItemsDefine = aid.getDefine();
         this.title_txt.htmlText = this.getFontColor(aid.cnName,this.colorArr[define0.dropLevel - 1]);
         this.titleTxt2.x = this.title_txt.x + this.title_txt.width;
         if(aid.type == "chip")
         {
            this.titleTxt2.text = aid.affixLevel + 1 + "级";
         }
         else
         {
            this.titleTxt2.text = "";
         }
         var str0:String = "";
         str0 += this.getFontColor(define0.description,"#CCCCCC") + "\n";
         if(aid.isPurpleChip())
         {
            str0 += this.getFontColor("\n成长型：人物等级+" + aid.getPurpleGrowthLevel(),"#FF72FF") + "\n";
            str0 += this.getFontColor("（人物等级+原生成长+芯片成长高于武器基础等级时，才会触发共鸣。）","#FF72FF") + "\n";
         }
         if(aid.type != "card")
         {
            str0 += this.getFontColor("\n价格：","#FFFF00") + aid.getSellPrice() + " G币";
         }
         if(aid.addArr.length > 0)
         {
            add0 = new AdditionalData();
            add0.inData_byArr(aid.addArr);
            str0 += this.getFontColor("\n装备后效果：\n","#FFFF00") + this.getFontColor(add0.getInfo(),"#FF99FF") + "\n";
         }
         this.txt.htmlText = str0;
      }
      
      public function inData_byDefine(define0:ItemsDefine, shopChipShowB:Boolean = false, specialType:String = "", showRandomB:Boolean = false) : *
      {
         if(define0 != null && (define0.type == "chip" || define0.type == "crystal" || define0.name.indexOf("chipBag") == 0))
         {
            this.title_txt.text = define0.type == "crystal" ? "拓展模块占位" : "旧芯片占位（已停用）";
            this.titleTxt2.text = "";
            this.txt.text = define0.type == "crystal" ? "保留晶体图片作为模块占位，当前无属性加成。" : "旧版属性芯片已退役，仅作兼容占位，无属性、成长或技能效果。";
            return;
         }

         if(define0!=null && GameData.armorIndex(define0.name)>=0) { this.showArmor(GameData.armorIndex(define0.name)); return; }
         var nowLevel0:int = 0;
         var minLevel0:int = 0;
         var add0:AdditionalData = null;
         if(showRandomB)
         {
            this.showRandom();
            return;
         }
         if(specialType.indexOf("offlineMCoin:") == 0)
         {
            this.showMCoinFast(specialType.split(":")[1]);
            return;
         }
         if(int(specialType) > 0)
         {
            this.showFast(define0,specialType);
            return;
         }
         this.titleTxt2.x = this.title_txt.x + this.title_txt.width;
         this.titleTxt2.text = "";
         var affixLevelText0:String = "";
         if(define0.type == "chip")
         {
            if(define0.affixLevel >= 1)
            {
               this.titleTxt2.text = define0.affixLevel + 1 + "级";
               affixLevelText0 = this.titleTxt2.text;
            }
         }
         this.title_txt.text = affixLevelText0 + define0.cnName;
         this.titleTxt2.text = "";
         var str0:String = "";
         str0 += this.getFontColor(define0.description,"#CCCCCC") + "\n";
         if(shopChipShowB)
         {
            if(define0.name.indexOf("_chip") > 0)
            {
               nowLevel0 = Game.gameData.level + 1;
               minLevel0 = nowLevel0 - 4;
               if(minLevel0 < 1)
               {
                  minLevel0 = 1;
               }
               str0 += this.getFontColor("芯片等级与你的人物等级相关，当前芯片等级在" + minLevel0 + "~" + (nowLevel0 + 6) + "级之间。","#FF72FF") + "\n";
            }
         }
         if(define0.addArr.length > 0)
         {
            add0 = new AdditionalData();
            add0.inData_byArr(define0.addArr);
            str0 += this.getFontColor(add0.getInfo(),"#FF99FF") + "\n";
         }
         this.txt.htmlText = str0;
      }

      public function showMCoinFast(value0:String) : *
      {
         this.title_txt.text = "直接获得M币";
         this.titleTxt2.text = "";
         this.txt.htmlText = "直接获得 " + value0 + " M币";
      }
      
      public function showFast(define0:ItemsDefine, specialType:String = "") : *
      {
         var title0:String = "";
         var back0:String = "";
         if(define0.name == "GCoin_card_4")
         {
            title0 = "直接获得G币";
            back0 = "G币";
         }
         else if(define0.name == "exp_card_directly")
         {
            title0 = "直接获得经验值";
            back0 = "经验值";
         }
         this.title_txt.text = title0;
         this.titleTxt2.text = "";
         var str0:String = "" + "直接获得 " + specialType + " " + back0;
         this.txt.htmlText = str0;
      }
      
      public function showRandom() : *
      {
         this.title_txt.text = "随机材料";
         this.titleTxt2.text = "";
         var str0:String = "根据人物等级获得随机材料";
         this.txt.htmlText = str0;
      }
      
      private function getFontColor(str:String, _color1:String = "#999999") : String
      {
         return "<font color=\'" + _color1 + "\'>" + str + "</font>";
      }

      public function showArmor(type0:int) : void
      {
         this.title_txt.text=GameData.armorNames[type0]; this.titleTxt2.text="";
         if(this.dpsTxt!=null) this.dpsTxt.text=""; if(this.dpsTxt2!=null) this.dpsTxt2.text="";
         this.txt.htmlText=this.getFontColor("防御 +1000\n耐久 +1000\n负载消耗：1","#FF99FF");
      }
      public function showProjectionChip(skill0:int) : void
      {
         this.title_txt.text=skill0>=0 ? GameData.projectionDefinitions[skill0].name : "技能芯片";
         this.titleTxt2.text=""; if(this.dpsTxt != null) this.dpsTxt.text=""; if(this.dpsTxt2 != null) this.dpsTxt2.text="";
         this.txt.text=Game.gameData.projectionDescription(skill0)+"\n拖至技能槽装备，拖回背包卸下。";
      }
   }
}
