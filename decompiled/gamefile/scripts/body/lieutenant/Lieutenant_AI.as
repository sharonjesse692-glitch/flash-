package body.lieutenant
{
   import body.skill.OneSkill;
   
   public class Lieutenant_AI
   {
      
      internal var BB:LieutenantBody;
      
      public var followBody:*;
      
      public var attackBody:*;
      
      public var state:String = "noing";
      
      public var nextTime:Number = 0;
      
      public var next_t:Number = 0;
      
      public var followTime:Number = 0;
      
      public var follow_t:Number = 0;
      
      public var choose_t:int = 0;
      
      public var skill_t:int = 0;
      
      public var change_t:int = 0;
      
      public var jumpNum:int = 2;
      
      public var plasmaNum:int = 2;
      
      public var speedUpNum:int = 2;
      
      public var followB:Boolean = true;
      
      public var shootB:Boolean = true;
      
      public var enabled:Boolean = true;
      
      public function Lieutenant_AI(_BB:*)
      {
         super();
         this.BB = _BB;
      }
      
      public function aiPan() : *
      {
         if(this.state != "noing")
         {
            if(this.state != "order")
            {
               if(this.state != "nextDelaying")
               {
                  if(this.state == "no")
                  {
                  }
               }
            }
         }
      }
      
      private function followTarget() : *
      {
         var max2:Number = NaN;
         var max0:Number = NaN;
         var min0:Number = NaN;
         var x0:Number = NaN;
         var x1:Number = NaN;
         var cx:Number = NaN;
         var ran0:Number = NaN;
         var ran1:Number = NaN;
         this.BB.mot.F_F = 0.2 + 0.2 * Math.random();
         if(this.follow_t >= this.followTime)
         {
            max2 = 400;
            max0 = 250;
            min0 = 100;
            x0 = this.BB.mot.x0;
            x1 = Number(this.followBody.mot.x0);
            cx = x1 - x0;
            if(cx > max2)
            {
               this.BB.moveToRight();
               this.speedUp();
            }
            else if(cx <= max2 && cx > max0)
            {
               this.BB.moveToRight();
            }
            else if(cx <= max0 && cx > min0)
            {
               ran0 = Math.random();
               if(ran0 > 0.6)
               {
                  this.BB.toStop();
               }
               else if(ran0 <= 0.6 && ran0 > 0.15)
               {
                  this.viewPan();
               }
               else
               {
                  this.speedUp();
               }
            }
            else if(cx <= min0 && cx > 0)
            {
               this.BB.moveToLeft();
            }
            else if(cx <= 0 && cx > -min0)
            {
               this.BB.moveToRight();
            }
            else if(cx <= -min0 && cx > -max0)
            {
               ran1 = Math.random();
               if(ran0 > 0.6)
               {
                  this.BB.toStop();
               }
               else if(ran0 <= 0.6 && ran0 > 0.15)
               {
                  this.viewPan();
               }
               else
               {
                  this.speedUp();
               }
            }
            else if(cx <= -max0 && cx > -max2)
            {
               this.BB.moveToLeft();
            }
            else if(cx <= -max2)
            {
               this.BB.moveToLeft();
               this.speedUp();
            }
            this.follow_t = 0;
            this.followTime = 10 + 20 * Math.random();
         }
         else
         {
            ++this.follow_t;
         }
      }
      
      private function viewPan() : *
      {
         var cx:Number = this.BB.img.x - Game.oneScene.getPositionMiddle().x;
         if(cx > 0)
         {
            this.BB.moveToLeft();
         }
         else
         {
            this.BB.moveToRight();
         }
      }
      
      private function swingShoot() : *
      {
         var ran1:Number = NaN;
         var ran0:Number = NaN;
         var earr:Array = null;
         var num0:int = 0;
         if(this.choose_t > 3)
         {
            this.choose_t = 0;
         }
         else
         {
            ++this.choose_t;
         }
         if(this.skill_t > 7)
         {
            this.skill_t = 0;
         }
         else
         {
            ++this.skill_t;
         }
         if(this.change_t > 100)
         {
            this.change_t = 0;
         }
         else
         {
            ++this.change_t;
         }
         var chooseB:Boolean = false;
         if(this.choose_t == 0)
         {
            if(this.attackBody == null)
            {
               chooseB = true;
            }
            else
            {
               this.BB.img.inMouseXY(this.attackBody.MX,this.attackBody.MY);
               this.BB.attack.startAttack();
               this.BB.SG.attackAll();
               if(this.attackBody.die > 0)
               {
                  this.attackBody = null;
                  this.BB.attack.stopLoop();
                  this.BB.SG.stopAll();
                  chooseB = true;
               }
               else
               {
                  ran0 = Math.random();
                  if(ran0 > 0.8)
                  {
                     chooseB = true;
                  }
               }
               ran1 = Math.random();
               if(ran0 > 0.8)
               {
                  this.openPlasma();
               }
               else if(ran0 < 0.2)
               {
                  if(this.followB)
                  {
                     this.toJump();
                  }
               }
            }
         }
         if(this.attackBody != null)
         {
            if(this.change_t == 0)
            {
               this.changeArms();
            }
         }
         else if(this.change_t == 0)
         {
            this.BB.inMouseXY(this.BB.mot.x0 + Math.random() * 1000 - 500,this.BB.mot.y0 + Math.random() * 1000 - 500);
         }
         if(chooseB)
         {
            earr = Game.BG.getLiveEnemy();
            if(earr.length > 0)
            {
               num0 = earr.length * Math.random();
               this.attackBody = earr[num0];
            }
            else
            {
               this.attackBody = null;
               this.BB.attack.stopLoop();
               this.BB.SG.stopAll();
            }
         }
      }
      
      private function changeArms() : *
      {
         if(this.BB.companionB) { this.BB.selectCompanionWeapon(int(Math.random()*2)); return; }
         var armsSite:Array = null;
         var index0:int = 0;
         var ran0:Number = Math.random();
         if(ran0 > 0.5)
         {
            armsSite = LieutenantBody.SWITCH_MAIN_WEAPONS;
            index0 = Math.random() * armsSite.length;
            this.BB.changeArms(armsSite[index0]);
         }
      }
      
      private function toJump() : *
      {
         this.BB.key.toJump();
      }
      
      private function openPlasma() : *
      {
         if(this.BB.companionB) return;
         var s0:OneSkill = this.BB.skill.getSkill("plasma");
         var nowNum:int = s0.nowNum;
         if(nowNum >= this.plasmaNum)
         {
            this.BB.key.openPlasma();
            s0.useSkill();
            this.plasmaNum = 1 + 4 * Math.random();
         }
      }
      
      private function speedUp() : *
      {
         if(this.BB.companionB) return;
         var s0:OneSkill = this.BB.skill.getSkill("rocket");
         var nowNum:int = s0.nowNum;
         if(nowNum >= this.speedUpNum)
         {
            this.BB.key.speedUp();
            s0.useSkill();
            this.speedUpNum = 1 + 4 * Math.random();
         }
      }
      
      
      private var companionJumpCooldown:int=0;
      private var companionStuckFrames:int=0;
      private var companionLastX:Number=NaN;
      private var companionMainIndex:int=-1;
      private var companionWeaponTicks:int=0;
      private var companionTargetTicks:int=0;

      public static function inspectCompanionTerrain(body0:flash.geom.Rectangle,rects0:Array,direction0:int,look0:Number) : Object
      {
         var result0:Object={step:0,blocked:false,gap:true,headRoom:true};
         if(direction0==0) { result0.gap=false; return result0; }
         var front0:Number=direction0>0 ? body0.right+look0 : body0.left-look0;
         var highWall0:Boolean=false;
         for each(var ground0:flash.geom.Rectangle in rects0)
         {
            if(front0<ground0.left || front0>ground0.right) continue;
            if(ground0.top>=body0.bottom-24 && ground0.top<=body0.bottom+120) result0.gap=false;
            if(ground0.top<body0.bottom-3 && ground0.bottom>body0.top+4)
            {
               result0.blocked=true;
               var rise0:Number=body0.bottom-ground0.top+2;
               if(rise0<=24) result0.step=Math.max(result0.step,rise0); else highWall0=true;
            }
            if(ground0.bottom<=body0.top+12 && ground0.bottom>body0.top-80) result0.headRoom=false;
         }
         if(highWall0) result0.step=0;
         if(result0.step>0)
         {
            var left0:Number=body0.left+direction0*look0;
            var right0:Number=body0.right+direction0*look0;
            var top0:Number=body0.top-result0.step;
            var bottom0:Number=body0.bottom-result0.step;
            for each(var ceiling0:flash.geom.Rectangle in rects0)
            {
               if(left0<ceiling0.right && right0>ceiling0.left && top0<ceiling0.bottom && bottom0>ceiling0.top) { result0.step=0; break; }
            }
         }
         return result0;
      }
      private function companionNavigate() : void
      {
         if(this.followBody==null) this.followBody=Game.BG.hero;
         if(this.followBody==null || this.followBody.die!=0) { this.BB.toStop(); return; }
         var moving0:Number=Number(this.followBody.mot.vx);
         var targetX0:Number=this.followBody.mot.x0-(moving0>0.5 ? 110 : (moving0< -0.5 ? -110 : 0));
         var dx0:Number=targetX0-this.BB.mot.x0;
         var direction0:int=dx0>90 ? 1 : (dx0< -90 ? -1 : 0);
         if(direction0>0) this.BB.moveToRight(); else if(direction0<0) this.BB.moveToLeft(); else this.BB.toStop();
         if(this.companionJumpCooldown>0) this.companionJumpCooldown--;
         if(direction0==0) { this.companionStuckFrames=0; this.companionLastX=this.BB.mot.x0; return; }
         if(isFinite(this.companionLastX) && Math.abs(this.BB.mot.x0-this.companionLastX)<0.5) this.companionStuckFrames++; else this.companionStuckFrames=0;
         this.companionLastX=this.BB.mot.x0;
         var terrain0:Object=inspectCompanionTerrain(this.BB.hitRect,Game.oneScene.hitRectArr,direction0,Math.max(16,Math.min(45,Math.abs(this.BB.mot.vx)*3+12)));
         var onFloor0:Boolean=this.BB.mot.getFloorB() && this.BB.mot.vy0>=0;
         // AI仅决定移动和跳跃，位置与接地修正交给原版BodyMotion，保留本帧碰撞结果。
         var side0:Boolean=this.BB.mot.BDG.dof[direction0>0 ? 3 : 2].type>0;
         var above0:Boolean=this.followBody.mot.y0<this.BB.mot.y0-60;
         var needsJump0:Boolean=terrain0.blocked || side0 || this.companionStuckFrames>16 || above0 || (terrain0.gap && Math.abs(dx0)>170);
         if(this.companionJumpCooldown==0 && needsJump0 && terrain0.headRoom && (onFloor0 || (this.BB.mot.airJumpNow<1 && this.BB.mot.vy0>=0)))
         {
            this.BB.key.toJump(); this.companionJumpCooldown=12; this.companionStuckFrames=0;
         }
      }
      private function companionShoot() : void
      {
         if(this.companionTargetTicks>0) this.companionTargetTicks--;
         if(this.attackBody==null || this.attackBody.die!=0 || this.companionTargetTicks==0)
         {
            var enemies0:Array=Game.BG.getLiveEnemy(); var nearest0:Number=1200*1200; this.attackBody=null;
            for each(var enemy0:* in enemies0)
            {
               if(enemy0==null || enemy0.die!=0 || enemy0.camp=="we") continue;
               var x0:Number=enemy0.MX-this.BB.MX; var y0:Number=enemy0.MY-this.BB.MY; var distance0:Number=x0*x0+y0*y0;
               if(distance0<nearest0) { nearest0=distance0; this.attackBody=enemy0; }
            }
            this.companionTargetTicks=6;
         }
         if(this.attackBody==null) { this.BB.attack.stopLoop(); this.BB.SG.stopAll(); return; }
         this.BB.inMouseXY(this.attackBody.MX,this.attackBody.MY);
         if(this.BB.companionMain.length>0)
         {
            if(this.companionWeaponTicks>0) this.companionWeaponTicks--;
            if(this.companionMainIndex<0 || this.companionWeaponTicks==0)
            {
               var next0:int=(this.companionMainIndex+1)%this.BB.companionMain.length;
               if(next0!=this.companionMainIndex) { this.BB.selectCompanionWeapon(next0); this.companionMainIndex=next0; }
               var weapon0:* = this.BB.armsDefine;
               this.companionWeaponTicks=Math.ceil(Math.max(3,weapon0.attackDelay+weapon0.attackGap+weapon0.shootNum*weapon0.shootGap+0.5)*data.INIT.FPS);
            }
            this.BB.attack.enabled=true; this.BB.attack.startAttack();
         }
         this.BB.SG.attackAll();
      }

      public function aiTimer() : *
      {
         if(this.BB.companionB)
         {
            if(this.enabled && this.BB.die==0) { if(this.followB) this.companionNavigate(); if(this.shootB) this.companionShoot(); }
            return;
         }
         if(this.enabled)
         {
            if(this.followB)
            {
               this.followTarget();
            }
            if(this.shootB)
            {
               this.swingShoot();
            }
         }
      }
   }
}

