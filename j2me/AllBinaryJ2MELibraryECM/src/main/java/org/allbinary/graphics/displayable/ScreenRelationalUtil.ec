// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"
import "DisplayInfoSingleton"

public class ScreenRelationalUtil : JObject
{
public:

   ScreenRelationalUtil jinit_ScreenRelationalUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual float getScaleImage(Image image)
   {
        return this.getScaleWH(image.getWidth_0(), image.getHeight_0());
   }
   virtual float getScaleWH(int aWidth, int aHeight)
   {
        return this.getScaleWHA(aWidth, aHeight, 20);
   }
   virtual float getScaleWHA(int aWidth, int aHeight, int add)
   {
        DisplayInfoSingleton displayInfoSingleton;
        int * last;
        float width;
        float height;
        float largestSize;
        float scale;
        displayInfoSingleton = DisplayInfoSingleton_getInstance();
        last = (void *)(displayInfoSingleton.getLast());
        width = ((float) last[JR_index((void *)(last), displayInfoSingleton.WIDTH)]);
        height = ((float) last[JR_index((void *)(last), displayInfoSingleton.HEIGHT)]);
        largestSize = width;
        if (largestSize < height) {
            largestSize = height;
        }
        scale = (largestSize) / ((float) aWidth);
        return scale;
   }
   virtual int getScaledHeight(int aWidth, int aHeight)
   {
        return ((int) (this.getScaleWH(aWidth, aHeight) * ((float) aHeight)));
   }
   virtual int getScaledHeightAdd(int aWidth, int aHeight, int add)
   {
        return ((int) (this.getScaleWHA(aWidth, aHeight, add) * ((float) aHeight)));
   }
};

ScreenRelationalUtil ScreenRelationalUtil_instance;

void ScreenRelationalUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScreenRelationalUtil_instance = (ScreenRelationalUtil { }).jinit_ScreenRelationalUtil_0();
}

ScreenRelationalUtil ScreenRelationalUtil_getInstance()
{
        return (ScreenRelationalUtil_jclinit(), ScreenRelationalUtil_instance);
}


