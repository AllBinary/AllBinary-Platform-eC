/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Bitmap_Config"

public class OpenGLBitmapConfig : JObject
{
public:
   Bitmap_Config bitmapConfig;
   OpenGLBitmapConfig jinit_OpenGLBitmapConfig_1(Bitmap_Config bitmapConfig)
   {
      jinit_JObject_0();
      {
        this.bitmapConfig = bitmapConfig;
      }
      return this;
   }
};


void OpenGLBitmapConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


