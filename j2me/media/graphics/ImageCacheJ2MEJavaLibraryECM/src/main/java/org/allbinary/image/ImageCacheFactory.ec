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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageCache"

public class ImageCacheFactory : JObject
{
public:

   ImageCacheFactory jinit_ImageCacheFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ImageCache ImageCacheFactory_IMAGE_CACHE;

void ImageCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageCacheFactory_IMAGE_CACHE = (ImageCache { }).jinit_ImageCache_0();
}

ImageCache ImageCacheFactory_getInstance()
{
        return (ImageCacheFactory_jclinit(), ImageCacheFactory_IMAGE_CACHE);
}

void ImageCacheFactory_init()
{
}


