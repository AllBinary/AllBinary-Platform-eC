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
import "Bitmap"
import "OpenGLBitmap"
import "BitmapFactory"
import "InputStream"
import "IOException"
import "AndroidImageInterface"
import "PlatformBitmapBase"
import "Image"

public class OpenGLBitmapFactory : PlatformBitmapBaseFactory
{
public:
   OpenGLBitmapConfig ARGB_8888;

   void jfields_OpenGLBitmapFactory()
   {
    this.ARGB_8888 = (OpenGLBitmapConfig { }).jinit_OpenGLBitmapConfig_1_Object(Bitmap_Config.ARGB_8888);
   }

   OpenGLBitmapFactory jinit_OpenGLBitmapFactory_0()
   {
      jinit_PlatformBitmapBaseFactory_0();
      jfields_OpenGLBitmapFactory();
      return this;
   }
   virtual OpenGLBitmap createBitmap_3(int width, int height, OpenGLBitmapConfig config)
   {
        return (OpenGLBitmap { }).jinit_OpenGLBitmap_1(Bitmap_createBitmap(width, height, config.bitmapConfig));
   }
   virtual OpenGLBitmap decodeStream(InputStream inputStream)
   {
        return (OpenGLBitmap { }).jinit_OpenGLBitmap_1(BitmapFactory_decodeStream(inputStream));
   }
   virtual PlatformBitmapBase createBitmap(Image image)
   {
        return (OpenGLBitmap { }).jinit_OpenGLBitmap_1(((Bitmap)((void * (*)(void *))JR_method((((JObject)(image))), "getBitmap"))((((JObject)(image))))));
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


