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
import "RotationAnimation"
import "Image"
import "CircularIndexUtil"
import "AngleInfo"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Anchor"
import "Graphics"
import "DisposalUtil"

public class ImageBaseRotationAnimation : RotationAnimation
{
public:
   Image image;
   int anchor;

   void jfields_ImageBaseRotationAnimation()
   {
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   ImageBaseRotationAnimation jinit_ImageBaseRotationAnimation_4(Image image, AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
   {
      AngleIncrementInfo jtemp1;
      {
        jtemp1 = angleInfo.getAngleIncrementInfo();
        jinit_RotationAnimation_3(angleInfo, CircularIndexUtil_createInstance(totalAngle / jtemp1.getAngleIncrement()), animationBehavior);
        jfields_ImageBaseRotationAnimation();
        this.image = image;
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawImage_4_Imageintintint(this.image, x, y, this.anchor);
   }
   virtual Image getImage()
   {
        return this.image;
   }
   virtual int getWidth()
   {
        return this.image.getWidth_0();
   }
   virtual int getHeight()
   {
        return this.image.getHeight_0();
   }
   virtual void close()
   {
      DisposalUtil jtemp2;
        jtemp2 = DisposalUtil_getInstance();
        jtemp2.disposeImage(this.image);
   }
   virtual void finalize()
   {
      DisposalUtil jtemp3;
        jtemp3 = DisposalUtil_getInstance();
        jtemp3.disposeImage(this.image);
   }
};


void ImageBaseRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


