// Generated Code Do Not Modify
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RotationAnimation"
import "CircularIndexUtil"
import "AngleInfo"
import "AnimationBehavior"
import "AngleFactory"

public class NullRotationAnimation : RotationAnimation
{
public:
   NullRotationAnimation jinit_NullRotationAnimation_3(AngleInfo angleInfo, CircularIndexUtil circularIndexUtil, AnimationBehavior animationBehavior)
   {
      {
        jinit_RotationAnimation_3(angleInfo, circularIndexUtil, animationBehavior);
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return 0;
   }
};


void NullRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

NullRotationAnimation NullRotationAnimation_createTotalAngle(AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
{
      AngleIncrementInfo jtemp1;
        jtemp1 = angleInfo.getAngleIncrementInfo();
        return (NullRotationAnimation { }).jinit_NullRotationAnimation_3(angleInfo, CircularIndexUtil_createInstance(totalAngle / jtemp1.getAngleIncrement()), animationBehavior);
}

NullRotationAnimation NullRotationAnimation_createQuarter(AnimationBehavior animationBehavior)
{
      AngleFactory jtemp2;
        jtemp2 = AngleFactory_getInstance();
        return (NullRotationAnimation { }).jinit_NullRotationAnimation_3(AngleInfo_getInstance1(jtemp2.QUARTER_TOTAL_ANGLE), CircularIndexUtil_createInstance(4), animationBehavior);
}


