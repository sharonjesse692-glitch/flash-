package body.hurt
{
   import gameAll.data.ArmsItemsData;
   
   public class HurtCount
   {
      
      public static var type:Array = ["mixed","motion","energy","boom"];
      
      public static var defenceCn:Array = ["混合装甲","爆炸反应装甲","复合装甲","电磁干扰装甲"];
      
      public static var attackCn:Array = ["混合","动能","束能","爆炸"];
      
      public static var rate:Array = [[1,1,1,1],[1,1,1,1],[1,1,1,1],[1,1,1,1]];
      
      public static var defence_type:Array = ["mixed"];
      
      public function HurtCount()
      {
         super();
      }
      
      public static function getHurt(value:Number, attack:String, defence:String) : Number
      {
         // 保留旧接口签名，所有攻击与装甲组合均不再产生克制修正。
         return value;
      }
      
      public static function getDefenceCn(str0:String) : String
      {
         return "已移除";
      }
      
      public static function getAttackCn(str0:String) : String
      {
         var f0:int = type.indexOf(str0);
         if(f0 == -1)
         {
            f0 = 0;
         }
         return attackCn[f0];
      }
      
      public static function getDefenceLabel(str0:String) : String
      {
         return "mixed";
      }
      
      public static function getCritHurt(itemsData:ArmsItemsData, hurt0:Number) : Number
      {
         if(itemsData==null) return 0;
         if(itemsData.define==null)
         {
            itemsData.inData_byDefine();
            itemsData.fleshData();
         }
         var crit_pro:Number = itemsData.getCrit_pro();
         var crit_mul:Number = itemsData.getCrit_mul();
         var random:Number = Math.random();
         if(random <= crit_pro)
         {
            return hurt0 * crit_mul;
         }
         return 0;
      }
      
      public static function getIndex(str:String) : int
      {
         var n:* = undefined;
         for(n in type)
         {
            if(type[n] == str)
            {
               return n;
            }
         }
         return 0;
      }
   }
}

