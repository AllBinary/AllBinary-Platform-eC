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
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"

public class OpenGLVUtilBase : JObject
{
public:

   OpenGLVUtilBase jinit_OpenGLVUtilBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void glTexEnvix(JObject gl, int target, int pname, int param)
   {
   }
   virtual void glTexParameterix(JObject gl, int target, int pname, int param)
   {
   }
   virtual void glGenerateMipmap(JObject gl, int textureId, int target, bool generateMipMap)
   {
   }
};


void OpenGLVUtilBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


