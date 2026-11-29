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
import "CacheableInterfaceFactoryInterface"
import "ImageArrayRotationAnimationCacheable"
import "AnimationBehavior"
import "CacheableInterface"

public class ImageArrayRotationAnimationCacheableInterfaceFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   ImageArrayRotationAnimationCacheableInterfaceFactory jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance1(JObject key)
   {
        return (ImageArrayRotationAnimationCacheable { }).jinit_ImageArrayRotationAnimationCacheable_2(key, AnimationBehavior_getInstance());
   }
};


void ImageArrayRotationAnimationCacheableInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


