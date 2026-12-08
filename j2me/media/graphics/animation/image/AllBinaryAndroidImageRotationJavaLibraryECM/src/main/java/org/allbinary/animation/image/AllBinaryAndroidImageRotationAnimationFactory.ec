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
import "AngleFactory"
import "GameConfigurationCentral"
import "Image"
import "AnimationBehaviorFactory"
import "PrimitiveIntUtil"
import "Features"
import "OpenGLFeatureFactory"
import "ImageCopyUtil"
import "AllBinaryFlickerAndroidImageRotationAnimation"
import "AngleInfo"
import "AllBinaryAdjustedAndroidImageRotationAnimation"
import "Animation"

public class AllBinaryAndroidImageRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   short angleIncrement;
   bool resizeCanvasForRotation;
   virtual void init(int dx, int dy)
   {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
   }
   AllBinaryAndroidImageRotationAnimationFactory jinit_AllBinaryAndroidImageRotationAnimationFactory_6(Image image, int width, int height, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        this.angleIncrement = angleIncrement;
        this.resizeCanvasForRotation = resizeCanvasForRotation;
      }
      return this;
   }
   Image getCanvasImage()
   {
      OpenGLFeatureFactory jtemp7;
      ImageCopyUtil jtemp8;
        Features features;
        features = Features_getInstance();
        jtemp7 = OpenGLFeatureFactory_getInstance();
        if (this.resizeCanvasForRotation && !features.isDefault(jtemp7.OPENGL)) {
            jtemp8 = ImageCopyUtil_getInstance();
            return jtemp8.createImageScale(this.getImage(), 1.44f, false);
        } else {
            return this.getImage();
        }
   }
   virtual Animation getInstance1(int instanceId)
   {
      ImageCopyUtil jtemp9;
      AngleFactory jtemp10;
      AngleFactory jtemp11;
        Image canvasImage;
        Image scaledImage;
        Image copyOfScaledImage;
        canvasImage = this.getCanvasImage();
        scaledImage = this.animationFactoryImageScaleUtil.createImage(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        jtemp9 = ImageCopyUtil_getInstance();
        copyOfScaledImage = jtemp9.createImage(scaledImage);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            jtemp11 = AngleFactory_getInstance();
            return (AllBinaryAdjustedAndroidImageRotationAnimation { }).jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(scaledImage, copyOfScaledImage, AngleInfo_getInstance1(this.angleIncrement), jtemp11.TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp10 = AngleFactory_getInstance();
            return (AllBinaryFlickerAndroidImageRotationAnimation { }).jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(scaledImage, copyOfScaledImage, AngleInfo_getInstance1(this.angleIncrement), jtemp10.TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
};


void AllBinaryAndroidImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AllBinaryAndroidImageRotationAnimationFactory AllBinaryAndroidImageRotationAnimationFactory_createFactory(Image image, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
{
      AngleFactory jtemp1;
      GameConfigurationCentral jtemp2;
        jtemp1 = AngleFactory_getInstance();
        jtemp2 = GameConfigurationCentral_getInstance();
        return (AllBinaryAndroidImageRotationAnimationFactory { }).jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, ((short) (((int) jtemp1.TOTAL_ANGLE) / jtemp2.getGameControlFidelity())), animationBehaviorFactory, false);
}

AllBinaryAndroidImageRotationAnimationFactory AllBinaryAndroidImageRotationAnimationFactory_createFactoryA(Image image, int width, int height, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (AllBinaryAndroidImageRotationAnimationFactory { }).jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, false);
}

AllBinaryAndroidImageRotationAnimationFactory AllBinaryAndroidImageRotationAnimationFactory_createFactoryU(Image image, AnimationBehaviorFactory animationBehaviorFactory)
{
      AngleFactory jtemp3;
      GameConfigurationCentral jtemp4;
        AllBinaryAndroidImageRotationAnimationFactory androidImageRotationAnimationFactory;
        jtemp3 = AngleFactory_getInstance();
        jtemp4 = GameConfigurationCentral_getInstance();
        androidImageRotationAnimationFactory = (AllBinaryAndroidImageRotationAnimationFactory { }).jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, image.getWidth(), image.getHeight(), ((short) (((int) jtemp3.TOTAL_ANGLE) / jtemp4.getGameControlFidelity())), animationBehaviorFactory, false);
        androidImageRotationAnimationFactory.init(-(image.getWidth() >> 2), -(image.getHeight() >> 2));
        return androidImageRotationAnimationFactory;
}

AllBinaryAndroidImageRotationAnimationFactory AllBinaryAndroidImageRotationAnimationFactory_createFactoryDXYU(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
      AngleFactory jtemp5;
      GameConfigurationCentral jtemp6;
        AllBinaryAndroidImageRotationAnimationFactory androidImageRotationAnimationFactory;
        jtemp5 = AngleFactory_getInstance();
        jtemp6 = GameConfigurationCentral_getInstance();
        androidImageRotationAnimationFactory = (AllBinaryAndroidImageRotationAnimationFactory { }).jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, image.getWidth(), image.getHeight(), ((short) (((int) jtemp5.TOTAL_ANGLE) / jtemp6.getGameControlFidelity())), animationBehaviorFactory, false);
        androidImageRotationAnimationFactory.init(dx, dy);
        return androidImageRotationAnimationFactory;
}

AllBinaryAndroidImageRotationAnimationFactory AllBinaryAndroidImageRotationAnimationFactory_createFactoryADXY(Image image, int width, int height, int dx, int dy, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
{
        AllBinaryAndroidImageRotationAnimationFactory androidImageRotationAnimationFactory;
        androidImageRotationAnimationFactory = (AllBinaryAndroidImageRotationAnimationFactory { }).jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        androidImageRotationAnimationFactory.init(dx, dy);
        return androidImageRotationAnimationFactory;
}


