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
import "Image"
import "AnimationBehaviorFactory"
import "LeftToRightImageAnimation"
import "AdjustedLeftToRightImageAnimation"
import "Animation"

public class LeftToRightImageAnimationFactory : BaseImageAnimationFactory
{
public:
   LeftToRightImageAnimationFactory jinit_LeftToRightImageAnimationFactory_5(Image image, int * sequenceArray, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(sequenceArray), image.getWidth_0(), image.getHeight_0(), dx, dy, animationBehaviorFactory);
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        Image scaledImage;
        scaledImage = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return (AdjustedLeftToRightImageAnimation { }).jinit_AdjustedLeftToRightImageAnimation_5(scaledImage, (void *)(this.getSequenceArray()), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return (LeftToRightImageAnimation { }).jinit_LeftToRightImageAnimation_3(scaledImage, (void *)(this.getSequenceArray()), this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
};


void LeftToRightImageAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


