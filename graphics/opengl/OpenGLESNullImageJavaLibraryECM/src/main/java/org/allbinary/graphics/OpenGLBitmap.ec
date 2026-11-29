// Generated Code Do Not Modify
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlatformBitmapBase"

public class OpenGLBitmap : PlatformBitmapBase
{
public:
   JObject bitmap;
   OpenGLBitmap jinit_OpenGLBitmap_1(JObject bitmap)
   {
      jinit_PlatformBitmapBase_0();
      {
        this.bitmap = bitmap;
      }
      return this;
   }
   virtual void getPixels(int * pixels, int offset, int stride, int x, int y, int width, int height)
   {
   }
   virtual void setPixels(int * pixels, int offset, int stride, int x, int y, int width, int height)
   {
   }
   virtual void recycle()
   {
   }
};


void OpenGLBitmap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


