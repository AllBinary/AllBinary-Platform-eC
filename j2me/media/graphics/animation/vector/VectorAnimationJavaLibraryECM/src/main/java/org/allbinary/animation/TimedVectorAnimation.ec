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
import "VectorAnimation"
import "TimeDelayHelper"
import "BasicColor"
import "AnimationBehavior"
import "GameTickTimeDelayHelperFactory"

public class TimedVectorAnimation : VectorAnimation
{
public:
   TimeDelayHelper timeElapsedHelper;

   void jfields_TimedVectorAnimation()
   {
    this.timeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(200);
   }
   TimedVectorAnimation jinit_TimedVectorAnimation_3(int * * * currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
   {
      {
        jinit_VectorAnimation_3((void *)(currentPoints), basicColor, animationBehavior);
        jfields_TimedVectorAnimation();
      }
      return this;
   }
   virtual void nextFrame()
   {
      GameTickTimeDelayHelper jtemp1;
        jtemp1 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.timeElapsedHelper.isTime(jtemp1.startTime)) {
            VectorAnimation::nextFrame();
        }
   }
};


void TimedVectorAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


