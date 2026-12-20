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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageArrayRotationAnimation"
import "ImageArrayRotationAnimationInfo"
import "AnimationBehavior"
import "Image"
import "AngleInfo"
import "Graphics"

//TWB - Adjustments should be done in the resource creation and not at the animation level
public class AdjustedImageArrayRotationAnimation : ImageArrayRotationAnimation
{
public:
   int dx;
   int dy;
   AdjustedImageArrayRotationAnimation jinit_AdjustedImageArrayRotationAnimation_6(Image * imageArray, AngleInfo angleInfo, int totalAngle, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_ImageArrayRotationAnimation_4((void *)(imageArray), angleInfo, totalAngle, animationBehavior);
        this.init(dx, dy);
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.setDx(dx);
        this.setDy(dy);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        ImageArrayRotationAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
   virtual void setDx(int dx)
   {
        this.dx = dx;
   }
   virtual int getDx()
   {
        return this.dx;
   }
   virtual void setDy(int dy)
   {
        this.dy = dy;
   }
   virtual int getDy()
   {
        return this.dy;
   }
};


void AdjustedImageArrayRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AdjustedImageArrayRotationAnimation AdjustedImageArrayRotationAnimation_createAdjustedImageArrayRotationAnimationInfo(JObject anyType, AnimationBehavior animationBehavior)
{
        ImageArrayRotationAnimationInfo imageRotationAnimationInfo;
        imageRotationAnimationInfo = ((ImageArrayRotationAnimationInfo)(anyType));
        return (AdjustedImageArrayRotationAnimation { }).jinit_AdjustedImageArrayRotationAnimation_6((void *)(imageRotationAnimationInfo.getImageArray()), imageRotationAnimationInfo.getAngleInfoP(), imageRotationAnimationInfo.getTotalAngle(), imageRotationAnimationInfo.getDx(), imageRotationAnimationInfo.getDy(), animationBehavior);
}

AdjustedImageArrayRotationAnimation AdjustedImageArrayRotationAnimation_createAnimation_4(Image * imageArray, AngleInfo angleInfo, int totalAngle, AnimationBehavior animationBehavior)
{
      Image jtemp1;
      Image jtemp2;
        jtemp1 = imageArray[JR_index((void *)(imageArray), 0)];
        jtemp2 = imageArray[JR_index((void *)(imageArray), 0)];
        return (AdjustedImageArrayRotationAnimation { }).jinit_AdjustedImageArrayRotationAnimation_6((void *)(imageArray), angleInfo, totalAngle, -(jtemp1.getWidth_0() >> 2), -(jtemp2.getHeight_0() >> 2), animationBehavior);
}


