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
import "Animation"
import "SimultaneousCompoundIndexedAnimation"

public class SimultaneousCompoundIndexedAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
{
public:
   SimultaneousCompoundIndexedAnimationInterfaceFactory jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory_2(JObject * basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_CompoundAnimationInterfaceFactory_2((void *)(basicAnimationInterfaceFactoryInterfaceArray), animationBehaviorFactory);
      }
      return this;
   }
   virtual Animation * createArray(int size)
   {
        return ((Animation *) JR_newArray(sizeof(Animation), size));
   }
   virtual Animation createAnimation(Animation * animationArray)
   {
        return (SimultaneousCompoundIndexedAnimation { }).jinit_SimultaneousCompoundIndexedAnimation_2((void *)(animationArray), this.animationBehaviorFactory.getOrCreateInstance());
   }
};


void SimultaneousCompoundIndexedAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


