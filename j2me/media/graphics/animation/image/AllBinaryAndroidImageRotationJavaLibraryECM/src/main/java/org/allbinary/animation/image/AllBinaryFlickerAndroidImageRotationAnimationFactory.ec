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
import "NullImage"
import "Image"
import "AnimationBehaviorFactory"
import "ImageCopyUtil"
import "AllBinaryFlickerAndroidImageRotationAnimation"
import "AngleInfo"
import "AngleFactory"
import "Animation"
import "ScaleProperties"

public class AllBinaryFlickerAndroidImageRotationAnimationFactory : JObject
{
public:
   Image image;
   short angleIncrement;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
   {
    this.image = (NullImage_jclinit(), NullImage_NULL_IMAGE);
   }
   AllBinaryFlickerAndroidImageRotationAnimationFactory jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5(Image image, int width, int height, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory();
      {
        this.setImage(image);
        this.angleIncrement = angleIncrement;
        this.animationBehaviorFactory = animationBehaviorFactory;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      ImageCopyUtil jtemp1;
      AngleFactory jtemp2;
        Image image;
        jtemp1 = ImageCopyUtil_getInstance();
        image = jtemp1.createImage(this.getImage());
        jtemp2 = AngleFactory_getInstance();
        return (AllBinaryFlickerAndroidImageRotationAnimation { }).jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(this.getImage(), image, AngleInfo_getInstance1(this.angleIncrement), jtemp2.TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance());
   }
   virtual short getAngleIncrement()
   {
        return this.angleIncrement;
   }
   virtual void setImage(Image image)
   {
        this.image = image;
   }
   virtual Image getImage()
   {
        return this.image;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void AllBinaryFlickerAndroidImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


