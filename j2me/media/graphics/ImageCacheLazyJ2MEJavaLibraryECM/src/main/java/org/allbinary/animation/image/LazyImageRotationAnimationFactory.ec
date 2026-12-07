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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "BaseImageAnimationFactory"
import "ScaleProperties"
import "ImageCacheFactory"
import "AnimationBehaviorFactory"
import "ForcedLogUtil"
import "LazyImageRotationAnimation"
import "Animation"

public class LazyImageRotationAnimationFactory : JObject
{
public:
   int layoutIndex;
   BaseImageAnimationFactory animationInterfaceFactoryInterface;
   ScaleProperties scaleProperties;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_LazyImageRotationAnimationFactory()
   {
    this.scaleProperties = (ScaleProperties_jclinit(), ScaleProperties_instance);
   }
   LazyImageRotationAnimationFactory jinit_LazyImageRotationAnimationFactory_3(int layoutIndex, int associatedLazyAnimationId, BaseImageAnimationFactory animationInterfaceFactoryInterface)
   {
      ImageCache jtemp1;
      jinit_JObject_0();
      jfields_LazyImageRotationAnimationFactory();
      {
        this.layoutIndex = layoutIndex;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        jtemp1 = ImageCacheFactory_getInstance();
        jtemp1.hasAnyLazyAnimationFactories = true;
        if (this.animationInterfaceFactoryInterface.animationBehaviorFactory == AnimationBehaviorFactory_getInstance()) {
            ForcedLogUtil_log(JR_lit("Using default AnimationBehaviorFactory with IndexedAnimationFactory"), this);
        }
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      Image jtemp2;
        jtemp2 = this.animationInterfaceFactoryInterface.getImage();
        if (jtemp2.isReady()) {
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties);
            return this.animationInterfaceFactoryInterface.getInstance1(instanceId);
        } else {
            return (LazyImageRotationAnimation { }).jinit_LazyImageRotationAnimation_5(this.layoutIndex, instanceId, this.scaleProperties, this.animationInterfaceFactoryInterface, this.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance());
        }
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
        this.scaleProperties = scaleProperties;
   }
};


void LazyImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


