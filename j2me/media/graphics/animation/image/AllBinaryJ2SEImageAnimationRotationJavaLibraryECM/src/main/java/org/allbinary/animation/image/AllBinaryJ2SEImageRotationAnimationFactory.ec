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
import "Features"
import "OpenGLFeatureFactory"
import "ImageCopyUtil"
import "OpenGLUtil"
import "AllBinaryJ2SEImageRotationAnimation"
import "AngleInfo"
import "AngleFactory"
import "AllBinaryAdjustedJ2SEImageRotationAnimation"
import "Animation"

public class AllBinaryJ2SEImageRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   short angleIncrementP;
   bool resizeCanvasForRotation;
   AllBinaryJ2SEImageRotationAnimationFactory jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(Image image, int width, int height, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        this.angleIncrementP = angleIncrement;
        this.resizeCanvasForRotation = resizeCanvasForRotation;
      }
      return this;
   }
   Image getCanvasImage()
   {
      OpenGLFeatureFactory jtemp1;
      ImageCopyUtil jtemp2;
        Features features;
        features = Features_getInstance();
        jtemp1 = OpenGLFeatureFactory_getInstance();
        if (this.resizeCanvasForRotation && !features.isDefault(jtemp1.OPENGL)) {
            jtemp2 = ImageCopyUtil_getInstance();
            return jtemp2.createImageScale(this.getImage(), 1.44f, false);
        } else {
            return this.getImage();
        }
   }
   virtual Animation getInstance1(int instanceId)
   {
      AngleFactory jtemp3;
      AngleFactory jtemp4;
        ImageCopyUtil imageCopyUtil;
        Image canvasImage;
        Image scaledImage;
        OpenGLUtil openGLUtil;
        Image copyOfScaledImage;
        imageCopyUtil = ImageCopyUtil_getInstance();
        canvasImage = this.getCanvasImage();
        scaledImage = this.animationFactoryImageScaleUtil.createImage(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        openGLUtil = OpenGLUtil_getInstance();
        scaledImage = openGLUtil.addImage(scaledImage);
        copyOfScaledImage = imageCopyUtil.createImageForRotation(scaledImage);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            jtemp4 = AngleFactory_getInstance();
            return (AllBinaryAdjustedJ2SEImageRotationAnimation { }).jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7(scaledImage, copyOfScaledImage, AngleInfo_getInstance1(this.angleIncrementP), jtemp4.TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp3 = AngleFactory_getInstance();
            return (AllBinaryJ2SEImageRotationAnimation { }).jinit_AllBinaryJ2SEImageRotationAnimation_5(scaledImage, copyOfScaledImage, AngleInfo_getInstance1(this.angleIncrementP), jtemp3.TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual short getAngleIncrement()
   {
        return this.angleIncrementP;
   }
};


void AllBinaryJ2SEImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AllBinaryJ2SEImageRotationAnimationFactory AllBinaryJ2SEImageRotationAnimationFactory_createDXY(Image image, int width, int height, int dx, int dy, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
{
        AllBinaryJ2SEImageRotationAnimationFactory imageRotationAnimationFactory;
        imageRotationAnimationFactory = (AllBinaryJ2SEImageRotationAnimationFactory { }).jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx = dx;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy = dy;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx = dx;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy = dy;
        return imageRotationAnimationFactory;
}


