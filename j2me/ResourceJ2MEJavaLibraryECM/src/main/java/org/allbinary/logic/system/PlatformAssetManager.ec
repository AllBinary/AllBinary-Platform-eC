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
// package org.allbinary.logic.system
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ResourceUtil"
import "InputStream"

public class PlatformAssetManager : JObject
{
public:

   PlatformAssetManager jinit_PlatformAssetManager_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual InputStream getResourceAsStream(JString resource)
   {
        ResourceUtil resourceUtil;
        InputStream inputStream;
        resourceUtil = ResourceUtil_getInstance();
        inputStream = resourceUtil.getResourceAsStream(resource);
        return inputStream;
   }
};

PlatformAssetManager PlatformAssetManager_instance;

void PlatformAssetManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlatformAssetManager_instance = (PlatformAssetManager { }).jinit_PlatformAssetManager_0();
}

PlatformAssetManager PlatformAssetManager_getInstance()
{
        return (PlatformAssetManager_jclinit(), PlatformAssetManager_instance);
}


