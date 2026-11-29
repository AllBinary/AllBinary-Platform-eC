/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2023 AllBinary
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
import "ImageScaleUtil"
import "GameFeatureImageCacheFactory"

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
      ImageScaleUtil jtemp1;
        { int index; for (index = 0; index < JR_len(images); index++) {
            Image image;
            image = images[index];
            jtemp1 = ImageScaleUtil_getInstance();
            images[index] = jtemp1.createImage2(GameFeatureImageCacheFactory_getInstance(), image, ((float) width) / 2.0f, ((float) image.getWidth()), ((float) height), ((float) image.getHeight()), false);
        } }
        return images;
   }
   virtual Image scale(Image image, int width, int height)
   {
      ImageScaleUtil jtemp2;
        jtemp2 = ImageScaleUtil_getInstance();
        return jtemp2.createImage2(GameFeatureImageCacheFactory_getInstance(), image, ((float) width), ((float) image.getWidth()), ((float) height), ((float) image.getHeight()), false);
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


