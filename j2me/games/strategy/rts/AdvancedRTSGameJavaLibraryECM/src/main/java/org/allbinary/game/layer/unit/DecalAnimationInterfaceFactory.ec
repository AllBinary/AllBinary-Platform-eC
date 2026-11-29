/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.unit
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "BasicColorFactory"
import "NullRotationAnimationFactory"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "BasicGameResources"
import "BasicColor"

public class DecalAnimationInterfaceFactory : JObject
{
public:

   DecalAnimationInterfaceFactory jinit_DecalAnimationInterfaceFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getAnimationFactory(BasicGameResources basicGameResources, BasicColor basicColor)
   {
      BasicColorFactory jtemp1;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp2;
        JObject animationInterfaceFactoryInterface;
        animationInterfaceFactoryInterface = null;
        jtemp1 = BasicColorFactory_getInstance();
        if (basicColor == jtemp1.RED) {
            jtemp2 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
            animationInterfaceFactoryInterface = jtemp2.get_(basicGameResources.RESOURCE);
        } else {
            animationInterfaceFactoryInterface = NullRotationAnimationFactory_getFactoryInstance();
        }
        return animationInterfaceFactoryInterface;
   }
};

DecalAnimationInterfaceFactory DecalAnimationInterfaceFactory_instance;

void DecalAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DecalAnimationInterfaceFactory_instance = (DecalAnimationInterfaceFactory { }).jinit_DecalAnimationInterfaceFactory_0();
}

DecalAnimationInterfaceFactory DecalAnimationInterfaceFactory_getInstance()
{
        return (DecalAnimationInterfaceFactory_jclinit(), DecalAnimationInterfaceFactory_instance);
}


