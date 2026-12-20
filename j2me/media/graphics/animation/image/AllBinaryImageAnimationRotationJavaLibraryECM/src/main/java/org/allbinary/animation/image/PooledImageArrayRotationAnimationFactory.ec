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
import "AnimationInterfaceFactoryInterface"
import "AngleFactory"
import "GameConfigurationCentral"
import "Image"
import "AnimationBehaviorFactory"
import "NullUtil"
import "ImageToRotationImageArrayUtil"
import "ImageArrayRotationAnimationInfo"
import "AdjustedImageArrayRotationAnimation"
import "Animation"
import "ScaleProperties"

//TWB - Adjustments should be done in the resource creation and not at the animation level
public class PooledImageArrayRotationAnimationFactory : JObject
{
public:
   JObject allBinaryImageRotationAnimationInfo;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_PooledImageArrayRotationAnimationFactory()
   {
      NullUtil jtemp5;
    jtemp5 = NullUtil_getInstance();
    this.allBinaryImageRotationAnimationInfo = jtemp5.NULL_OBJECT;
   }
   PooledImageArrayRotationAnimationFactory jinit_PooledImageArrayRotationAnimationFactory_7(Image image, int width, int height, int dx, int dy, int angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
   {
      AngleFactory jtemp6;
      ImageToRotationImageArrayUtil jtemp7;
      jinit_JObject_0();
      jfields_PooledImageArrayRotationAnimationFactory();
      {
        int totalAngle;
        Image * imageArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        jtemp6 = AngleFactory_getInstance();
        totalAngle = ((int) jtemp6.TOTAL_ANGLE);
        jtemp7 = ImageToRotationImageArrayUtil_getInstance();
        imageArray = (void *)(jtemp7.generate(image, angleIncrement, totalAngle));
        this.allBinaryImageRotationAnimationInfo = (ImageArrayRotationAnimationInfo { }).jinit_ImageArrayRotationAnimationInfo_5((void *)(imageArray), angleIncrement, totalAngle, dx, dy);
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return AdjustedImageArrayRotationAnimation_createAdjustedImageArrayRotationAnimationInfo(this.allBinaryImageRotationAnimationInfo, this.animationBehaviorFactory.getOrCreateInstance());
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void PooledImageArrayRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

PooledImageArrayRotationAnimationFactory PooledImageArrayRotationAnimationFactory_createFactory(Image image, AnimationBehaviorFactory animationBehaviorFactory)
{
      AngleFactory jtemp1;
      GameConfigurationCentral jtemp2;
        int totalAngle;
        int angleIncrement;
        jtemp1 = AngleFactory_getInstance();
        totalAngle = ((int) jtemp1.TOTAL_ANGLE);
        jtemp2 = GameConfigurationCentral_getInstance();
        angleIncrement = (totalAngle / jtemp2.getGameControlFidelity());
        return (PooledImageArrayRotationAnimationFactory { }).jinit_PooledImageArrayRotationAnimationFactory_7(image, image.getWidth_0(), image.getHeight_0(), -(image.getWidth_0() >> 2), -(image.getHeight_0() >> 2), angleIncrement, animationBehaviorFactory);
}

PooledImageArrayRotationAnimationFactory PooledImageArrayRotationAnimationFactory_createDXY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
      AngleFactory jtemp3;
      GameConfigurationCentral jtemp4;
        int totalAngle;
        int angleIncrement;
        jtemp3 = AngleFactory_getInstance();
        totalAngle = ((int) jtemp3.TOTAL_ANGLE);
        jtemp4 = GameConfigurationCentral_getInstance();
        angleIncrement = (totalAngle / jtemp4.getGameControlFidelity());
        return (PooledImageArrayRotationAnimationFactory { }).jinit_PooledImageArrayRotationAnimationFactory_7(image, image.getWidth_0(), image.getHeight_0(), dx, dy, angleIncrement, animationBehaviorFactory);
}


