/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
import "GameFeatureImageCacheFactory"
import "Image"

public class ImageCreationUtil : JObject
{
public:
   ImageCreationUtil jinit_ImageCreationUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Image createImageWH(int width, int height)
   {
      ImageCache jtemp1;
        Image image;
        
        jtemp1 = GameFeatureImageCacheFactory_getInstance();
        image = jtemp1.get_(JR_getClass(this).getName(), width, height);
        return image;
   }
   virtual Image createImage(int width, int height, float maxScaleX, float maxScaleY)
   {
      ImageCache jtemp3;
        Image image;
        
        jtemp3 = GameFeatureImageCacheFactory_getInstance();
        image = jtemp3.get_(JR_getClass(this).getName(), ((int) (((float) width) * maxScaleX)) + 1, ((int) (((float) height) * maxScaleY)) + 1);
        return image;
   }
};

ImageCreationUtil ImageCreationUtil_instance;

void ImageCreationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageCreationUtil_instance = (ImageCreationUtil { }).jinit_ImageCreationUtil_0();
}

ImageCreationUtil ImageCreationUtil_getInstance()
{
        return (ImageCreationUtil_jclinit(), ImageCreationUtil_instance);
}


