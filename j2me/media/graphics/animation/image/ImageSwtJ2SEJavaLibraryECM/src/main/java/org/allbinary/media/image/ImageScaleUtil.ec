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
import "ImageCopyUtil"
import "GameFeatureFactory"
import "Features"
import "Image"
import "ImageCache"

public class ImageScaleUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageCopyUtil imageCopyUtil;
   GameFeatureFactory gameFeatureFactory;
   Features features;
   JString NO_COPY;

   void jfields_ImageScaleUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageCopyUtil = ImageCopyUtil_getInstance();
    this.gameFeatureFactory = GameFeatureFactory_getInstance();
    this.features = Features_getInstance();
    this.NO_COPY = JR_lit("SWT should not copy images after initial loading as the alpha is not honored");
   }
   ImageScaleUtil jinit_ImageScaleUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageScaleUtil();
      {
      }
      return this;
   }
   virtual Image createImage2(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached)
   {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
   }
   virtual Image createImage3(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached, bool mutable)
   {
        int width;
        int height;
        float scaleX;
        float scaleY;
        Image scaledImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        width = originalImage.getWidth_0();
        height = originalImage.getHeight_0();
        scaleX = scaleNominatorX / scaleDenominatorX;
        scaleY = scaleNominatorY / scaleDenominatorY;
        scaledImage = this.imageCopyUtil.createImageWH(originalImage, ((int) (scaleX * ((float) width))), ((int) (scaleY * ((float) height))), mutable);
        return scaledImage;
   }
   virtual void scale2(Image originalImage, Image * originalImageArray, Image * ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
   {
        this.scale(originalImage, (void *)(originalImageArray), (void *)(ximageToShowArray), unused, scaleX, scaleY, maxScaleX, maxScaleY, true);
   }
   virtual void scale(Image originalImage, Image * originalImageArray, Image * ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY, bool mutable)
   {
        int width;
        int height;
        Image scaledImage;
        width = originalImage.getWidth_0();
        height = originalImage.getHeight_0();
        scaledImage = this.imageCopyUtil.createImageWH(originalImage, ((int) (scaleX * ((float) width))), ((int) (scaleY * ((float) height))), mutable);
        originalImageArray[JR_index((void *)(originalImageArray), 0)] = scaledImage;
   }
};

ImageScaleUtil ImageScaleUtil_instance;

void ImageScaleUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageScaleUtil_instance = (ImageScaleUtil { }).jinit_ImageScaleUtil_0();
}

ImageScaleUtil ImageScaleUtil_getInstance()
{
        return (ImageScaleUtil_jclinit(), ImageScaleUtil_instance);
}


