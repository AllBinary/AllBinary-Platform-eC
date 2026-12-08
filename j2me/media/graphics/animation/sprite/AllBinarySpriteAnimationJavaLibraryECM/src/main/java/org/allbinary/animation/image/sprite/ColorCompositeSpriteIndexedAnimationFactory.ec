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
import "AnimationFactorySpriteScaleUtil"
import "BasicColor"
import "PrimitiveIntUtil"
import "Image"
import "AnimationBehaviorFactory"
import "Sprite"
import "SpriteIndexedAnimation"
import "Animation"

public class ColorCompositeSpriteIndexedAnimationFactory : BaseImageAnimationFactory
{
public:
   AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
   BasicColor * basicColorArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || BaseImageAnimationFactory::jimplements(jname);
   }

   void jfields_ColorCompositeSpriteIndexedAnimationFactory()
   {
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil_getInstance();
   }
   ColorCompositeSpriteIndexedAnimationFactory jinit_ColorCompositeSpriteIndexedAnimationFactory_5(Image image, BasicColor * basicColorArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
   {
      {
        jinit_BaseImageAnimationFactory_7(image, (void *)(PrimitiveIntUtil_getArrayInstance()), width, height, 0, 0, animationBehaviorFactory);
        jfields_ColorCompositeSpriteIndexedAnimationFactory();
        this.basicColorArray = basicColorArray;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        Sprite sprite;
        sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        return (SpriteIndexedAnimation { }).jinit_SpriteIndexedAnimation_4(sprite, this.getImage(), (void *)(this.basicColorArray), this.animationBehaviorFactory.getOrCreateInstance());
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return this.getInstance1(0);
   }
};


void ColorCompositeSpriteIndexedAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


