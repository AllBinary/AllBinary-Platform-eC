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
// package org.allbinary.animation.image.sprite
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "AnimationFactoryImageScaleUtil"
import "AnimationFactorySpriteScaleUtil"
import "Image"
import "Sound"
import "ScaleProperties"
import "AnimationBehaviorFactory"
import "ForcedLogUtil"
import "ImageAnimation"
import "Animation"
import "Sprite"
import "SpriteIndexedAnimation"
import "BasicColorUtil"
import "IndexedAnimation"
import "Player"
import "CaptionIndexedAnimation"

public class ImageCaptionIndexedAnimationFactory : JObject
{
public:
   AnimationFactoryImageScaleUtil animationFactoryImageScaleUtil;
   AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
   Image captionImage;
   Image spriteMovieImage;
   int frameWidth;
   int frameHeight;
   int captionDx;
   int captionDy;
   int dx;
   int dy;
   int time;
   Sound soundInterface;
   ScaleProperties scaleProperties;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_ImageCaptionIndexedAnimationFactory()
   {
    this.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil_getInstance();
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil_getInstance();
    this.scaleProperties = (ScaleProperties_jclinit(), ScaleProperties_instance);
   }
   ImageCaptionIndexedAnimationFactory jinit_ImageCaptionIndexedAnimationFactory_11(Image captionImage, Image spriteMovieImage, Sound soundInterface, int frameWidth, int frameHeight, int captionDx, int captionDy, int dx, int dy, int time, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_ImageCaptionIndexedAnimationFactory();
      {
        if (animationBehaviorFactory == AnimationBehaviorFactory_getInstance()) {
            ForcedLogUtil_log(JR_lit("Using default AnimationBehaviorFactory with IndexedAnimationFactory"), this);
        }
        this.captionImage = captionImage;
        this.spriteMovieImage = spriteMovieImage;
        this.frameWidth = frameWidth;
        this.frameHeight = frameHeight;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.soundInterface = soundInterface;
        this.animationBehaviorFactory = animationBehaviorFactory;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      BasicColorUtil jtemp1;
        Image scaledImage;
        Animation animationInterface;
        Sprite sprite;
        IndexedAnimation movieIndexedAnimationInterface;
        JObject player;
        scaledImage = this.animationFactoryImageScaleUtil.createImage(this.captionImage, this.captionImage.getWidth_0(), this.captionImage.getHeight_0(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        animationInterface = (ImageAnimation { }).jinit_ImageAnimation_2(scaledImage, this.animationBehaviorFactory.getOrCreateInstance());
        sprite = this.animationFactorySpriteScaleUtil.createImage(this.spriteMovieImage, this.frameWidth, this.frameHeight, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        jtemp1 = BasicColorUtil_getInstance();
        movieIndexedAnimationInterface = (SpriteIndexedAnimation { }).jinit_SpriteIndexedAnimation_4(sprite, this.spriteMovieImage, (void *)(jtemp1.ZERO_ARRAY), this.animationBehaviorFactory.getOrCreateInstance());
        player = this.soundInterface.getPlayerP();
        if (player == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Sound Was not Initialized")));
        }
        return (CaptionIndexedAnimation { }).jinit_CaptionIndexedAnimation_9(animationInterface, movieIndexedAnimationInterface, player, this.captionDx, this.captionDy, this.dx, this.dy, this.time, this.animationBehaviorFactory.getOrCreateInstance());
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
        this.scaleProperties = scaleProperties;
   }
};


void ImageCaptionIndexedAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


