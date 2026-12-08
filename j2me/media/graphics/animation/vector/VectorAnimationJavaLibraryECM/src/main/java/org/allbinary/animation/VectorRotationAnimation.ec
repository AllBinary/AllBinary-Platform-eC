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
import "VectorBaseRotationAnimation"
import "AngleInfo"
import "AngleFactory"
import "BasicColor"
import "AnimationBehavior"
import "MathAngle"
import "Direction"

public class VectorRotationAnimation : VectorBaseRotationAnimation
{
public:
   VectorRotationAnimation jinit_VectorRotationAnimation_3(int * * * currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
   {
      AngleFactory jtemp1;
      {
        jtemp1 = AngleFactory_getInstance();
        jinit_VectorBaseRotationAnimation_4(AngleInfo_getInstance1(((short) (((int) jtemp1.TOTAL_ANGLE) / JR_len(currentPoints)))), (void *)(currentPoints), basicColor, animationBehavior);
        this.angleInfo.adjustAngle(this.getFrame());
      }
      return this;
   }
   virtual void setFrameByDirection(Direction direction)
   {
        MathAngle angle;
        angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
        this.adjustFrameToAngle(angle);
   }
   virtual void setFrame(int index)
   {
        VectorBaseRotationAnimation::setFrame(index);
        this.angleInfo.adjustAngle(this.getFrame());
   }
   virtual void adjustFrame(short newAngle)
   {
      AngleIncrementInfo jtemp2;
        jtemp2 = this.angleInfo.getAngleIncrementInfo();
        this.setFrame(this.frameUtil.getFrameForAngle(newAngle, ((int) jtemp2.getAngleIncrement())));
   }
   virtual void adjustFrameToAngle(MathAngle newAngle)
   {
        this.adjustFrame(newAngle.getValue());
   }
};


void VectorRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


