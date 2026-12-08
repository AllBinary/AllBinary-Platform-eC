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
import "ImageArrayBaseRotationAnimation"
import "ImageArrayRotationAnimationInfo"
import "AnimationBehavior"
import "Image"
import "AngleInfo"

public class ImageArrayRotationAnimation : ImageArrayBaseRotationAnimation
{
public:
   int expectedTotalFrames;
   ImageArrayRotationAnimation jinit_ImageArrayRotationAnimation_4(Image * imageArray, AngleInfo angleInfo, int totalAngle, AnimationBehavior animationBehavior)
   {
      {
        jinit_ImageArrayBaseRotationAnimation_3((void *)(imageArray), angleInfo, animationBehavior);
        this.initImageArray((void *)(imageArray), angleInfo, totalAngle);
      }
      return this;
   }
   void initImageArray(Image * imageArray, AngleInfo angleInfo, int totalAngle)
   {
      AngleIncrementInfo jtemp1;
        jtemp1 = this.angleInfo.getAngleIncrementInfo();
        this.expectedTotalFrames = totalAngle / ((int) jtemp1.getAngleIncrement());
        this.angleInfo.adjustAngle(0);
        if (this.expectedTotalFrames != this.getSize()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Wrong Number of Frames")));
        }
   }
   virtual void setImageArray(Image * imageArray)
   {
        ImageArrayBaseRotationAnimation::setImageArray((void *)(imageArray));
        this.angleInfo.adjustAngle(0);
   }
};


void ImageArrayRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ImageArrayRotationAnimation ImageArrayRotationAnimation_createAnimation(JObject anyType, AnimationBehavior animationBehavior)
{
        ImageArrayRotationAnimationInfo imageRotationAnimationInfo;
        imageRotationAnimationInfo = ((ImageArrayRotationAnimationInfo)(anyType));
        return (ImageArrayRotationAnimation { }).jinit_ImageArrayRotationAnimation_4((void *)(imageRotationAnimationInfo.getImageArray()), imageRotationAnimationInfo.getAngleInfoP(), imageRotationAnimationInfo.getTotalAngle(), animationBehavior);
}


