package UI.gaming
{
   import body.skill.*;
   import flash.display.Sprite;
   import body.hero.HeroCarBody;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   
   public class SkillIconBox extends Sprite
   {
      
      public var arr:Array = [];
      
      public function SkillIconBox()
      {
         super();
         this.initIcon();
      }
      
      public function initIcon() : *
      {
         var n:* = undefined;
         var d0:SkillDefine = null;
         var i0:SkillIcon = null;
         var skillG:SkillDefineGroup = Game.defineGroup.skill;
         var arr0:Array = skillG.arr;
         for(n in arr0)
         {
            d0 = arr0[n];
            i0 = new SkillIcon();
            i0.init(d0);
            if(d0.name != "rocket") i0.showEmptyChipSlot();
            else
            {
               i0.addEventListener(MouseEvent.MOUSE_DOWN,this.deploymentMouseDown);
               i0.addEventListener(MouseEvent.CLICK,this.deploymentClick);
            }
            i0.x = n * 67;
            i0.y = 0;
            addChild(i0);
            this.arr.push(i0);
         }
      }
      
      private function deploymentMouseDown(event:MouseEvent) : void
      {
         event.stopPropagation();
      }

      private function deploymentClick(event:MouseEvent) : void
      {
         event.stopPropagation();
         if(Game.gameState == "gaming" && Game.BG != null && Game.BG.hero != null) Game.BG.hero.toggleDeployment();
      }

      public function fleshData() : *
      {
         var n:* = undefined;
         var i0:SkillIcon = null;
         var s0:OneSkill = null;
         var arr1:Array = Game.BG.hero.skill.dataArr;
         for(n in this.arr)
         {
            i0 = this.arr[n];
            s0 = arr1[n];
            if(s0 == null || s0.define == null || s0.define.name != "rocket")
            {
               var slot0:int=s0 == null || s0.define == null ? -1 : ["jump","plasma","change","lighting"].indexOf(s0.define.name);
               var projection0:int=Game.gameData.projectionAtSlot(slot0);
               if(projection0>=0)
               {
                  var code0:int=slot0==0 ? 82 : int(Game.keysGroup.skillKeys[s0.define.name]);
                  i0.inThunderData(Game.BG.hero.projectionCooldowns[slot0],code0==32 ? "空格" : String.fromCharCode(code0),projection0);
               }
               else i0.showEmptyChipSlot();
               continue;
            }
            var hero:HeroCarBody = Game.BG.hero;
            var heavy:Boolean = hero.carDefine.vehicleType == "heavy";
            i0.mouseEnabled = heavy;
            i0.buttonMode = heavy;
            if(heavy)
            {
               var keyCode:int = int(Game.keysGroup.skillKeys["rocket"]);
               if(keyCode <= 0) keyCode = int(Keyboard[s0.define.key]);
               i0.inDeploymentData(hero,keyCode == 32 ? "空格" : String.fromCharCode(keyCode));
            }
            else
            {
               i0.inData(s0);
            }
         }
      }
   }
}

