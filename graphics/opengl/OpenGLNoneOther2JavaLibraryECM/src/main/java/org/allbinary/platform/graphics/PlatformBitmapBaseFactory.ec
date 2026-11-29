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
// package org.allbinary.platform.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlatformBitmapBase"
import "Image"

public class PlatformBitmapBaseFactory : JObject
{
public:

   PlatformBitmapBaseFactory jinit_PlatformBitmapBaseFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual PlatformBitmapBase createBitmap(Image image)
   {
        return (PlatformBitmapBase_jclinit(), PlatformBitmapBase_NULL_PLATFORM_BITMAP_BASE);
   }
};

PlatformBitmapBaseFactory PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORY;

void PlatformBitmapBaseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORY = (PlatformBitmapBaseFactory { }).jinit_PlatformBitmapBaseFactory_0();
}


