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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterfaceFactoryInterface"
import "ColorCacheable"
import "CacheableInterface"

public class ColorCacheableFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   ColorCacheableFactory jinit_ColorCacheableFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance1(JObject key)
   {
        return (ColorCacheable { }).jinit_ColorCacheable_1(key);
   }
};


void ColorCacheableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


