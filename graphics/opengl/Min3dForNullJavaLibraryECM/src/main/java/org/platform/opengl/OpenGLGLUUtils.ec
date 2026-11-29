// Generated Code Do Not Modify
// package org.platform.opengl
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ByteBuffer"
import "OpenGLBitmap"
import "GL10"
import "OpenGLESImage"

public class OpenGLGLUUtils : JObject
{
public:

   OpenGLGLUUtils jinit_OpenGLGLUUtils_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ByteBuffer makeByteBuffer(OpenGLBitmap bmp, bool flip)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void texImage2D_8_GL10StringintintbooleanOpenGLESImageintboolean(JObject gl, JString glVersion, int target, int level, bool generateMipMap, OpenGLESImage openGLESImage, int border, bool flip)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void texImage2D_8_GL10StringintintbooleanOpenGLBitmapintboolean(JObject gl, JString glVersion, int target, int level, bool generateMipMap, OpenGLBitmap bitmap, int border, bool flip)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

OpenGLGLUUtils OpenGLGLUUtils_instance;

void OpenGLGLUUtils_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLGLUUtils_instance = (OpenGLGLUUtils { }).jinit_OpenGLGLUUtils_0();
}

OpenGLGLUUtils OpenGLGLUUtils_getInstance()
{
        return (OpenGLGLUUtils_jclinit(), OpenGLGLUUtils_instance);
}


