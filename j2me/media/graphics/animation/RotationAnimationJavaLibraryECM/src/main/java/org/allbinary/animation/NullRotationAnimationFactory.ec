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
import "RotationAnimation"
import "NullRotationAnimation2"
import "Animation"
import "ScaleProperties"

public class NullRotationAnimationFactory : JObject
{
public:
   RotationAnimation * NULL_ROTATION_ANIMATION_ARRAY;
   Animation NULL_ANIMATION;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_NullRotationAnimationFactory()
   {
    this.NULL_ROTATION_ANIMATION_ARRAY = ((RotationAnimation *) JR_newArray(sizeof(RotationAnimation), 0));
    this.NULL_ANIMATION = (NullRotationAnimation2 { }).jinit_NullRotationAnimation2_0();
   }
   NullRotationAnimationFactory jinit_NullRotationAnimationFactory_0()
   {
      jinit_JObject_0();
      jfields_NullRotationAnimationFactory();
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

NullRotationAnimationFactory NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORY;

void NullRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORY = (NullRotationAnimationFactory { }).jinit_NullRotationAnimationFactory_0();
}

NullRotationAnimationFactory NullRotationAnimationFactory_getFactoryInstance()
{
        return (NullRotationAnimationFactory_jclinit(), NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORY);
}


