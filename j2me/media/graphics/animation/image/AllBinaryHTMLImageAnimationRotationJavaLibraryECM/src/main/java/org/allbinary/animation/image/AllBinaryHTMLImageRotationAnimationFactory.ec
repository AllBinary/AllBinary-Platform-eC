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
import "PrimitiveIntUtil"
import "ImageCopyUtil"
import "AllBinaryHTMLImageRotationAnimation"
import "AngleInfo"
import "AngleFactory"
import "AllBinaryAdjustedHTMLImageRotationAnimation"
import "Animation"

public class AllBinaryHTMLImageRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   short angleIncrement;
   AllBinaryHTMLImageRotationAnimationFactory jinit_AllBinaryHTMLImageRotationAnimationFactory_5(Image image, int width, int height, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        this.angleIncrement = angleIncrement;
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
   }
   virtual Animation getInstance1(int instanceId)
   {
      ImageCopyUtil jtemp1;
      AngleFactory jtemp2;
      AngleFactory jtemp3;
        Image scaledImage;
        Image copyOfScaledImage;
        scaledImage = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        jtemp1 = ImageCopyUtil_getInstance();
        copyOfScaledImage = jtemp1.createImage(scaledImage);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            jtemp3 = AngleFactory_getInstance();
            return (AllBinaryAdjustedHTMLImageRotationAnimation { }).jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7(scaledImage, copyOfScaledImage, AngleInfo_getInstance1(this.getAngleIncrement()), jtemp3.TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp2 = AngleFactory_getInstance();
            return (AllBinaryHTMLImageRotationAnimation { }).jinit_AllBinaryHTMLImageRotationAnimation_5(scaledImage, copyOfScaledImage, AngleInfo_getInstance1(this.angleIncrement), jtemp2.TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual short getAngleIncrement()
   {
        return this.angleIncrement;
   }
};


void AllBinaryHTMLImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AllBinaryHTMLImageRotationAnimationFactory AllBinaryHTMLImageRotationAnimationFactory_createFactoryADXY(Image image, int width, int height, int dx, int dy, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
{
        AllBinaryHTMLImageRotationAnimationFactory htmlImageRotationAnimationFactory;
        htmlImageRotationAnimationFactory = (AllBinaryHTMLImageRotationAnimationFactory { }).jinit_AllBinaryHTMLImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory);
        htmlImageRotationAnimationFactory.init(dx, dy);
        return htmlImageRotationAnimationFactory;
}


