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
import "PrimitiveIntUtil"
import "Image"
import "AnimationBehaviorFactory"
import "AnimationFactorySpriteScaleUtil"
import "Sprite"
import "SpriteIndexedAnimation"
import "BasicColorUtil"
import "AdjustedSpriteIndexedAnimation"
import "Animation"

public class OneRowSpriteIndexedAnimationFactory : BaseImageAnimationFactory
{
public:
   AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;

   void jfields_OneRowSpriteIndexedAnimationFactory()
   {
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil_getInstance();
   }
   OneRowSpriteIndexedAnimationFactory jinit_OneRowSpriteIndexedAnimationFactory_7(Image image, int * sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(sequenceArray), width, height, dx, dy, animationBehaviorFactory);
        jfields_OneRowSpriteIndexedAnimationFactory();
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
   }
   virtual void initW(int dx)
   {
        this.init(dx, 0);
        this.animationFactoryInitializationVisitor.dx += -(this.animationFactoryInitializationVisitor.width >> 2);
   }
   virtual Animation getInstance1(int instanceId)
   {
      BasicColorUtil jtemp1;
      BasicColorUtil jtemp2;
        Sprite sprite;
        sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            jtemp2 = BasicColorUtil_getInstance();
            return (AdjustedSpriteIndexedAnimation { }).jinit_AdjustedSpriteIndexedAnimation_6(sprite, this.getImage(), (void *)(jtemp2.ZERO_ARRAY), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp1 = BasicColorUtil_getInstance();
            return (SpriteIndexedAnimation { }).jinit_SpriteIndexedAnimation_4(sprite, this.getImage(), (void *)(jtemp1.ZERO_ARRAY), this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
};


void OneRowSpriteIndexedAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

OneRowSpriteIndexedAnimationFactory OneRowSpriteIndexedAnimationFactory_createFactoryDX(Image image, int dx, AnimationBehaviorFactory animationBehaviorFactory)
{
        OneRowSpriteIndexedAnimationFactory oneRowSpriteIndexedAnimationFactory;
        oneRowSpriteIndexedAnimationFactory = (OneRowSpriteIndexedAnimationFactory { }).jinit_OneRowSpriteIndexedAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        oneRowSpriteIndexedAnimationFactory.initW(dx);
        return oneRowSpriteIndexedAnimationFactory;
}

OneRowSpriteIndexedAnimationFactory OneRowSpriteIndexedAnimationFactory_createFactoryDXY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
        OneRowSpriteIndexedAnimationFactory oneRowSpriteIndexedAnimationFactory;
        oneRowSpriteIndexedAnimationFactory = (OneRowSpriteIndexedAnimationFactory { }).jinit_OneRowSpriteIndexedAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        oneRowSpriteIndexedAnimationFactory.init(dx, dy);
        return oneRowSpriteIndexedAnimationFactory;
}

OneRowSpriteIndexedAnimationFactory OneRowSpriteIndexedAnimationFactory_createFactoryWH(Image image, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (OneRowSpriteIndexedAnimationFactory { }).jinit_OneRowSpriteIndexedAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
}

OneRowSpriteIndexedAnimationFactory OneRowSpriteIndexedAnimationFactory_createFactory(Image image, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (OneRowSpriteIndexedAnimationFactory { }).jinit_OneRowSpriteIndexedAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
}


