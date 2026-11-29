/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "AllBinaryAndroidImageRotationAnimationFactory"
import "Image"
import "AnimationBehaviorFactory"

public class AllBinaryPlatformImageRotationAnimationFactory : AllBinaryAndroidImageRotationAnimationFactory
{
public:
   AllBinaryPlatformImageRotationAnimationFactory jinit_AllBinaryPlatformImageRotationAnimationFactory_6(Image image, int width, int height, short angleIncrement, AnimationBehaviorFactory animationBehaviorFactory, bool resizeCanvasForRotation)
   {
      {
        jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
      }
      return this;
   }
};


void AllBinaryPlatformImageRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


