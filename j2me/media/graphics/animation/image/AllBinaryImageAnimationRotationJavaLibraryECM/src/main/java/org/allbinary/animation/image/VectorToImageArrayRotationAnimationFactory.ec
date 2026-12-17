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
import "AnimationFrameToImageUtil"
import "VectorAnimation"
import "PrimitiveIntUtil"
import "VectorInfo"
import "BasicColor"
import "AnimationBehaviorFactory"
import "AngleFactory"
import "GameConfigurationCentral"
import "ImageToRotationImageArrayUtil"
import "AdjustedImageArrayRotationAnimation"
import "AngleInfo"
import "Animation"
import "ScaleProperties"

public class VectorToImageArrayRotationAnimationFactory : BaseImageAnimationFactory
{
public:
   Image * imageArray;
   int angleIncrement;

   void jfields_VectorToImageArrayRotationAnimationFactory()
   {
    this.imageArray = (NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY);
   }
   VectorToImageArrayRotationAnimationFactory jinit_VectorToImageArrayRotationAnimationFactory_3(VectorInfo vectorInfo, BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
   {
      AnimationFrameToImageUtil jtemp1;
      {
        jtemp1 = AnimationFrameToImageUtil_getInstance();
        jinit_BaseImageAnimationFactory_7(jtemp1.getInstanceTranslate(vectorInfo.getWidth(), vectorInfo.getHeight(), VectorAnimation_createVectorAnimation((void *)(vectorInfo.getPoints()), basicColor, animationBehaviorFactory.getOrCreateInstance())), (void *)(PrimitiveIntUtil_getArrayInstance()), 0, 0, 0, 0, animationBehaviorFactory);
        jfields_VectorToImageArrayRotationAnimationFactory();
        this.init();
      }
      return this;
   }
   virtual void init()
   {
      GameConfigurationCentral jtemp2;
      ImageToRotationImageArrayUtil jtemp3;
        AngleFactory angleFactory;
        angleFactory = AngleFactory_getInstance();
        jtemp2 = GameConfigurationCentral_getInstance();
        this.angleIncrement = ((int) angleFactory.TOTAL_ANGLE) / jtemp2.getGameControlFidelity();
        jtemp3 = ImageToRotationImageArrayUtil_getInstance();
        this.imageArray = (void *)(jtemp3.generate(this.getImage(), this.getAngleIncrement(), ((int) angleFactory.TOTAL_ANGLE)));
   }
   virtual Animation getInstance1(int instanceId)
   {
      AngleFactory jtemp4;
      AngleFactory jtemp5;
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            jtemp5 = AngleFactory_getInstance();
            return (AdjustedImageArrayRotationAnimation { }).jinit_AdjustedImageArrayRotationAnimation_6((void *)(this.imageArray), AngleInfo_getInstance1(((short) this.getAngleIncrement())), ((int) jtemp5.TOTAL_ANGLE), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            jtemp4 = AngleFactory_getInstance();
            return AdjustedImageArrayRotationAnimation_createAnimation_4((void *)(this.imageArray), AngleInfo_getInstance1(((short) this.angleIncrement)), ((int) jtemp4.TOTAL_ANGLE), this.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual int getAngleIncrement()
   {
        return this.angleIncrement;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void VectorToImageArrayRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


