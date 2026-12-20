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
import "NullImage"
import "Image"
import "AngleFactory"
import "GameConfigurationCentral"
import "AnimationBehaviorFactory"
import "PrimitiveIntUtil"
import "ImageToRotationImageArrayUtil"
import "ImageArrayRotationAnimation"
import "AngleInfo"
import "AdjustedImageArrayRotationAnimation"
import "Animation"

public class AllBinaryArrayImageRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   Image * imageArray;
   int angleIncrement;

   void jfields_AllBinaryArrayImageRotationAnimationFactory()
   {
    this.imageArray = (NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY);
   }
   AllBinaryArrayImageRotationAnimationFactory jinit_AllBinaryArrayImageRotationAnimationFactory_5(Image image, int width, int height, int angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        jfields_AllBinaryArrayImageRotationAnimationFactory();
        this.angleIncrement = angleIncrement;
        this.init();
      }
      return this;
   }
   void init()
   {
      ImageToRotationImageArrayUtil jtemp3;
      AngleFactory jtemp4;
        jtemp4 = AngleFactory_getInstance();
        jtemp3 = ImageToRotationImageArrayUtil_getInstance();
        this.setImageArray((void *)(jtemp3.generate(this.getImage(), this.getAngleIncrement(), ((int) jtemp4.TOTAL_ANGLE))));
   }
   void initDXY(int dx, int dy)
   {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
   }
   virtual Animation getInstance1(int instanceId)
   {
      AngleFactory jtemp5;
      AngleFactory jtemp6;
        Image * scaledImageArray;
        int size;
        Image image;
        scaledImageArray = ((Image *) JR_newArray(sizeof(Image), JR_len(this.imageArray)));
        size = JR_len(scaledImageArray);
        image = this.getImage();
        { int index; for (index = 0; index < size; index++) {
            scaledImageArray[JR_index((void *)(scaledImageArray), index)] = this.animationFactoryImageScaleUtil.createImage(image, image.getWidth_0(), image.getHeight_0(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        } }
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            jtemp6 = AngleFactory_getInstance();
            return (AdjustedImageArrayRotationAnimation { }).jinit_AdjustedImageArrayRotationAnimation_6((void *)(scaledImageArray), AngleInfo_getInstance1(((short) this.getAngleIncrement())), ((int) jtemp6.TOTAL_ANGLE), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp5 = AngleFactory_getInstance();
            return (ImageArrayRotationAnimation { }).jinit_ImageArrayRotationAnimation_4((void *)(scaledImageArray), AngleInfo_getInstance1(((short) this.getAngleIncrement())), ((int) jtemp5.TOTAL_ANGLE), this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual void setImageArray(Image * imageArray)
   {
        this.imageArray = imageArray;
   }
   virtual int getAngleIncrement()
   {
        return this.angleIncrement;
   }
};


void AllBinaryArrayImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AllBinaryArrayImageRotationAnimationFactory AllBinaryArrayImageRotationAnimationFactory_createFactory(Image image, int dx, int dy)
{
      AngleFactory jtemp1;
      GameConfigurationCentral jtemp2;
        AllBinaryArrayImageRotationAnimationFactory arrayImageRotationAnimationFactory;
        jtemp1 = AngleFactory_getInstance();
        jtemp2 = GameConfigurationCentral_getInstance();
        arrayImageRotationAnimationFactory = (AllBinaryArrayImageRotationAnimationFactory { }).jinit_AllBinaryArrayImageRotationAnimationFactory_5(image, image.getWidth_0(), image.getHeight_0(), ((int) jtemp1.TOTAL_ANGLE) / jtemp2.getGameControlFidelity(), AnimationBehaviorFactory_getInstance());
        arrayImageRotationAnimationFactory.initDXY(dx, dy);
        return arrayImageRotationAnimationFactory;
}

AllBinaryArrayImageRotationAnimationFactory AllBinaryArrayImageRotationAnimationFactory_createFactoryA(Image image, int dx, int dy, int angleIncrement)
{
        AllBinaryArrayImageRotationAnimationFactory arrayImageRotationAnimationFactory;
        arrayImageRotationAnimationFactory = (AllBinaryArrayImageRotationAnimationFactory { }).jinit_AllBinaryArrayImageRotationAnimationFactory_5(image, image.getWidth_0(), image.getHeight_0(), angleIncrement, AnimationBehaviorFactory_getInstance());
        arrayImageRotationAnimationFactory.initDXY(dx, dy);
        return arrayImageRotationAnimationFactory;
}


