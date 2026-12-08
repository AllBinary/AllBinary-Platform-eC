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
import "BaseImageAnimationFactory"
import "PrimitiveIntUtil"
import "Image"
import "AnimationBehaviorFactory"
import "ImageBaseRotationAnimation"
import "AngleInfo"
import "AngleFactory"
import "AdjustedImageBaseRotationAnimation"
import "Animation"

public class ImageRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   short angleIncrement;
   ImageRotationAnimationFactory jinit_ImageRotationAnimationFactory_7(Image image, int width, int height, int dx, int dy, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        this.angleIncrement = angleIncrement;
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      AngleFactory jtemp1;
      AngleFactory jtemp2;
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            jtemp2 = AngleFactory_getInstance();
            return (AdjustedImageBaseRotationAnimation { }).jinit_AdjustedImageBaseRotationAnimation_6(this.getImage(), AngleInfo_getInstance1(this.angleIncrement), jtemp2.TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp1 = AngleFactory_getInstance();
            return (ImageBaseRotationAnimation { }).jinit_ImageBaseRotationAnimation_4(this.getImage(), AngleInfo_getInstance1(this.angleIncrement), jtemp1.TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual short getAngleIncrementP()
   {
        return this.angleIncrement;
   }
};


void ImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


