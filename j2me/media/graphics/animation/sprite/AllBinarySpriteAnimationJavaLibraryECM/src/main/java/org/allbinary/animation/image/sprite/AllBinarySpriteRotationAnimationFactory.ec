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
import "AnimationBehaviorFactory"
import "AnimationFactorySpriteScaleUtil"
import "ForcedLogUtil"
import "Sprite"
import "AllBinarySpriteRotationAnimation"
import "AllBinaryAdjustedSpriteRotationAnimation"
import "Animation"

public class AllBinarySpriteRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || BaseImageAnimationFactory::jimplements(jname);
   }

   void jfields_AllBinarySpriteRotationAnimationFactory()
   {
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil_getInstance();
   }
   AllBinarySpriteRotationAnimationFactory jinit_AllBinarySpriteRotationAnimationFactory_7(Image image, int * sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(sequenceArray), width, height, dx, dy, animationBehaviorFactory);
        jfields_AllBinarySpriteRotationAnimationFactory();
        if (animationBehaviorFactory == AnimationBehaviorFactory_getInstance()) {
            ForcedLogUtil_log(JR_lit("Using default AnimationBehaviorFactory with IndexedAnimationFactory"), this);
        }
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
   }
   void initWH(int dx, int dy)
   {
        this.init(dx, dy);
        this.animationFactoryInitializationVisitor.dx += -this.animationFactoryInitializationVisitor.width / 5;
        this.animationFactoryInitializationVisitor.dy += -this.animationFactoryInitializationVisitor.height / 5;
   }
   virtual Animation getInstance1(int instanceId)
   {
        Sprite sprite;
        sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            return (AllBinaryAdjustedSpriteRotationAnimation { }).jinit_AllBinaryAdjustedSpriteRotationAnimation_5(sprite, this.getImage(), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return (AllBinarySpriteRotationAnimation { }).jinit_AllBinarySpriteRotationAnimation_3(sprite, this.getImage(), this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return this.getInstance1(0);
   }
};


void AllBinarySpriteRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AllBinarySpriteRotationAnimationFactory AllBinarySpriteRotationAnimationFactory_createWHDY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
        AllBinarySpriteRotationAnimationFactory spriteRotationAnimationFactory;
        spriteRotationAnimationFactory = (AllBinarySpriteRotationAnimationFactory { }).jinit_AllBinarySpriteRotationAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), (image.getHeight_0() >> 2), (image.getHeight_0() >> 2), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.initWH(dx, dy);
        return spriteRotationAnimationFactory;
}

AllBinarySpriteRotationAnimationFactory AllBinarySpriteRotationAnimationFactory_createWH(Image image, AnimationBehaviorFactory animationBehaviorFactory)
{
        return AllBinarySpriteRotationAnimationFactory_createWHDY(image, 0, 0, animationBehaviorFactory);
}

AllBinarySpriteRotationAnimationFactory AllBinarySpriteRotationAnimationFactory_createDXY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
        AllBinarySpriteRotationAnimationFactory spriteRotationAnimationFactory;
        spriteRotationAnimationFactory = (AllBinarySpriteRotationAnimationFactory { }).jinit_AllBinarySpriteRotationAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.init(dx, dy);
        return spriteRotationAnimationFactory;
}

AllBinarySpriteRotationAnimationFactory AllBinarySpriteRotationAnimationFactory_createDXYQ(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
        AllBinarySpriteRotationAnimationFactory spriteRotationAnimationFactory;
        spriteRotationAnimationFactory = (AllBinarySpriteRotationAnimationFactory { }).jinit_AllBinarySpriteRotationAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), (image.getHeight_0() >> 2), (image.getHeight_0() >> 2), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.init(dx, dy);
        return spriteRotationAnimationFactory;
}

AllBinarySpriteRotationAnimationFactory AllBinarySpriteRotationAnimationFactory_createQ(Image image, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (AllBinarySpriteRotationAnimationFactory { }).jinit_AllBinarySpriteRotationAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), (image.getHeight_0() >> 2), (image.getHeight_0() >> 2), 0, 0, animationBehaviorFactory);
}

AllBinarySpriteRotationAnimationFactory AllBinarySpriteRotationAnimationFactory_createWHF(Image image, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (AllBinarySpriteRotationAnimationFactory { }).jinit_AllBinarySpriteRotationAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
}


