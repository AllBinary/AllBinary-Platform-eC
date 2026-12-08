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
import "Image"
import "AnimationBehaviorFactory"
import "ImageArrayAnimation"
import "AnimationBehavior"
import "AdjustedImageArrayAnimation"
import "Animation"
import "ScaleProperties"

public class ImageArrayAnimationFactory : JObject
{
public:
   int dx;
   int dy;
   Image * imageArray;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_ImageArrayAnimationFactory()
   {
    this.dx = 0;
    this.dy = 0;
   }
   ImageArrayAnimationFactory jinit_ImageArrayAnimationFactory_4(Image * imageArray, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_ImageArrayAnimationFactory();
      {
        this.imageArray = imageArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        if (this.dx != 0 || this.dy != 0) {
            return (AdjustedImageArrayAnimation { }).jinit_AdjustedImageArrayAnimation_4((void *)(this.imageArray), this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return (ImageArrayAnimation { }).jinit_ImageArrayAnimation_2((void *)(this.imageArray), AnimationBehavior_getInstance());
        }
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void ImageArrayAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


