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
// package org.allbinary.game.layer.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WeaponLayer"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "ExplosionResources"
import "NullIndexedAnimationFactory"
import "Animation"
import "CollidableWeaponBehavior"
import "RemoteInfo"
import "Movement"
import "Rectangle"
import "ViewPositionBase"

public class SimpleWeaponLayer : WeaponLayer
{
public:
   SimpleWeaponLayer jinit_SimpleWeaponLayer_8(JString name, RemoteInfo remoteInfo, int multiPlayerType, Movement movement, Animation animationInterface, Animation destroyedAnimationInterface, Rectangle rectangle, ViewPositionBase viewPosition)
   {
      {
        jinit_WeaponLayer_8(name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition);
        this.setCollidableInferface((CollidableWeaponBehavior { }).jinit_CollidableWeaponBehavior_1(true));
      }
      return this;
   }
};


void SimpleWeaponLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Animation SimpleWeaponLayer_createDestroyed()
{
      JObject jtemp1;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp2;
      ExplosionResources jtemp3;
      NullIndexedAnimationFactory jtemp4;
        jtemp3 = ExplosionResources_getInstance();
        jtemp4 = NullIndexedAnimationFactory_getFactoryInstance();
        jtemp2 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = jtemp2.getProcedural(jtemp3.THIRD_EXPLOSION_RESOURCE);
        return ((Animation)((void * (*)(void *, void *))JR_method(jtemp1, "getInstanceAnimation"))(jtemp1, jtemp4.getInstance1(0)));
}


