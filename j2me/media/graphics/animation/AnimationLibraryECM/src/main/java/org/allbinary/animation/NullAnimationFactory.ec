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
import "Animation"
import "Graphics"
import "ScaleProperties"

public class NullAnimationFactory : JObject
{
public:
   Animation NULL_ANIMATION;
   Animation * EMPTY_ARRAY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_NullAnimationFactory()
   {
    this.NULL_ANIMATION = null /* Java anonymous class of Animation: not converted */;
    this.EMPTY_ARRAY = ((Animation *) JR_newArray(sizeof(Animation), 0));
   }
   NullAnimationFactory jinit_NullAnimationFactory_0()
   {
      jinit_JObject_0();
      jfields_NullAnimationFactory();
      {
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return this.NULL_ANIMATION;
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return this.NULL_ANIMATION;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};

NullAnimationFactory NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORY;
NullAnimationFactory NullAnimationFactory_NULL_ANIMATION_FACTORY;

void NullAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORY = (NullAnimationFactory { }).jinit_NullAnimationFactory_0();
   
   NullAnimationFactory_NULL_ANIMATION_FACTORY = (NullAnimationFactory { }).jinit_NullAnimationFactory_0();
}

NullAnimationFactory NullAnimationFactory_getFactoryInstance()
{
        return (NullAnimationFactory_jclinit(), NullAnimationFactory_NULL_ANIMATION_FACTORY);
}


