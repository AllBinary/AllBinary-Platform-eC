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
import "SingletonAnimationInterfaceFactory"
import "ImageAnimation"
import "AnimationFrameToImageUtil"
import "AnimationBehavior"
import "Animation"

public class ImageAnimationSingletonInterfaceFactory : SingletonAnimationInterfaceFactory
{
public:
   ImageAnimationSingletonInterfaceFactory jinit_ImageAnimationSingletonInterfaceFactory_3(Animation animationInterface, int width, int height)
   {
      AnimationFrameToImageUtil jtemp1;
      {
        jtemp1 = AnimationFrameToImageUtil_getInstance();
        jinit_SingletonAnimationInterfaceFactory_1((ImageAnimation { }).jinit_ImageAnimation_2(jtemp1.getInstanceWH(width, height, animationInterface), AnimationBehavior_getInstance()));
      }
      return this;
   }
};


void ImageAnimationSingletonInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


