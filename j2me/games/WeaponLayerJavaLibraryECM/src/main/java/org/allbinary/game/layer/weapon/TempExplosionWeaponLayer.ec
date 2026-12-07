// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SimpleWeaponLayer"
import "WeaponProperties"
import "TimeDelayHelper"
import "RemoteInfo"
import "Movement"
import "Animation"
import "Rectangle"
import "ViewPositionBase"
import "GameTickTimeDelayHelperFactory"
import "AllBinaryLayerManager"

public class TempExplosionWeaponLayer : SimpleWeaponLayer
{
public:
   WeaponProperties weaponProperties;
   TimeDelayHelper timeDelayHelper;

   void jfields_TempExplosionWeaponLayer()
   {
    this.weaponProperties = (WeaponProperties { }).jinit_WeaponProperties_5(-1LL, -1LL, 0, 1000, ((short) 0));
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
   }
   TempExplosionWeaponLayer jinit_TempExplosionWeaponLayer_6(JString name, Movement movement, Animation animationInterface, Rectangle rectangle, ViewPositionBase viewPosition, int timeDelay)
   {
      {
        jinit_SimpleWeaponLayer_8(name, (RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO), -1, movement, animationInterface, SimpleWeaponLayer_createDestroyed(), rectangle, viewPosition);
        jfields_TempExplosionWeaponLayer();
        this.timeDelayHelper.delay = timeDelay;
      }
      return this;
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
      GameTickTimeDelayHelper jtemp1;
      CollidableBaseBehavior jtemp2;
        jtemp1 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.timeDelayHelper.isTime(jtemp1.startTime)) {
            jtemp2 = this.getCollidableInferface();
            jtemp2.collide(this, this);
            this.totalDamage = this.getInitDamage() + 1;
        }
        SimpleWeaponLayer::processTick(allBinaryLayerManager);
   }
};


void TempExplosionWeaponLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


