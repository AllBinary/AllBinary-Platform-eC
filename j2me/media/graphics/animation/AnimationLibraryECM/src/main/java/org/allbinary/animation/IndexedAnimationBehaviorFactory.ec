/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "AnimationBehaviorFactory"
import "IndexedAnimationBehavior"
import "AnimationBehavior"

public class IndexedAnimationBehaviorFactory : AnimationBehaviorFactory
{
public:
   int64 frameDelayTime;
   int loopTotal;
   IndexedAnimationBehaviorFactory jinit_IndexedAnimationBehaviorFactory_2(int loopTotal, int64 frameDelayTime)
   {
      jinit_AnimationBehaviorFactory_0();
      {
        this.loopTotal = loopTotal;
        this.frameDelayTime = frameDelayTime;
      }
      return this;
   }
   virtual AnimationBehavior getOrCreateInstance()
   {
        return (IndexedAnimationBehavior { }).jinit_IndexedAnimationBehavior_2(this.loopTotal, this.frameDelayTime);
   }
};


void IndexedAnimationBehaviorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


