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
import "AnimationBehavior"

public class IndexedAnimationBehavior : AnimationBehavior
{
public:
   int64 frameDelayTime;
   int loopTotal;
   int64 elapsedTime;
   int loopIndex;
   IndexedAnimationBehavior jinit_IndexedAnimationBehavior_2(int loopTotal, int64 frameDelayTime)
   {
      jinit_AnimationBehavior_0();
      {
        this.loopTotal = loopTotal;
        this.frameDelayTime = frameDelayTime;
      }
      return this;
   }
   virtual void reset()
   {
        this.loopIndex = 0;
   }
};


void IndexedAnimationBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


