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
import "CompoundIndexedAnimation"

public class CompoundIndexedAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
{
public:
   CompoundIndexedAnimationInterfaceFactory jinit_CompoundIndexedAnimationInterfaceFactory_2(JObject * basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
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
        return (CompoundIndexedAnimation { }).jinit_CompoundIndexedAnimation_2((void *)(animationArray), this.animationBehaviorFactory.getOrCreateInstance());
   }
};


void CompoundIndexedAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


