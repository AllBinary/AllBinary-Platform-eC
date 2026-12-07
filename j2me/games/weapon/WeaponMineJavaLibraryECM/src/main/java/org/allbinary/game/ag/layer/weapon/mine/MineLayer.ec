/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.weapon.mine
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SimpleWeaponLayer"
import "RemoteInfo"
import "NoMovementFactory"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "MineWeaponResources"
import "Rectangle"
import "PointFactory"
import "ViewPositionBase"
import "ViewPositionEventHandler"
import "AllBinaryLayer"
import "SecondaryPlayerQueueFactory"
import "DropWeaponSound"

public class MineLayer : SimpleWeaponLayer
{
public:
   ViewPositionEventHandler viewPositionEventHandler;

   void jfields_MineLayer()
   {
    this.viewPositionEventHandler = ViewPositionEventHandler_getInstance();
   }
   MineLayer jinit_MineLayer_1(ViewPositionBase viewPosition)
   {
      NoMovementFactory jtemp1;
      JObject jtemp2;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp3;
      MineWeaponResources jtemp4;
      PointFactory jtemp5;
      {
        jtemp4 = MineWeaponResources_getInstance();
        jtemp5 = PointFactory_getInstance();
        jtemp3 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = NoMovementFactory_getInstance();
        jtemp2 = jtemp3.get_(jtemp4.RESOURCE);
        jinit_SimpleWeaponLayer_8((MineLayer_jclinit(), MineLayer_NAME), (RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO), -1, jtemp1.getMovmentInstance(), ((Animation)((void * (*)(void *, int))JR_method(jtemp2, "getInstance1"))(jtemp2, 0)), SimpleWeaponLayer_createDestroyed(), (Rectangle { }).jinit_Rectangle_3(jtemp5.ZERO_ZERO, 10, 10), viewPosition);
        jfields_MineLayer();
      }
      return this;
   }
   virtual void initXYZ(int x, int y, int z)
   {
      PlayerQueue jtemp6;
        this.setPosition(x + 5, y + 5, z);
        this.viewPositionEventHandler.addListener(((AllBinaryLayer)(this)));
        jtemp6 = SecondaryPlayerQueueFactory_getInstance();
        jtemp6.add(DropWeaponSound_getInstance());
   }
   virtual void damage(int damage, int damageType)
   {
        this.totalDamage = this.getInitDamage() + 1;
   }
   virtual int getDamage(int damageType)
   {
        SimpleWeaponLayer::getDamage(damageType);
        return this.getInitDamage();
   }
   virtual void setDestroyed(bool destroyed)
   {
        SimpleWeaponLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            this.viewPositionEventHandler.removeListener(this);
        }
   }
};

JString MineLayer_NAME;

void MineLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MineLayer_NAME = JR_lit("MineLayer");
}


