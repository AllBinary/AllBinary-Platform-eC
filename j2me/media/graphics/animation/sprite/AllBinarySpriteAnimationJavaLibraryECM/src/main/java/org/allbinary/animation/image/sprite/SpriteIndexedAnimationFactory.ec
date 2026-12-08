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
import "BaseImageAnimationFactory"
import "ProceduralAnimationInterfaceFactoryInterface"
import "PrimitiveIntUtil"
import "Image"
import "BasicColor"
import "AnimationBehaviorFactory"
import "BasicColorUtil"
import "AnimationFactorySpriteScaleUtil"
import "AndroidUtil"
import "Sprite"
import "SpriteIndexedAnimation"
import "AdjustedSpriteIndexedAnimation"
import "Animation"

public class SpriteIndexedAnimationFactory : BaseImageAnimationFactory
{
public:
   AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
   BasicColor * basicColorArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || BaseImageAnimationFactory::jimplements(jname);
   }

   void jfields_SpriteIndexedAnimationFactory()
   {
      BasicColorUtil jtemp2;
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil_getInstance();
    jtemp2 = BasicColorUtil_getInstance();
    this.basicColorArray = jtemp2.ZERO_ARRAY;
   }
   SpriteIndexedAnimationFactory jinit_SpriteIndexedAnimationFactory_8(Image image, BasicColor * basicColorArray, int * sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(sequenceArray), width, height, dx, dy, animationBehaviorFactory);
        jfields_SpriteIndexedAnimationFactory();
        this.basicColorArray = basicColorArray;
      }
      return this;
   }
   void initHWH()
   {
        this.animationFactoryInitializationVisitor.dx = -(this.animationFactoryInitializationVisitor.width >> 2);
        this.animationFactoryInitializationVisitor.dy = -(this.animationFactoryInitializationVisitor.height >> 2);
        if (AndroidUtil_isAndroid()) {
            this.animationFactoryInitializationVisitor.dx += 3;
        }
   }
   virtual Animation getInstance1(int instanceId)
   {
        Sprite sprite;
        sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            return (AdjustedSpriteIndexedAnimation { }).jinit_AdjustedSpriteIndexedAnimation_6(sprite, this.getImage(), (void *)(this.basicColorArray), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return (SpriteIndexedAnimation { }).jinit_SpriteIndexedAnimation_4(sprite, this.getImage(), (void *)(this.basicColorArray), this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return this.getInstance1(0);
   }
};


void SpriteIndexedAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

SpriteIndexedAnimationFactory SpriteIndexedAnimationFactory_createCWHDXY(Image image, BasicColor * basicColorArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (SpriteIndexedAnimationFactory { }).jinit_SpriteIndexedAnimationFactory_8(image, (void *)(basicColorArray), (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, dx, dy, animationBehaviorFactory);
}

SpriteIndexedAnimationFactory SpriteIndexedAnimationFactory_createCWH(Image image, BasicColor * basicColorArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
{
        SpriteIndexedAnimationFactory spriteIndexedAnimationFactory;
        spriteIndexedAnimationFactory = (SpriteIndexedAnimationFactory { }).jinit_SpriteIndexedAnimationFactory_8(image, (void *)(basicColorArray), (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        spriteIndexedAnimationFactory.initHWH();
        return spriteIndexedAnimationFactory;
}

SpriteIndexedAnimationFactory SpriteIndexedAnimationFactory_createWH(Image image, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
{
      BasicColorUtil jtemp1;
        jtemp1 = BasicColorUtil_getInstance();
        return (SpriteIndexedAnimationFactory { }).jinit_SpriteIndexedAnimationFactory_8(image, (void *)(jtemp1.ZERO_ARRAY), (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
}


