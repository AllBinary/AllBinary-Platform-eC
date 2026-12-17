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
import "ImageCopyUtil"

public class ImageJ2MEScaleUtil : JObject
{
public:
   ImageJ2MEScaleUtil jinit_ImageJ2MEScaleUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Image * scaleArray(Image * images, int width, int height)
   {
        Image * scaledImages;
        scaledImages = ((Image *) JR_newArray(sizeof(Image), JR_len(images)));
        
        { int index; for (index = JR_len(images); --index >= 0; ) {
            scaledImages[JR_index((void *)(scaledImages), index)] = this.scale(images[JR_index((void *)(images), index)], width, height);
        } }
        return scaledImages;
   }
   virtual Image scale(Image image, int width, int height)
   {
      ImageCopyUtil jtemp2;
        Image scaledImage;
        jtemp2 = ImageCopyUtil_getInstance();
        scaledImage = jtemp2.createImageWH(image, width, height, true);
        return scaledImage;
   }
};

ImageJ2MEScaleUtil ImageJ2MEScaleUtil_instance;

void ImageJ2MEScaleUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageJ2MEScaleUtil_instance = (ImageJ2MEScaleUtil { }).jinit_ImageJ2MEScaleUtil_0();
}

ImageJ2MEScaleUtil ImageJ2MEScaleUtil_getInstance()
{
        return (ImageJ2MEScaleUtil_jclinit(), ImageJ2MEScaleUtil_instance);
}


