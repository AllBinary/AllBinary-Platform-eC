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
// package org.allbinary.animation.compound
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CompoundAnimationInterfaceFactory"
import "AnimationInterfaceFactoryInterface"
import "AnimationBehaviorFactory"
import "RotationAnimation"
import "Animation"
import "AutoCompoundRotationAnimation"

public class AutoCompoundRotationAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
{
public:
   AutoCompoundRotationAnimationInterfaceFactory jinit_AutoCompoundRotationAnimationInterfaceFactory_2(JObject * basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_CompoundAnimationInterfaceFactory_2((void *)(basicAnimationInterfaceFactoryInterfaceArray), animationBehaviorFactory);
      }
      return this;
   }
   virtual Animation * createArray(int size)
   {
        return ((RotationAnimation *) JR_newArray(sizeof(RotationAnimation), size));
   }
   virtual Animation createAnimation(Animation * animationInterfaceArray)
   {
        return (AutoCompoundRotationAnimation { }).jinit_AutoCompoundRotationAnimation_2((void *)(((RotationAnimation *)(animationInterfaceArray))), this.animationBehaviorFactory.getOrCreateInstance());
   }
};


void AutoCompoundRotationAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


