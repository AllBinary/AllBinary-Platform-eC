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
import "AllBinaryFlickerAndroidImageRotationAnimation"
import "Image"
import "AngleInfo"
import "AnimationBehavior"
import "Graphics"

public class AllBinaryAdjustedAndroidImageRotationAnimation : AllBinaryFlickerAndroidImageRotationAnimation
{
public:
   int dx;
   int dy;
   AllBinaryAdjustedAndroidImageRotationAnimation jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(Image originalImage, Image image, AngleInfo angleInfo, short totalAngle, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior);
        this.init(dx, dy);
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.dx = dx;
        this.dy = dy;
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
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        AllBinaryFlickerAndroidImageRotationAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
};


void AllBinaryAdjustedAndroidImageRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


