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
// package org.allbinary.platform.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "GL10"
import "Image"

public class PlatformTextureBaseFactory : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_PlatformTextureBaseFactory()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   PlatformTextureBaseFactory jinit_PlatformTextureBaseFactory_0()
   {
      jinit_JObject_0();
      jfields_PlatformTextureBaseFactory();
      return this;
   }
   virtual void load(JObject gl, int target, int level, Image image, int border, bool flip)
   {
   }
};

PlatformTextureBaseFactory PlatformTextureBaseFactory_NULL_PLATFORM_TEXTURE_BASE_FACTORY;

void PlatformTextureBaseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlatformTextureBaseFactory_NULL_PLATFORM_TEXTURE_BASE_FACTORY = (PlatformTextureBaseFactory { }).jinit_PlatformTextureBaseFactory_0();
}


