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
      int jtemp1;
        Image * scaledImages;
        scaledImages = ((Image *) JR_newArray(sizeof(Image), JR_len(images)));
        index--; jtemp1 = index;
        { int index; for (index = JR_len(images); jtemp1 >= 0; ) {
            scaledImages[index] = this.scale(images[index], width, height);
        } }
        return scaledImages;
   }
   virtual Image scale(Image image, int width, int height)
   {
      int jtemp2;
      int jtemp3;
      int jtemp4;
        int sourceWidth;
        int sourceHeight;
        int * originalData;
        int * scaledData;
        int heightRatioFactor;
        int widthRatioFactor;
        int scaledIndex;
        int dx;
        int dy;
        Image scaledImage;
        sourceWidth = image.getWidth();
        sourceHeight = image.getHeight();
        originalData = ((int *) JR_newArray(sizeof(int), image.getWidth() * image.getHeight()));
        image.getRGB(originalData, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        scaledData = ((int *) JR_newArray(sizeof(int), width * height));
        heightRatioFactor = (8 * sourceHeight) / height;
        widthRatioFactor = (8 * sourceWidth) / width;
        scaledIndex = JR_len(scaledData) - 1;
        dx = 0;
        dy = 0;
        index--; jtemp4 = index;
        { int index; for (index = height; jtemp4 >= 0; ) {
            dy = (index * heightRatioFactor) >> 3;
            index2--; jtemp3 = index2;
            { int index2; for (index2 = width; jtemp3 >= 0; ) {
                dx = (index2 * widthRatioFactor) >> 3;
                jtemp2 = scaledIndex; scaledIndex--;
                scaledData[jtemp2] = originalData[(sourceWidth * dy) + dx];
            } }
        } }
        scaledImage = Image_createRGBImage(scaledData, width, height, true);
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


