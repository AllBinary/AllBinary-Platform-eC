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
import "BasicArrayListResetablePool"
import "ImageArrayRotationAnimationCacheableInterfaceFactory"
import "PoolInterface"
import "CacheableInterfaceFactoryInterface"
import "CacheableInterface"
import "ImageArrayRotationAnimationInfo"
import "ImageArrayRotationAnimationCacheable"

public class ImageArrayRotationAnimationPool : BasicArrayListResetablePool
{
public:
   ImageArrayRotationAnimationPool jinit_ImageArrayRotationAnimationPool_1(JObject cacheableInterfaceFactoryInterface)
   {
      {
        jinit_BasicArrayListResetablePool_1(cacheableInterfaceFactoryInterface);
      }
      return this;
   }
   virtual JObject remove(JObject key)
   {
        JObject cacheableInterface;
        ImageArrayRotationAnimationInfo allBinaryImageRotationAnimationInfo;
        ImageArrayRotationAnimationCacheable imageArrayRotationAnimationCacheable;
        cacheableInterface = BasicArrayListResetablePool::remove(key);
        allBinaryImageRotationAnimationInfo = ((ImageArrayRotationAnimationInfo)(key));
        imageArrayRotationAnimationCacheable = (((ImageArrayRotationAnimationCacheable)(cacheableInterface)));
        imageArrayRotationAnimationCacheable.setImageArray((void *)(allBinaryImageRotationAnimationInfo.getImageArray()));
        return cacheableInterface;
   }
};

JObject ImageArrayRotationAnimationPool_IMAGE_ROTATION_ANIMATION_POOL;

void ImageArrayRotationAnimationPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageArrayRotationAnimationPool_IMAGE_ROTATION_ANIMATION_POOL = (ImageArrayRotationAnimationPool { }).jinit_ImageArrayRotationAnimationPool_1((ImageArrayRotationAnimationCacheableInterfaceFactory { }).jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0());
}

JObject ImageArrayRotationAnimationPool_getInstance()
{
        return (ImageArrayRotationAnimationPool_jclinit(), ImageArrayRotationAnimationPool_IMAGE_ROTATION_ANIMATION_POOL);
}


