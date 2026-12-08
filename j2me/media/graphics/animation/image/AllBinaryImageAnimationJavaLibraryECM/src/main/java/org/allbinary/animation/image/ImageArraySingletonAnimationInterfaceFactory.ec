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
import "ImageArrayAnimation"
import "AnimationBehavior"
import "Image"

public class ImageArraySingletonAnimationInterfaceFactory : SingletonAnimationInterfaceFactory
{
public:
   ImageArraySingletonAnimationInterfaceFactory jinit_ImageArraySingletonAnimationInterfaceFactory_1(Image * imageArray)
   {
      {
        jinit_SingletonAnimationInterfaceFactory_1((ImageArrayAnimation { }).jinit_ImageArrayAnimation_2((void *)(imageArray), AnimationBehavior_getInstance()));
      }
      return this;
   }
};


void ImageArraySingletonAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


