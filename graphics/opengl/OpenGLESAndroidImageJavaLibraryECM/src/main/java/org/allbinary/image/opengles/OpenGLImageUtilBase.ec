/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "OpenGLBitmap"
import "BasicColor"
import "IOException"
import "InputStream"

public class OpenGLImageUtilBase : JObject
{
public:

   OpenGLImageUtilBase jinit_OpenGLImageUtilBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual OpenGLBitmap paint_3(OpenGLBitmap alphaBitmap, OpenGLBitmap originalBitmap, int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual OpenGLBitmap paint_4(OpenGLBitmap colorBitmap, OpenGLBitmap originalBitmap, int alpha, BasicColor basicColor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual OpenGLBitmap createImage(JString name)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual OpenGLBitmap createImageFromInputStream(InputStream inputStream)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void OpenGLImageUtilBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


