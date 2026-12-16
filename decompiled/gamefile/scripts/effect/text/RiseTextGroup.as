package effect.text
{
   import data.INIT;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   
   public class RiseTextGroup
   {
      
      // 血条伤害样式独立配置；不参与伤害计算。
      public static var DAMAGE_COLOR:uint = 0xFFE66D;
      public static var DAMAGE_OUTLINE_COLOR:uint = 0x000000;
      public static var DAMAGE_OUTLINE_SIZE:Number = 3;
      public static var DAMAGE_OUTLINE_STRENGTH:Number = 6;
      public static var DAMAGE_FONT:String = "宋体";
      public static var DAMAGE_FONT_SIZE:int = 15;
      public static var DAMAGE_BOSS_FONT_SIZE:int = 19;
      public static var DAMAGE_BOLD:Boolean = true;
      public static var DAMAGE_HOLD_SECONDS:Number = 0.5;
      public static var DAMAGE_BAR_GAP:int = 6;
      public static var DAMAGE_BOSS_X:int = 355;
      public static var DAMAGE_BOSS_Y:int = 18;

      private var barDamage:Dictionary = new Dictionary();
      private var damageTick:int = 0;

      public var arr:Array = [];
      
      public var attackText:RiseText = new RiseText();
      
      public var hurtText:RiseText = new RiseText();
      
      public var con:Sprite;
      
      public function RiseTextGroup()
      {
         super();
      }
      
      public function init() : *
      {
         this.con = Game.gameSprite.textL;
         this.con.addChild(this.attackText);
         this.attackText.visible = false;
         this.con.addChild(this.hurtText);
         this.hurtText.visible = false;
      }
      
      public function addBarDamage(target:*, value:Number) : void
      {
         if(target == null || isNaN(value) || !isFinite(value) || value <= 0) return;
         var entry:Object = this.barDamage[target];
         if(entry == null)
         {
            var field:TextField = new TextField();
            field.mouseEnabled = false;
            field.selectable = false;
            field.autoSize = "left";
            field.filters = [new GlowFilter(DAMAGE_OUTLINE_COLOR,1,DAMAGE_OUTLINE_SIZE,DAMAGE_OUTLINE_SIZE,DAMAGE_OUTLINE_STRENGTH,1)];
            var topBar:Boolean = target.type == "boss";
            var anchor:Rectangle = null;
            if(!topBar && target.define.lifeBar != null) anchor = target.define.lifeBar.getBounds(this.con);
            entry = {field:field,total:0,last:this.damageTick,dirty:true,boss:topBar,positioned:false,anchor:anchor,top:topBar};
            this.barDamage[target] = entry;
            if(topBar) Game.uiGroup.gamingUI.boss_bar.addChild(field);
            else this.con.addChild(field);
         }
         if(this.damageTick - entry.last >= Math.max(1,DAMAGE_HOLD_SECONDS * INIT.FPS)) entry.total = 0;
         entry.total += value;
         entry.last = this.damageTick;
         entry.dirty = true;
      }

      private function barDamageTimer() : void
      {
         ++this.damageTick;
         var target:* = null;
         var entry:Object = null;
         var field:TextField = null;
         var rect:Rectangle = null;
         var boss:Boolean = false;
         for(target in this.barDamage)
         {
            entry = this.barDamage[target];
            field = entry.field;
            if(this.damageTick - entry.last > Math.max(1,DAMAGE_HOLD_SECONDS * INIT.FPS))
            {
               if(field.parent != null) field.parent.removeChild(field);
               delete this.barDamage[target];
               continue;
            }
            boss = entry.top;
            if(entry.dirty || boss != entry.boss)
            {
               field.defaultTextFormat = new TextFormat(DAMAGE_FONT,boss ? DAMAGE_BOSS_FONT_SIZE : DAMAGE_FONT_SIZE,DAMAGE_COLOR,DAMAGE_BOLD);
               field.text = String(Math.round(entry.total));
               entry.dirty = false;
               entry.boss = boss;
            }
            // 顶部读数属于血条自身，使用固定局部坐标，禁止追逐世界层包围盒。
            // 多Boss只显示当前血条目标，其余累计保留但隐藏，不能落到同一位置。
            if(boss)
            {
               field.x = DAMAGE_BOSS_X;
               field.y = DAMAGE_BOSS_Y;
               field.visible = Game.uiGroup.gamingUI.bossBarTarget == target && Game.uiGroup.gamingUI.boss_bar.visible;
               continue;
            }
            rect = entry.anchor;
            if(target.die == 0 && target.define.lifeBar != null)
            {
               rect = target.define.lifeBar.getBounds(this.con);
            }
            if(rect != null)
            {
               entry.anchor = rect;
               field.x = Math.round(rect.right + DAMAGE_BAR_GAP);
               field.y = Math.round(rect.y + (rect.height - field.height) / 2);
               // 靠近屏幕右沿时改放血条下方，保持可读。
               var globalRight:flash.geom.Point = this.con.localToGlobal(new flash.geom.Point(field.x + field.width,field.y));
               if(globalRight.x > Game.stageWidth - 6)
               {
                  field.x = Math.round(rect.right - field.width);
                  field.y = Math.round(rect.bottom + 2);
               }
               var topPoint:flash.geom.Point = this.con.localToGlobal(new flash.geom.Point(field.x,field.y));
               if(topPoint.y < 4)
               {
                  field.y = this.con.globalToLocal(new flash.geom.Point(topPoint.x,4)).y;
               }
               entry.positioned = true;
            }
            field.visible = entry.positioned;
         }
      }

      private function clearBarDamage() : void
      {
         for(var target:* in this.barDamage)
         {
            var field:TextField = this.barDamage[target].field;
            if(field.parent != null) field.parent.removeChild(field);
         }
         this.barDamage = new Dictionary();
         this.damageTick = 0;
      }

      public function addAttackText(str:String, x0:Number = 0, y0:Number = 0, color0:uint = 16777215, life0:Number = 1.5) : *
      {
         if(this.attackText.parent == null)
         {
            this.con.addChild(this.attackText);
         }
         this.attackText.visible = true;
         this.attackText.life_t = 0;
         this.attackText.life = life0 * INIT.FPS;
         this.attackText.textColor = color0;
         this.attackText.setText(str);
         this.attackText.x = x0;
         this.attackText.y = y0;
      }
      
      public function addHurtText(str:String, x0:Number = 0, y0:Number = 0, color0:uint = 16730698, life0:Number = 1.5) : *
      {
         if(this.hurtText.parent == null)
         {
            this.con.addChild(this.hurtText);
         }
         this.hurtText.visible = true;
         this.hurtText.life_t = 0;
         this.hurtText.life = life0 * INIT.FPS;
         this.hurtText.textColor = color0;
         this.hurtText.setText(str);
         this.hurtText.x = x0;
         this.hurtText.y = y0;
      }
      
      public function addText(str:String, x0:Number = 0, y0:Number = 0, color0:uint = 16777215, life0:Number = 2, boarderB:Boolean = false, scale:Number = 1) : RiseText
      {
         var text:RiseText = new RiseText();
         text.life = life0 * INIT.FPS;
         text.setText(str);
         text.textColor = color0;
         if(boarderB)
         {
            text.addFilter();
         }
         text.x = x0;
         text.y = y0;
         this.con.addChild(text);
         text.scaleX = text.scaleY = scale;
         this.arr.push(text);
         return text;
      }
      
      public function clearAll() : *
      {
         this.clearBarDamage();
         var n:* = undefined;
         var text:RiseText = null;
         for(n in this.arr)
         {
            text = this.arr[n];
            if(text.parent != null)
            {
               text.parent.removeChild(text);
            }
         }
         if(this.attackText.parent != null)
         {
            this.attackText.parent.removeChild(this.attackText);
         }
         if(this.hurtText.parent != null)
         {
            this.hurtText.parent.removeChild(this.hurtText);
         }
         this.arr.length = 0;
      }
      
      public function textTimer() : *
      {
         this.barDamageTimer();
         var n:* = undefined;
         var text:RiseText = null;
         var arr2:Array = [];
         for(n in this.arr)
         {
            text = this.arr[n];
            if(text.life_t >= text.life)
            {
               text.parent.removeChild(text);
            }
            else
            {
               text.FTimer();
               arr2.push(text);
            }
         }
         this.arr = arr2;
         if(this.attackText.life_t >= this.attackText.life)
         {
            this.attackText.visible = false;
         }
         else
         {
            this.attackText.FTimer();
         }
         if(this.hurtText.life_t >= this.hurtText.life)
         {
            this.hurtText.visible = false;
         }
         else
         {
            this.hurtText.FTimer();
         }
      }
   }
}

