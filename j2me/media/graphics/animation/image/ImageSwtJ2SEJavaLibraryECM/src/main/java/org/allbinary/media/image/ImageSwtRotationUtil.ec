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
import "LogUtil"
import "CommonStrings"
import "ImageUtil"
import "GameFeatureFactory"
import "Features"
import "EclipseImage"
import "GC"
import "EclipseImageData"
import "SWT"

public class ImageSwtRotationUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageUtil imageUtil;
   GameFeatureFactory gameFeatureFactory;
   Features features;
   JString NO_COPY;

   void jfields_ImageSwtRotationUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageUtil = ImageUtil_getInstance();
    this.gameFeatureFactory = GameFeatureFactory_getInstance();
    this.features = Features_getInstance();
    this.NO_COPY = JR_lit("SWT should not copy images after initial loading as the alpha is not honored");
   }
   ImageSwtRotationUtil jinit_ImageSwtRotationUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageSwtRotationUtil();
      {
      }
      return this;
   }
   virtual EclipseImage getRotatedImage(EclipseImage bufferedImage, int totalAngle)
   {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
   }
   EclipseImage getRotatedImage2(EclipseImage bufferedImage, EclipseImage newBufferedImage, GC gc, float angle)
   {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
   }
   virtual EclipseImage rotateImage(EclipseImage originalSwtImage, EclipseImage newSwtImage, GC gc, int totalAngle)
   {
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle);
   }
   virtual EclipseImage getRotatedImageSWT(EclipseImage bufferedImage, EclipseImage newSwtImage, GC gc, int totalAngle)
   {
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle);
   }
   virtual EclipseImage * getRotatedImages(EclipseImage bufferedImage, int numberOfFrames, int totalAngle)
   {
        EclipseImage * bufferedImageArray;
        int angle;
        int size;
        bufferedImageArray = ((EclipseImage *) JR_newArray(sizeof(EclipseImage), numberOfFrames));
        angle = 0;
        size = JR_len(bufferedImageArray);
        { int index; for (index = 0; index < size; index++) {
            angle = (totalAngle / size) * index;
            bufferedImageArray[JR_index((void *)(bufferedImageArray), index)] = this.getRotatedImage(bufferedImage, angle);
        } }
        return bufferedImageArray;
   }
   virtual EclipseImage createSpriteImage(EclipseImage * bufferedImageArray)
   {
      EclipseRectangle jtemp1;
      EclipseRectangle jtemp2;
        int columns;
        int rows;
        int size;
        EclipseImage firstBufferedImage;
        EclipseImageData imageData;
        EclipseImage bufferedImage;
        GC gc;
        int columnIndex;
        int rowIndex;
        EclipseImage nextBufferedImage;
        columns = 9;
        rows = 0;
        size = JR_len(bufferedImageArray);
        if (size < columns) {
            columns = size;
        }
        rows = (size / columns);
        if (size % columns != 0) {
            rows++;
        }
        firstBufferedImage = bufferedImageArray[JR_index((void *)(bufferedImageArray), 0)];
        imageData = firstBufferedImage.getImageData();
        bufferedImage = this.imageUtil.create(imageData.width * columns, imageData.height * rows);
        gc = (GC { }).jinit_GC_1(bufferedImage);
        gc.setAntialias((SWT_jclinit(), SWT_ON));
        gc.setInterpolation((SWT_jclinit(), SWT_HIGH));
        columnIndex = 0;
        rowIndex = 0;
        nextBufferedImage = null;
        { int index; for (index = 0; index < size; index++) {
            if (index / 9 != 0 && index % 9 == 0) {
                rowIndex++;
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[JR_index((void *)(bufferedImageArray), index)];
            imageData = nextBufferedImage.getImageData();
            jtemp1 = bufferedImage.getBounds();
            jtemp2 = bufferedImage.getBounds();
            gc.drawImage_9(bufferedImage, 0, 0, jtemp1.width, jtemp2.height, imageData.width * columnIndex, imageData.height * rowIndex, imageData.width, imageData.height);
            columnIndex++;
        } }
        gc.dispose();
        return bufferedImage;
   }
};

ImageSwtRotationUtil ImageSwtRotationUtil_instance;

void ImageSwtRotationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageSwtRotationUtil_instance = (ImageSwtRotationUtil { }).jinit_ImageSwtRotationUtil_0();
}

ImageSwtRotationUtil ImageSwtRotationUtil_getInstance()
{
        return (ImageSwtRotationUtil_jclinit(), ImageSwtRotationUtil_instance);
}


