package UI.gaming
{
   import body.skill.*;
   import flash.display.MovieClip;
   import flash.display.Loader;
   import flash.events.IOErrorEvent;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.geom.Rectangle;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class SkillIcon extends Sprite
   {
      
      private var thunderIcon:Loader;
      private var projectionIconIndex:int=-1;
      public var timeBar:*;
      
      public var sector:MovieClip;
      
      public var numTxt:TextField;
      
      public var icon:MovieClip;
      
      public var boader:MovieClip;
      
      public var keyTxt:TextField;
      
      public function SkillIcon()
      {
         super();
         this.icon.stop();
         this.boader.stop();
         this.sector.stop();
         this.sector.visible = false;
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function init(d0:SkillDefine) : *
      {
         this.icon.gotoAndStop(d0.name);
         this.keyTxt.text = d0.key;
         if(this.keyTxt.text == "SPACE")
         {
            this.keyTxt.text = "空格";
         }
         if(d0.key.length > 2)
         {
            this.boader.gotoAndStop(2);
         }
         else
         {
            this.boader.gotoAndStop(1);
         }
         this.numTxt.visible = false;
         this.timeBar.visible = false;
         if(d0.skillType == "number")
         {
            this.numTxt.visible = true;
         }
         else if(d0.skillType == "time")
         {
            this.timeBar.visible = true;
            this.showSector(0);
         }
      }
      
      public function showEmptyChipSlot() : void
      {
         if(this.thunderIcon != null) this.thunderIcon.visible=false;
         this.visible = true;
         this.boader.visible = true;
         this.icon.visible = false;
         this.keyTxt.visible = false;
         this.numTxt.visible = false;
         this.timeBar.visible = false;
         this.sector.visible = false;
      }

      public function inData(da0:OneSkill) : *
      {
         if(this.projectionIconIndex == -2)
         {
            this.thunderIcon.visible = false;
            this.icon.visible = true;
            this.keyTxt.visible = true;
         }
         this.numTxt.text = String(da0.nowNum);
         if(da0.define.skillType == "number")
         {
            if(da0.cool_t == -1)
            {
               this.sector.visible = false;
            }
            else
            {
               this.sector.visible = true;
               this.showSector(da0.getCoolPer());
            }
            if(da0.define.name == "change")
            {
               if(da0.time_t > 0)
               {
                  this.timeBar.visible = true;
                  this.setBar(1 - da0.getTimePer());
               }
               else
               {
                  this.timeBar.visible = false;
               }
            }
            if(da0.levelDefine.maxNum == 0)
            {
               this.sector.visible = true;
               this.showSector(0);
            }
         }
         else
         {
            this.setBar(da0.getTimePer());
            if(da0.time_t <= 0)
            {
               this.sector.visible = true;
               this.showSector(0);
            }
            else
            {
               this.sector.visible = da0.cool_t != -1;
               this.showSector(da0.getCoolPer());
            }
         }
      }

      public function inAirGravityData(charges:int, maxCharges:int, recoveryPer:Number) : *
      {
         this.numTxt.text = String(charges);
         this.numTxt.visible = true;
         this.timeBar.visible = false;
         if(charges < maxCharges)
         {
            this.sector.visible = true;
            this.showSector(recoveryPer);
         }
         else
         {
            this.sector.visible = false;
         }
      }

      private function showSector(baifen:Number) : *
      {
         var frame0:int = int(baifen * 360) + 1;
         this.sector.gotoAndStop(frame0);
      }
      
      private function setBar(baifen:Number) : *
      {
         this.timeBar.mc.scaleX = baifen;
      }

      public function inThunderData(cooldown0:int, key0:String, skill0:int = 0) : void
      {
         this.showEmptyChipSlot();
         if(this.thunderIcon != null && this.projectionIconIndex != skill0) { if(this.thunderIcon.parent != null) removeChild(this.thunderIcon); this.thunderIcon=null; }
         if(this.thunderIcon == null)
         {
            this.projectionIconIndex=skill0;
            this.thunderIcon=new Loader();
            this.thunderIcon.mouseEnabled=false; this.thunderIcon.mouseChildren=false;
            this.thunderIcon.contentLoaderInfo.addEventListener(Event.COMPLETE,this.thunderImageLoaded);
            this.thunderIcon.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(e:IOErrorEvent):void { trace("thunder-skill-icon: "+e.text); });
            addChildAt(this.thunderIcon,getChildIndex(this.sector));
            var path:String = skill0 == -2 ? "ui/vehicle-workshop/tactical-deployment.png" : "ui/vehicle-workshop/projection-battle-" + skill0 + ".png";
            this.thunderIcon.load(new URLRequest(path));
         }
         this.thunderIcon.visible=true;
         this.keyTxt.text=key0; this.keyTxt.visible=true;
         this.numTxt.text=cooldown0 > 0 ? String(Math.ceil(cooldown0/30)) : "";
         this.numTxt.visible=cooldown0 > 0;
         this.sector.visible=cooldown0 > 0;
         if(cooldown0 > 0) this.showSector(1-cooldown0/900);
      }
      public function inDeploymentData(hero:body.hero.HeroCarBody, key:String) : void
      {
         this.inThunderData(0,key,-2);
         var frames:int = hero.deploymentSetup > 0 ? hero.deploymentSetup : (hero.deploymentTime > 0 ? hero.deploymentTime : hero.deploymentCooldown);
         var total:int = hero.deploymentSetup > 0 ? body.hero.HeroCarBody.DEPLOY_SETUP_FRAMES : (hero.deploymentTime > 0 ? body.hero.HeroCarBody.DEPLOY_ACTIVE_FRAMES : body.hero.HeroCarBody.DEPLOY_COOLDOWN_FRAMES);
         this.numTxt.text = frames > 0 ? String(Math.ceil(frames/30)) : "";
         this.numTxt.visible = frames > 0;
         this.sector.visible = frames > 0;
         if(frames > 0) this.showSector(1 - frames/total);
      }

      private function thunderImageLoaded(e:Event) : void
      {
         var rect0:Rectangle=this.icon.getBounds(this);
         var scale0:Number=Math.min(rect0.width/this.thunderIcon.content.width,rect0.height/this.thunderIcon.content.height);
         this.thunderIcon.scaleX=scale0; this.thunderIcon.scaleY=scale0;
         this.thunderIcon.x=rect0.x+(rect0.width-this.thunderIcon.width)/2;
         this.thunderIcon.y=rect0.y+(rect0.height-this.thunderIcon.height)/2;
      }
   }
}
