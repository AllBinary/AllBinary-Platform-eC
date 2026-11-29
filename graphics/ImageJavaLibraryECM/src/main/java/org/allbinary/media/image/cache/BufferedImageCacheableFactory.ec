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
// package org.allbinary.media.image.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterfaceFactoryInterface"
import "BufferedImageCacheable"
import "BufferedImageInfo"
import "CacheableInterface"

public class BufferedImageCacheableFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   BufferedImageCacheableFactory jinit_BufferedImageCacheableFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance1(JObject key)
   {
        return (BufferedImageCacheable { }).jinit_BufferedImageCacheable_1(((BufferedImageInfo)(key)));
   }
};


void BufferedImageCacheableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


