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
import "ImageCreationUtil"
import "Anchor"
import "GameFeatureFactory"
import "Features"
import "Image"
import "Graphics"

public class ImageCopyUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageCreationUtil imageCreationUtil;
   int anchor;
   GameFeatureFactory gameFeatureFactory;
   Features features;
   JString NO_COPY;

   void jfields_ImageCopyUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageCreationUtil = ImageCreationUtil_getInstance();
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    this.gameFeatureFactory = GameFeatureFactory_getInstance();
    this.features = Features_getInstance();
    this.NO_COPY = JR_lit("J2ME does not need to copy images after initial loading");
   }
   ImageCopyUtil jinit_ImageCopyUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageCopyUtil();
      {
      }
      return this;
   }
   virtual Image createImageForRotation(Image originalImage)
   {
        return this.createImage(originalImage);
   }
   virtual Image createImage(Image originalImage)
   {
      Graphics jtemp1;
        Image image;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.put(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR, (Exception { }).jinit_Exception_0());
            return originalImage;
        }
        image = this.imageCreationUtil.createImageWH(originalImage.getWidth_0(), originalImage.getHeight_0());
        if (image.isMutable_0()) {
            jtemp1 = image.getGraphics_0();
            jtemp1.drawImage_4_Imageintintint(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
   }
   virtual Image createImageScale(Image originalImage, float canvasScale, bool resize)
   {
        int newWidth;
        int newHeight;
        Image image;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.put(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR, (Exception { }).jinit_Exception_0());
            return originalImage;
        }
        newWidth = ((int) (((float) originalImage.getWidth_0()) * canvasScale));
        newHeight = ((int) (((float) originalImage.getHeight_0()) * canvasScale));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        image = this.imageCreationUtil.createImageWH(newWidth, newHeight);
        if (image.isMutable_0()) {
            int halfWidthDelta;
            int halfHeightDelta;
            Graphics graphics;
            halfWidthDelta = (newWidth - originalImage.getWidth_0()) / 2;
            halfHeightDelta = (newHeight - originalImage.getHeight_0()) / 2;
            graphics = image.getGraphics_0();
            graphics.drawImage_4_Imageintintint(originalImage, halfWidthDelta, halfHeightDelta, this.anchor);
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
   }
};

ImageCopyUtil ImageCopyUtil_instance;

void ImageCopyUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageCopyUtil_instance = (ImageCopyUtil { }).jinit_ImageCopyUtil_0();
}

ImageCopyUtil ImageCopyUtil_getInstance()
{
        return (ImageCopyUtil_jclinit(), ImageCopyUtil_instance);
}


