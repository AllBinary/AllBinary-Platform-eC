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
import "Image"
import "AngleInfo"

public class ImageArrayRotationAnimationInfo : JObject
{
public:
   Image * imageArray;
   int angleIncrement;
   int totalAngle;
   int dx;
   int dy;
   ImageArrayRotationAnimationInfo jinit_ImageArrayRotationAnimationInfo_5(Image * imageArray, int angleIncrement, int totalAngle, int dx, int dy)
   {
      jinit_JObject_0();
      {
        this.imageArray = imageArray;
        this.angleIncrement = angleIncrement;
        this.totalAngle = totalAngle;
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual void setImageArray(Image * imageArray)
   {
        this.imageArray = imageArray;
   }
   virtual Image * getImageArray()
   {
        return this.imageArray;
   }
   virtual AngleInfo getAngleInfoP()
   {
        return AngleInfo_getInstance1(((short) this.angleIncrement));
   }
   virtual void setTotalAngle(int totalAngle)
   {
        this.totalAngle = totalAngle;
   }
   virtual int getTotalAngle()
   {
        return this.totalAngle;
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


void ImageArrayRotationAnimationInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


