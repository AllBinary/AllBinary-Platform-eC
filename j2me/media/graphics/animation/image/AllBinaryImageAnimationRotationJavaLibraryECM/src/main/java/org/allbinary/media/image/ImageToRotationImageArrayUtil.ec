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
import "ImageRotationUtil"
import "Image"

public class ImageToRotationImageArrayUtil : JObject
{
public:
   ImageToRotationImageArrayUtil jinit_ImageToRotationImageArrayUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Image * generate(Image image, int angleIncrement, int totalAngle)
   {
        ImageRotationUtil imageRotationUtil;
        int totalFrames;
        Image * imageArray;
        imageRotationUtil = ImageRotationUtil_getInstance();
        totalFrames = totalAngle / angleIncrement;
        imageArray = ((Image *) JR_newArray(sizeof(Image), totalFrames));
        imageArray[JR_index((void *)(imageArray), 0)] = image;
        { int index; for (index = 1; index < totalFrames; index++) {
            imageArray[JR_index((void *)(imageArray), index)] = imageRotationUtil.createRotatedImage(image, index * angleIncrement);
        } }
        return imageArray;
   }
};

ImageToRotationImageArrayUtil ImageToRotationImageArrayUtil_instance;

void ImageToRotationImageArrayUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageToRotationImageArrayUtil_instance = (ImageToRotationImageArrayUtil { }).jinit_ImageToRotationImageArrayUtil_0();
}

ImageToRotationImageArrayUtil ImageToRotationImageArrayUtil_getInstance()
{
        return (ImageToRotationImageArrayUtil_jclinit(), ImageToRotationImageArrayUtil_instance);
}


