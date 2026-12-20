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
import "GameFeatureFactory"
import "Features"
import "OpenGLFeatureFactory"
import "OpenGLUtil"
import "OpenGLESImageExclusionUtil"
import "Image"
import "SwtOpenGLESImageBridge"
import "OpenGLESImage"
import "SwtImmutableImage"
import "SwtMutableImage"
import "SwtDeviceComponent"
import "PostLoadSwtImmutableImageProcessor"
import "EclipseImageData"
import "PostLoadSwtMutableImageProcessor"
import "DisplayInfoSingleton"
import "OpenGLESImageProperties"
import "OpenGLESDeviceImageTranslate"
import "EclipseImage"

public class ImageCopyUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GameFeatureFactory gameFeatureFactory;
   Features features;
   OpenGLFeatureFactory openGLFeatureFactory;
   OpenGLUtil openGLUtil;
   OpenGLESImageExclusionUtil openGLESImageExclusionUtil;
   JString NO_COPY;
   JString UNABLE;
   JString INFORMATION;
   JString LEADERBOARD;

   void jfields_ImageCopyUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.gameFeatureFactory = GameFeatureFactory_getInstance();
    this.features = Features_getInstance();
    this.openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
    this.openGLUtil = OpenGLUtil_getInstance();
    this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil_getInstance();
    this.NO_COPY = JR_lit("SWT should not copy images after initial loading as the alpha is not honored");
    this.UNABLE = JR_lit("Unable to scale image without dimensions");
    this.INFORMATION = JR_lit("about_");
    this.LEADERBOARD = JR_lit("leaderboard");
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
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            Image image;
            image = originalImage;
            image = SwtOpenGLESImageBridge_addImage(this.openGLUtil, image);
            return image;
        } else {
            return this.createImage(originalImage);
        }
   }
   virtual Image createImage(Image originalImage)
   {
        Image originalImage2;
        Image image;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        originalImage2 = originalImage;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (originalImage.getType_0() >= (OpenGLESImage_jclinit(), OpenGLESImage_TYPE)) {
                OpenGLESImage openGLESImage;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge_getBitmapImage(openGLESImage);
            }
        }
        image = null;
        if (originalImage2.isMutable_0()) {
            SwtMutableImage originalMutableImage;
            originalMutableImage = ((SwtMutableImage)(originalImage2));
            image = (SwtMutableImage { }).jinit_SwtMutableImage_1(SwtDeviceComponent_createImage_1_EclipseImage(originalMutableImage.image.getImageData()));
        } else {
            SwtImmutableImage originalImmutableImage;
            originalImmutableImage = ((SwtImmutableImage)(originalImage2));
            image = (SwtMutableImage { }).jinit_SwtMutableImage_1(SwtDeviceComponent_createImage_1_EclipseImage(originalImmutableImage.image.getImageData()));
        }
        image = SwtOpenGLESImageBridge_addImage(this.openGLUtil, image);
        return image;
   }
   virtual Image createImageWH(Image originalImage, int width, int height, bool mutable)
   {
        Image originalImage2;
        Image image;
        originalImage2 = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (SwtOpenGLESImageBridge_isCustomScaling(this.openGLESImageExclusionUtil, originalImage)) {
                return this.createImage2(originalImage, width, height, mutable);
            }
            if (originalImage.getType_0() >= (OpenGLESImage_jclinit(), OpenGLESImage_TYPE)) {
                OpenGLESImage openGLESImage;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge_getBitmapImage(openGLESImage);
            }
        }
        image = null;
        if (originalImage2.isMutable_0() && mutable) {
            SwtMutableImage originalMutableImage;
            originalMutableImage = ((SwtMutableImage)(originalImage2));
            if (originalMutableImage.getImage_0() != null) {
                EclipseImageData imageData2;
                EclipseImageData imageData;
                imageData2 = originalMutableImage.image.getImageData();
                imageData = imageData2.scaledTo(width, height);
                image = (SwtMutableImage { }).jinit_SwtMutableImage_1(SwtDeviceComponent_createImage_1_EclipseImageData(imageData));
            } else {
                image = (SwtMutableImage { }).jinit_SwtMutableImage_2(originalMutableImage.getName_0(), (PostLoadSwtMutableImageProcessor { }).jinit_PostLoadSwtMutableImageProcessor_1(originalMutableImage));
            }
        } else {
            SwtImmutableImage originalImmutableImage;
            originalImmutableImage = ((SwtImmutableImage)(originalImage2));
            if (originalImmutableImage.getImage_0() != null) {
                EclipseImageData imageData2;
                imageData2 = originalImmutableImage.image.getImageData();
                if (width > 0 && height > 0) {
                    EclipseImageData imageData;
                    imageData = imageData2.scaledTo(width, height);
                    image = (SwtImmutableImage { }).jinit_SwtImmutableImage_2(originalImage.getName_0(), SwtDeviceComponent_createImage_1_EclipseImageData(imageData));
                } else {
                    this.logUtil.putF(this.UNABLE, this, this.commonStrings.CONSTRUCTOR);
                    image = (SwtImmutableImage { }).jinit_SwtImmutableImage_2(originalImmutableImage.getName_0(), (PostLoadSwtImmutableImageProcessor { }).jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage));
                }
            } else {
                image = (SwtImmutableImage { }).jinit_SwtImmutableImage_2(originalImmutableImage.getName_0(), (PostLoadSwtImmutableImageProcessor { }).jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage));
            }
        }
        image = SwtOpenGLESImageBridge_addImage(this.openGLUtil, image);
        return image;
   }
   virtual Image createImage2(Image originalImage, int width, int height, bool mutable)
   {
      JString jtemp1;
      JString jtemp2;
      JString jtemp3;
        Image originalImage2;
        Image image;
        originalImage2 = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        image = null;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            DisplayInfoSingleton displayInfoSingleton;
            displayInfoSingleton = DisplayInfoSingleton_getInstance();
            if (originalImage.getType_0() >= (OpenGLESImage_jclinit(), OpenGLESImage_TYPE)) {
                OpenGLESImage openGLESImage;
                OpenGLESImageProperties openGLESImageProperties;
                int openGLWidth;
                int openGLHeight;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(originalImage);
                openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLWidth = openGLESImage.openGLBitmap.getWidth();
                openGLHeight = openGLESImage.openGLBitmap.getHeight();
                openGLESImageProperties.scaleX2 = ((((float) width)) / ((float) openGLWidth));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((((float) height)) / ((float) openGLHeight));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                if (originalImage.getHeight_0() % 2 != 0) {
                    openGLESImageProperties.scaleX2 += 1.0f / ((float) openGLWidth);
                    openGLESImageProperties.scaleY2 += 1.0f / ((float) openGLHeight);
                }
                image = SwtOpenGLESImageBridge_asImage(openGLESImage);
            } else {
                OpenGLESImage openGLESImage;
                OpenGLESImageProperties openGLESImageProperties;
                image = originalImage;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(SwtOpenGLESImageBridge_addImage(this.openGLUtil, image));
                openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = ((((float) width)) / ((float) openGLESImage.getWidth_0()));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((((float) height)) / ((float) openGLESImage.getHeight_0()));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                jtemp1 = image.getName_0();
                if (jtemp1.startsWith_1(this.INFORMATION)) {
                    OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate;
                    openGLESImage.openGLESImageTranslate = (OpenGLESDeviceImageTranslate { }).jinit_OpenGLESDeviceImageTranslate_0();
                    openGLESDeviceImageTranslate = ((OpenGLESDeviceImageTranslate)(openGLESImage.openGLESImageTranslate));
                    openGLESDeviceImageTranslate.translateX = ((float) displayInfoSingleton.getLastWidth()) / 1.4f / openGLESImageProperties.scaleX;
                    openGLESDeviceImageTranslate.translateY = ((float) (displayInfoSingleton.getLastHeight() / 4)) / openGLESImageProperties.scaleY;
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25f;
                } else {
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                    jtemp2 = image.getName_0();
                    if (jtemp2.startsWith_1(this.LEADERBOARD)) {
                        OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate;
                        openGLESImage.openGLESImageTranslate = (OpenGLESDeviceImageTranslate { }).jinit_OpenGLESDeviceImageTranslate_0();
                        openGLESDeviceImageTranslate = ((OpenGLESDeviceImageTranslate)(openGLESImage.openGLESImageTranslate));
                        openGLESDeviceImageTranslate.translateX = ((float) (-displayInfoSingleton.getLastWidth() / 40)) / openGLESImageProperties.scaleX;
                    }
                    jtemp3 = image.getName_0();
                    if (jtemp3.startsWith_1(this.LEADERBOARD)) {
                    } else {
                        openGLESImageProperties.scaleX = 1.0f;
                        openGLESImageProperties.scaleY = 1.0f;
                    }
                }
                image = SwtOpenGLESImageBridge_asImage(openGLESImage);
            }
        } else {
            if (originalImage2.isMutable_0() && mutable) {
                SwtMutableImage originalMutableImage;
                originalMutableImage = ((SwtMutableImage)(originalImage2));
                if (originalMutableImage.getImage_0() != null) {
                    EclipseImageData imageData2;
                    EclipseImageData imageData;
                    imageData2 = originalMutableImage.image.getImageData();
                    imageData = imageData2.scaledTo(width, height);
                    image = (SwtMutableImage { }).jinit_SwtMutableImage_1(SwtDeviceComponent_createImage_1_EclipseImageData(imageData));
                } else {
                    image = (SwtMutableImage { }).jinit_SwtMutableImage_2(originalMutableImage.getName_0(), (PostLoadSwtMutableImageProcessor { }).jinit_PostLoadSwtMutableImageProcessor_1(originalMutableImage));
                }
            } else {
                SwtImmutableImage originalImmutableImage;
                originalImmutableImage = ((SwtImmutableImage)(originalImage2));
                if (originalImmutableImage.getImage_0() != null) {
                    EclipseImageData imageData2;
                    EclipseImageData imageData;
                    imageData2 = originalImmutableImage.image.getImageData();
                    imageData = imageData2.scaledTo(width, height);
                    image = (SwtImmutableImage { }).jinit_SwtImmutableImage_2(originalImage.getName_0(), SwtDeviceComponent_createImage_1_EclipseImageData(imageData));
                } else {
                    image = (SwtImmutableImage { }).jinit_SwtImmutableImage_2(originalImmutableImage.getName_0(), (PostLoadSwtImmutableImageProcessor { }).jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage));
                }
            }
            image = SwtOpenGLESImageBridge_addImage(this.openGLUtil, image);
        }
        return image;
   }
   virtual Image createImageScale(Image originalImage, float canvasScale, bool resize)
   {
      EclipseImage jtemp4;
      EclipseImageData jtemp5;
      EclipseImage jtemp6;
      EclipseImage jtemp7;
      EclipseImageData jtemp8;
      EclipseImage jtemp9;
        int newWidth;
        int newHeight;
        Image image;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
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
        image = this.createImageWH(originalImage, newWidth, newHeight, true);
        if (image.isMutable_0()) {
            EclipseImageData originalImageData;
            SwtMutableImage mutableImage2;
            int halfWidthDelta;
            int halfHeightDelta;
            int * originalPixelArray;
            int * newPixelArray;
            int width;
            int height;
            jtemp7 = (((EclipseImage)(originalImage.getImage_0())));
            originalImageData = jtemp7.getImageData();
            mutableImage2 = ((SwtMutableImage)(image));
            halfWidthDelta = (newWidth - originalImage.getWidth_0()) / 2;
            halfHeightDelta = (newHeight - originalImage.getHeight_0()) / 2;
            originalPixelArray = ((int *) JR_newArray(sizeof(int), originalImage.getWidth_0() * originalImage.getHeight_0()));
            newPixelArray = ((int *) JR_newArray(sizeof(int), image.getWidth_0() * image.getHeight_0()));
            width = originalImage.getWidth_0();
            height = originalImage.getHeight_0();
            { int i; for (i = 0; i < height; i++) {
                originalImageData.getPixels_5_intintintintAint(0, i, width, (void *)(originalPixelArray), (i * width));
            } }
            { int index; for (index = halfWidthDelta; index < width; index++) {
                { int index2; for (index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[JR_index((void *)(newPixelArray), index + (index2 * width))] = originalPixelArray[JR_index((void *)(originalPixelArray), (index - halfWidthDelta) + ((index2 - halfHeightDelta) * width))];
                } }
            } }
            jtemp9 = (((EclipseImage)(mutableImage2.getImage_0())));
            jtemp8 = jtemp9.getImageData();
            jtemp8.setPixels_5_intintintintAint(0, 0, image.getWidth_0(), (void *)(newPixelArray), 0);
            return image;
        } else {
            SwtImmutableImage originalImmutableImage;
            EclipseImageData originalImageData;
            int halfWidthDelta;
            int halfHeightDelta;
            int * originalPixelArray;
            int * newPixelArray;
            int width;
            int height;
            originalImmutableImage = ((SwtImmutableImage)(image));
            jtemp4 = (((EclipseImage)(originalImage.getImage_0())));
            originalImageData = jtemp4.getImageData();
            halfWidthDelta = (newWidth - originalImage.getWidth_0()) / 2;
            halfHeightDelta = (newHeight - originalImage.getHeight_0()) / 2;
            originalPixelArray = ((int *) JR_newArray(sizeof(int), originalImage.getWidth_0() * originalImage.getHeight_0()));
            newPixelArray = ((int *) JR_newArray(sizeof(int), image.getWidth_0() * image.getHeight_0()));
            width = originalImage.getWidth_0();
            height = originalImage.getHeight_0();
            { int i; for (i = 0; i < height; i++) {
                originalImageData.getPixels_5_intintintintAint(0, i, width, (void *)(originalPixelArray), (i * width));
            } }
            { int index; for (index = halfWidthDelta; index < width; index++) {
                { int index2; for (index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[JR_index((void *)(newPixelArray), index + (index2 * width))] = originalPixelArray[JR_index((void *)(originalPixelArray), (index - halfWidthDelta) + ((index2 - halfHeightDelta) * width))];
                } }
            } }
            jtemp6 = (((EclipseImage)(originalImmutableImage.getImage_0())));
            jtemp5 = jtemp6.getImageData();
            jtemp5.setPixels_5_intintintintAint(0, 0, image.getWidth_0(), (void *)(newPixelArray), 0);
            return image;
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


