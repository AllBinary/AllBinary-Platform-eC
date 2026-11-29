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
import "Image"
import "BasicColor"

public class ImageModifierUtil : JObject
{
public:

   ImageModifierUtil jinit_ImageModifierUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
   }
   virtual void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
   }
   virtual void setAlpha(Image originalImage, Image image, int imageIndex, int alphaInt)
   {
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

ImageModifierUtil ImageModifierUtil_instance;

void ImageModifierUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageModifierUtil_instance = (ImageModifierUtil { }).jinit_ImageModifierUtil_0();
}

ImageModifierUtil ImageModifierUtil_getInstanceOrCreate()
{
        return (ImageModifierUtil_jclinit(), ImageModifierUtil_instance);
}


