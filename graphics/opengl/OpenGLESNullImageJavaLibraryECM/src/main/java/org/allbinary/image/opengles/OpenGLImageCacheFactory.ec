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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageCache"

//OpenGLESNullImageJavaLibrary
public class OpenGLImageCacheFactory : JObject
{
public:

   OpenGLImageCacheFactory jinit_OpenGLImageCacheFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ImageCache OpenGLImageCacheFactory_IMAGE_CACHE;

void OpenGLImageCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLImageCacheFactory_IMAGE_CACHE = (ImageCache_jclinit(), ImageCache_NULL_IMAGE_CACHE);
}

ImageCache OpenGLImageCacheFactory_getInstance()
{
        return (OpenGLImageCacheFactory_jclinit(), OpenGLImageCacheFactory_IMAGE_CACHE);
}

void OpenGLImageCacheFactory_init()
{
        if ((OpenGLImageCacheFactory_jclinit(), OpenGLImageCacheFactory_IMAGE_CACHE) == null) {
        }
}


