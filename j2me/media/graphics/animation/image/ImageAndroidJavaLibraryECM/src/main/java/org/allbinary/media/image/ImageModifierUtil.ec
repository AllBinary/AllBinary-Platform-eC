/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paint"
import "PorterDuffColorFilter"
import "PorterDuff"
import "Image"
import "BasicColor"

public class ImageModifierUtil : JObject
{
public:
   Paint paint;

   void jfields_ImageModifierUtil()
   {
    this.paint = (Paint { }).jinit_Paint_1(Paint_ANTI_ALIAS_FLAG);
   }

   ImageModifierUtil jinit_ImageModifierUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageModifierUtil();
      return this;
   }
   virtual void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
        this.paint.setColorFilter((PorterDuffColorFilter { }).jinit_PorterDuffColorFilter_2(basicColor.intValue(), PorterDuff_Mode.SRC_IN));
   }
   virtual void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
        this.paint.setColorFilter((PorterDuffColorFilter { }).jinit_PorterDuffColorFilter_2(basicColor.intValue(), PorterDuff_Mode.SRC_IN));
   }
   virtual void setAlpha(Image originalImage, Image image, int imageIndex, int alphaInt)
   {
        if (alphaInt != this.paint.getAlpha()) {
            this.paint.setAlpha(alphaInt);
        }
   }
   virtual Image * getImageArray(Image * originalImageArray)
   {
        return originalImageArray;
   }
   virtual void handleImage(Image * imageArray, int index, Image image)
   {
   }
   virtual void reset()
   {
   }
};


void ImageModifierUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ImageModifierUtil ImageModifierUtil_getInstanceOrCreate()
{
        return (ImageModifierUtil { }).jinit_ImageModifierUtil_0();
}


