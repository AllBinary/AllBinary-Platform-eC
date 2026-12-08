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
import "Image"
import "SwtImmutableImage"
import "SwtMutableImage"
import "DisposalUtil"

public class OpenGLBitmap : PlatformBitmapBase
{
public:
   Image image;
   OpenGLBitmap jinit_OpenGLBitmap_1(JObject bitmap)
   {
      jinit_PlatformBitmapBase_0();
      {
        this.image = ((Image)(bitmap));
      }
      return this;
   }
   virtual Image getImage()
   {
        return this.image;
   }
   virtual int getDepth()
   {
        if (this.image.isMutable()) {
            SwtMutableImage mutableImage;
            mutableImage = ((SwtMutableImage)(this.image));
            return mutableImage.getDepth();
        } else {
            SwtImmutableImage immutableImage;
            immutableImage = ((SwtImmutableImage)(this.image));
            return immutableImage.getDepth();
        }
   }
   virtual void getPixels(int * pixels, int offset, int stride, int x, int y, int width, int height)
   {
        if (this.image.isMutable()) {
            SwtMutableImage mutableImage;
            mutableImage = ((SwtMutableImage)(this.image));
            mutableImage.getRGB((void *)(pixels), offset, stride, x, y, width, height);
        } else {
            SwtImmutableImage immutableImage;
            immutableImage = ((SwtImmutableImage)(this.image));
            immutableImage.getRGB((void *)(pixels), offset, stride, x, y, width, height);
        }
   }
   virtual void setPixels(int * pixels, int offset, int stride, int x, int y, int width, int height)
   {
        this.image.setRGB2((void *)(pixels), offset, height, x, y, width, height);
   }
   virtual int getWidth()
   {
        return this.image.getWidth();
   }
   virtual int getHeight()
   {
        return this.image.getHeight();
   }
   virtual void recycle()
   {
      DisposalUtil jtemp1;
        jtemp1 = DisposalUtil_getInstance();
        jtemp1.disposeImage(this.image);
   }
};


void OpenGLBitmap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


