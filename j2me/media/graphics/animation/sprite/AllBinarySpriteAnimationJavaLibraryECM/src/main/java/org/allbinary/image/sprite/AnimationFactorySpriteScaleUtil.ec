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
// package org.allbinary.image.sprite
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageCacheFactory"
import "ImageCache"
import "ImageScaleUtil"
import "OpenGLUtil"
import "J2SEMath"
import "OpenGLESImageExclusionUtil"
import "SpriteFactory"
import "Sprite"
import "Image"

public class AnimationFactorySpriteScaleUtil : JObject
{
public:
   ImageCache imageCache;
   ImageScaleUtil imageScaleUtil;
   OpenGLUtil openGLUtil;
   J2SEMath j2seMath;
   OpenGLESImageExclusionUtil openGLESImageExclusionUtil;

   void jfields_AnimationFactorySpriteScaleUtil()
   {
    this.imageCache = ImageCacheFactory_getInstance();
    this.imageScaleUtil = ImageScaleUtil_getInstance();
    this.openGLUtil = OpenGLUtil_getInstance();
    this.j2seMath = J2SEMath_getInstance();
    this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil_getInstance();
   }

   AnimationFactorySpriteScaleUtil jinit_AnimationFactorySpriteScaleUtil_0()
   {
      jinit_JObject_0();
      jfields_AnimationFactorySpriteScaleUtil();
      return this;
   }
   virtual Sprite createImage(Image image, int width, int height, int scaleWidth, int scaleHeight)
   {
        SpriteFactory spriteFactory;
        Sprite sprite;
        Image scaledImage;
        spriteFactory = SpriteFactory_getInstance();
        sprite = null;
        scaledImage = null;
        if (scaleWidth != 0 && scaleHeight != 0) {
            float scaleX;
            float scaleY;
            scaleX = (((float) scaleWidth)) / (((float) width));
            scaleY = (((float) scaleHeight)) / (((float) height));
            if ((scaleX == 1.0f && scaleY == 1.0f) || (scaleX == 0.0f || scaleY == 0.0f)) {
                scaledImage = this.openGLUtil.addImage(image);
                sprite = spriteFactory.createSprite(scaledImage, width, height);
            } else {
                if (this.openGLESImageExclusionUtil.isCustomScaling(image)) {
                    int width2;
                    int height2;
                    int multiplesOf16Width;
                    int by16Width;
                    int multiplesOf16Height;
                    int by16Height;
                    width2 = this.j2seMath.round(((float) (scaleWidth)) - 0.5f);
                    height2 = this.j2seMath.round(((float) (scaleHeight)) - 0.5f);
                    multiplesOf16Width = width2 / 16;
                    by16Width = multiplesOf16Width * 16;
                    scaleX = (((float) by16Width)) / ((float) width);
                    multiplesOf16Height = height2 / 16;
                    by16Height = multiplesOf16Height * 16;
                    scaleY = (((float) by16Height)) / ((float) height);
                    if (scaleWidth < width) {
                        scaleX = scaleX * 2.35f;
                    }
                    if (scaleHeight < height) {
                        scaleY = scaleY * 2.35f;
                    }
                }
                scaledImage = this.imageScaleUtil.createImage2(this.imageCache, image, scaleX, 1.0f, scaleY, 1.0f, true);
                sprite = spriteFactory.createSprite(scaledImage, ((int) (((float) width) * scaleX)), ((int) (((float) height) * scaleY)));
            }
        } else {
            scaledImage = this.openGLUtil.addImage(image);
            sprite = spriteFactory.createSprite(scaledImage, width, height);
        }
        return sprite;
   }
};

AnimationFactorySpriteScaleUtil AnimationFactorySpriteScaleUtil_instance;

void AnimationFactorySpriteScaleUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnimationFactorySpriteScaleUtil_instance = (AnimationFactorySpriteScaleUtil { }).jinit_AnimationFactorySpriteScaleUtil_0();
}

AnimationFactorySpriteScaleUtil AnimationFactorySpriteScaleUtil_getInstance()
{
        return (AnimationFactorySpriteScaleUtil_jclinit(), AnimationFactorySpriteScaleUtil_instance);
}


