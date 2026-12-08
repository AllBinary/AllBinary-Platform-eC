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
// package org.allbinary.media.image.comparison
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BufferedImageCacheable"
import "BufferedImage"
import "BufferedImageInfoFactory"
import "BufferedImageInfo"
import "BufferedImagePoolSingleton"
import "PoolInterface"
import "BasicArrayList"
import "PixelDelta"
import "ImageComparisonResult"

public class ChangedPixelsUtil : JObject
{
public:
   ChangedPixelsUtil jinit_ChangedPixelsUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int ChangedPixelsUtil_START_X = 0;
int ChangedPixelsUtil_START_Y = 0;
int ChangedPixelsUtil_OFFSET = 0;
int ChangedPixelsUtil_SCAN_SIZE = 0;
int * ChangedPixelsUtil_CLEAR_INT_ARRAY;

void ChangedPixelsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ChangedPixelsUtil_CLEAR_INT_ARRAY = ((int *) JR_newArray(sizeof(int), 1800 * 1600));
}

BufferedImageCacheable * ChangedPixelsUtil_generateBufferedImageChacheables(ImageComparisonResult imageComparisonInfo)
{
      BufferedImage jtemp1;
      BufferedImageCacheable jtemp2;
      BufferedImage jtemp3;
      BufferedImageCacheable jtemp4;
      GPoint jtemp5;
      GPoint jtemp6;
      ColorDelta jtemp7;
      BufferedImage jtemp8;
      BufferedImageCacheable jtemp9;
      GPoint jtemp10;
      GPoint jtemp11;
      ColorDelta jtemp12;
        BufferedImageCacheable * bufferedImageCacheables;
        BufferedImage originalBufferedImage;
        BufferedImageInfo bufferedImageInfo;
        JObject poolInterface;
        BasicArrayList vector;
        int size;
        bufferedImageCacheables = null;
        originalBufferedImage = imageComparisonInfo.getBufferedImages()[0];
        bufferedImageCacheables = ((BufferedImageCacheable *) JR_newArray(sizeof(BufferedImageCacheable), 2));
        bufferedImageInfo = BufferedImageInfoFactory_getInstance3(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType());
        poolInterface = BufferedImagePoolSingleton_getInstance();
        { int index; for (index = 0; index < JR_len(bufferedImageCacheables); index++) {
            BufferedImageCacheable bufferedImageCacheable;
            bufferedImageCacheable = ((BufferedImageCacheable)(((JObject)((void * (*)(void *, void *))JR_method(poolInterface, "remove"))(poolInterface, bufferedImageInfo))));
            bufferedImageCacheables[index] = bufferedImageCacheable;
            jtemp2 = bufferedImageCacheables[index];
            jtemp1 = jtemp2.getBufferedImage();
            jtemp1.setRGB(ChangedPixelsUtil_START_X, ChangedPixelsUtil_START_Y, bufferedImageInfo.getWidth(), bufferedImageInfo.getHeight(), (void *)((ChangedPixelsUtil_jclinit(), ChangedPixelsUtil_CLEAR_INT_ARRAY)), ChangedPixelsUtil_OFFSET, ChangedPixelsUtil_SCAN_SIZE);
        } }
        vector = imageComparisonInfo.getNonMatchingPixelVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            PixelDelta pixelDelta;
            pixelDelta = ((PixelDelta)(vector.get_(index)));
            if (pixelDelta.getColorDelta() == null) {
                JR_print(JR_ofString(JR_lit("ColorDelta")));
                JR_exit(0);
            }
            jtemp5 = pixelDelta.getPoint();
            jtemp6 = pixelDelta.getPoint();
            jtemp7 = pixelDelta.getColorDelta();
            jtemp4 = bufferedImageCacheables[0];
            jtemp3 = jtemp4.getBufferedImage();
            jtemp3.setRGB(jtemp5.getX(), jtemp6.getY(), jtemp7.getRgb1());
            jtemp10 = pixelDelta.getPoint();
            jtemp11 = pixelDelta.getPoint();
            jtemp12 = pixelDelta.getColorDelta();
            jtemp9 = bufferedImageCacheables[1];
            jtemp8 = jtemp9.getBufferedImage();
            jtemp8.setRGB(jtemp10.getX(), jtemp11.getY(), jtemp12.getRgb2());
        } }
        return bufferedImageCacheables;
}


