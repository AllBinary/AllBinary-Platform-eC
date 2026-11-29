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
import "PrimitiveIntUtil"
import "AndroidImageInterface"
import "ScreenRelationalUtil"
import "ImageScaleUtil"
import "GameFeatureImageCacheFactory"
import "AnimationBehaviorFactory"
import "ImageAnimation"
import "Animation"

public class AllBinaryScreenRelationalImageAnimationInterfaceFactory : BaseImageAnimationFactory
{
public:
   Image lastImage;

   void jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
   {
    this.lastImage = (NullImage_jclinit(), NullImage_NULL_IMAGE);
   }
   AllBinaryScreenRelationalImageAnimationInterfaceFactory jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory_2(Image image, AnimationBehaviorFactory animationBehaviorFactory)
   {
      ScreenRelationalUtil jtemp2;
      ImageScaleUtil jtemp3;
      {
        float scale;
        jinit_BaseImageAnimationFactory_7(image, PrimitiveIntUtil_getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory);
        jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory();
        if (this.lastImage != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            JObject androidImageInterface;
            androidImageInterface = ((JObject)(this.lastImage));
            
            ((Bitmap)((void * (*)(void *))JR_method(androidImageInterface, "getBitmap"))(androidImageInterface)).recycle();
        }
        jtemp2 = ScreenRelationalUtil_getInstance();
        scale = jtemp2.getScaleImage(image);
        jtemp3 = ImageScaleUtil_getInstance();
        this.lastImage = jtemp3.createImage(GameFeatureImageCacheFactory_getInstance(), this.getImage(), scale, scale, false);
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return (ImageAnimation { }).jinit_ImageAnimation_2(this.lastImage, this.animationBehaviorFactory.getOrCreateInstance());
   }
};


void AllBinaryScreenRelationalImageAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


