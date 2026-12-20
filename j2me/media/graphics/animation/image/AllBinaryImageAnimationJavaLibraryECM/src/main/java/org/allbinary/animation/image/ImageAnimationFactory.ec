/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "AnimationBehaviorFactory"
import "Image"
import "PrimitiveIntUtil"
import "OpenGLUtil"
import "ImageAnimation"
import "AdjustedImageAnimation"
import "Animation"

public class ImageAnimationFactory : BaseImageAnimationFactory
{
public:
   ImageAnimationFactory jinit_ImageAnimationFactory_6(Image image, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, dx, dy, animationBehaviorFactory);
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        Image scaledImage;
        OpenGLUtil openGLUtil;
        scaledImage = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        openGLUtil = OpenGLUtil_getInstance();
        scaledImage = openGLUtil.addImage(scaledImage);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return (AdjustedImageAnimation { }).jinit_AdjustedImageAnimation_4(scaledImage, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return (ImageAnimation { }).jinit_ImageAnimation_2(scaledImage, this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
};


void ImageAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ImageAnimationFactory ImageAnimationFactory_createFactory(Image image)
{
        return (ImageAnimationFactory { }).jinit_ImageAnimationFactory_6(image, image.getWidth_0(), image.getHeight_0(), 0, 0, AnimationBehaviorFactory_getInstance());
}


