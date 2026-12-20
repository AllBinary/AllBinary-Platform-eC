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
import "TopToBottomImageAnimation"
import "Animation"

public class TopToBottomImageAnimationFactory : BaseImageAnimationFactory
{
public:
   TopToBottomImageAnimationFactory jinit_TopToBottomImageAnimationFactory_3(Image image, int * sequenceArray, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(sequenceArray), image.getWidth_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        Image scaledImage;
        scaledImage = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        return (TopToBottomImageAnimation { }).jinit_TopToBottomImageAnimation_3(scaledImage, (void *)(this.getSequenceArray()), this.animationBehaviorFactory.getOrCreateInstance());
   }
};


void TopToBottomImageAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


