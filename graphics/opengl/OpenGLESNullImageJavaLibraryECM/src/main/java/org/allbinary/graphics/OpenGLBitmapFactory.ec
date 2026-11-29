// Generated Code Do Not Modify
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlatformBitmapBaseFactory"
import "OpenGLBitmapConfig"
import "NullUtil"
import "OpenGLBitmap"
import "InputStream"
import "IOException"
import "PlatformBitmapBase"
import "Image"

public class OpenGLBitmapFactory : PlatformBitmapBaseFactory
{
public:
   OpenGLBitmapConfig ARGB_8888;

   void jfields_OpenGLBitmapFactory()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.ARGB_8888 = (OpenGLBitmapConfig { }).jinit_OpenGLBitmapConfig_1_Object(jtemp1.NULL_OBJECT);
   }

   OpenGLBitmapFactory jinit_OpenGLBitmapFactory_0()
   {
      jinit_PlatformBitmapBaseFactory_0();
      jfields_OpenGLBitmapFactory();
      return this;
   }
   virtual OpenGLBitmap createBitmap_3(int width, int height, OpenGLBitmapConfig config)
   {
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        return (OpenGLBitmap { }).jinit_OpenGLBitmap_1(jtemp2.NULL_OBJECT);
   }
   virtual OpenGLBitmap decodeStream(InputStream inputStream)
   {
      NullUtil jtemp3;
        jtemp3 = NullUtil_getInstance();
        return (OpenGLBitmap { }).jinit_OpenGLBitmap_1(jtemp3.NULL_OBJECT);
   }
   virtual PlatformBitmapBase createBitmap(Image image)
   {
      NullUtil jtemp4;
        jtemp4 = NullUtil_getInstance();
        return (OpenGLBitmap { }).jinit_OpenGLBitmap_1(jtemp4.NULL_OBJECT);
   }
};

OpenGLBitmapFactory OpenGLBitmapFactory_instance;

void OpenGLBitmapFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLBitmapFactory_instance = (OpenGLBitmapFactory { }).jinit_OpenGLBitmapFactory_0();
}

OpenGLBitmapFactory OpenGLBitmapFactory_getInstance()
{
        return (OpenGLBitmapFactory_jclinit(), OpenGLBitmapFactory_instance);
}


