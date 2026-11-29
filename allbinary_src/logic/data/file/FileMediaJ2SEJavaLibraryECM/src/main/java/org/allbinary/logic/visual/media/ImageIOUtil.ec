// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageIO"
import "AbFileNativeUtil"
import "BufferedImage"
import "AbFile"
import "RenderedImage"

public class ImageIOUtil : JObject
{
public:

   ImageIOUtil jinit_ImageIOUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void ImageIOUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BufferedImage ImageIOUtil_read(AbFile file)
{
        return ImageIO_read(AbFileNativeUtil_get_(file));
}

bool ImageIOUtil_write(RenderedImage renderedImage, JString name, AbFile file)
{
        return ImageIO_write(renderedImage, name, AbFileNativeUtil_get_(file));
}


