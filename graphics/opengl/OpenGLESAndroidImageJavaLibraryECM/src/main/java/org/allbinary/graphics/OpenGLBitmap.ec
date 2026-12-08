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
import "Bitmap"

public class OpenGLBitmap : PlatformBitmapBase
{
public:
   Bitmap bitmap;
   OpenGLBitmap jinit_OpenGLBitmap_1(JObject bitmap)
   {
      jinit_PlatformBitmapBase_0();
      {
        this.bitmap = ((Bitmap)(bitmap));
      }
      return this;
   }
   virtual void getPixels(int * pixels, int offset, int stride, int x, int y, int width, int height)
   {
        this.bitmap.getPixels((void *)(pixels), offset, stride, x, y, width, height);
   }
   virtual void setPixels(int * pixels, int offset, int stride, int x, int y, int width, int height)
   {
        this.bitmap.setPixels((void *)(pixels), offset, stride, x, y, width, height);
   }
   virtual int getWidth()
   {
        return this.bitmap.getWidth();
   }
   virtual int getHeight()
   {
        return this.bitmap.getHeight();
   }
   virtual void recycle()
   {
        this.bitmap.recycle();
   }
};


void OpenGLBitmap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


