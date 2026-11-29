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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageJ2MEScaleUtil"
import "Image"
import "ScaleProperties"
import "AnimationFactoryInitializationVisitor"
import "BaseImageAnimationFactory"

public class AnimationFactoryImageScaleUtil : JObject
{
public:
   ImageJ2MEScaleUtil imageScaleUtil;

   void jfields_AnimationFactoryImageScaleUtil()
   {
    this.imageScaleUtil = ImageJ2MEScaleUtil_getInstance();
   }

   AnimationFactoryImageScaleUtil jinit_AnimationFactoryImageScaleUtil_0()
   {
      jinit_JObject_0();
      jfields_AnimationFactoryImageScaleUtil();
      return this;
   }
   virtual Image createImage(Image image, int width, int height, int scaleWidth, int scaleHeight)
   {
        Image scaledImage;
        scaledImage = null;
        if (scaleWidth != 0 && scaleHeight != 0) {
            float scaleX;
            float scaleY;
            scaleX = (((float) scaleWidth)) / (((float) width));
            scaleY = (((float) scaleHeight)) / (((float) height));
            if ((scaleX == 1.0f && scaleY == 1.0f) || (scaleX == 0.0f || scaleY == 0.0f)) {
                scaledImage = image;
            } else {
                int scaledWidth;
                int scaledHeight;
                scaledWidth = ((int) (scaleX * ((float) width)));
                scaledHeight = ((int) (scaleY * ((float) height)));
                scaledImage = this.imageScaleUtil.scale(image, scaledWidth, scaledHeight);
            }
        } else {
            scaledImage = image;
        }
        return scaledImage;
   }
   virtual void processAdjust(BaseImageAnimationFactory baseImageAnimationFactory)
   {
        ScaleProperties scaleProperties;
        scaleProperties = baseImageAnimationFactory.getScalePropertiesP();
        if (scaleProperties.scaleWidth != 0 && scaleProperties.scaleHeight != 0) {
            AnimationFactoryInitializationVisitor animationFactoryInitializationVisitor;
            float scaleX;
            float scaleY;
            animationFactoryInitializationVisitor = baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP();
            scaleX = (((float) scaleProperties.scaleWidth)) / (((float) animationFactoryInitializationVisitor.width));
            scaleY = (((float) scaleProperties.scaleHeight)) / (((float) animationFactoryInitializationVisitor.height));
            if ((scaleX == 1.0f && scaleY == 1.0f) || (scaleX == 0.0f || scaleY == 0.0f)) {
            } else {
                animationFactoryInitializationVisitor.dx = ((int) (((float) animationFactoryInitializationVisitor.originalDx) * scaleX));
                animationFactoryInitializationVisitor.dy = ((int) (((float) animationFactoryInitializationVisitor.originalDy) * scaleY));
            }
        } else {
        }
   }
};

AnimationFactoryImageScaleUtil AnimationFactoryImageScaleUtil_instance;

void AnimationFactoryImageScaleUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnimationFactoryImageScaleUtil_instance = (AnimationFactoryImageScaleUtil { }).jinit_AnimationFactoryImageScaleUtil_0();
}

AnimationFactoryImageScaleUtil AnimationFactoryImageScaleUtil_getInstance()
{
        return (AnimationFactoryImageScaleUtil_jclinit(), AnimationFactoryImageScaleUtil_instance);
}


