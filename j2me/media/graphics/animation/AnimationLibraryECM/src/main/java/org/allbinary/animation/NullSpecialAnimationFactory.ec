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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "ProceduralAnimationInterfaceFactoryInterface"
import "SpecialAnimation"
import "Animation"
import "ScaleProperties"

public class NullSpecialAnimationFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   NullSpecialAnimationFactory jinit_NullSpecialAnimationFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return SpecialAnimation_getInstance();
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return SpecialAnimation_getInstance();
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};

NullSpecialAnimationFactory NullSpecialAnimationFactory_NULL_SPECIAL_ANIMATION_FACTORY;

void NullSpecialAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullSpecialAnimationFactory_NULL_SPECIAL_ANIMATION_FACTORY = (NullSpecialAnimationFactory { }).jinit_NullSpecialAnimationFactory_0();
}

NullSpecialAnimationFactory NullSpecialAnimationFactory_getFactoryInstance()
{
        return (NullSpecialAnimationFactory_jclinit(), NullSpecialAnimationFactory_NULL_SPECIAL_ANIMATION_FACTORY);
}


