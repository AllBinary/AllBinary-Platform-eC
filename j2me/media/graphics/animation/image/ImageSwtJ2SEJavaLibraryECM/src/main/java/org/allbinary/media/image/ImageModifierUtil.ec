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
import "LogUtil"
import "ImageCopyUtil"
import "Features"
import "BasicColor"
import "EclipseImage"
import "SwtImmutableImage"
import "SwtMutableImage"
import "EclipseImageData"
import "Image"
import "OpenGLFeatureFactory"
import "OpenGLESImage"
import "SwtOpenGLESImageBridge"
import "ModifierOpenGLESImageProcessor"
import "CommonStrings"
import "PreLogUtil"

public class ImageModifierUtil : JObject
{
public:
   LogUtil logUtil;
   ImageCopyUtil imageCopyUtil;
   Features features;

   void jfields_ImageModifierUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.imageCopyUtil = ImageCopyUtil_getInstance();
    this.features = Features_getInstance();
   }

   ImageModifierUtil jinit_ImageModifierUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageModifierUtil();
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
   }
   virtual void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
        EclipseImage newBufferedImage;
        short r;
        short g;
        short b;
        int width;
        int height;
        EclipseImageData imageData;
        newBufferedImage = null;
        if (image.isMutable_0()) {
            SwtMutableImage swtImage;
            swtImage = ((SwtMutableImage)(image));
            newBufferedImage = ((EclipseImage)(swtImage.getImage_0()));
        } else {
            SwtImmutableImage swtImage;
            swtImage = ((SwtImmutableImage)(image));
            newBufferedImage = ((EclipseImage)(swtImage.getImage_0()));
        }
        r = basicColor.red;
        g = basicColor.green;
        b = basicColor.blue;
        width = image.getWidth_0();
        height = image.getHeight_0();
        imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int rx;
            int gx;
            int bx;
            int index3;
            rx = 0;
            gx = 0;
            bx = 0;
            index3 = 0;
            { int index; for (index = 0; index < width; index++) {
                { int index2; for (index2 = 0; index2 < height; index2++) {
                    index3 = (index2 * imageData.bytesPerLine) + (index * 4);
                    rx = (imageData.data[JR_index((void *)(imageData.data), index3)] & 0xFF) << 16;
                    gx = (imageData.data[JR_index((void *)(imageData.data), index3 + 1)] & 0xFF) << 8;
                    bx = (imageData.data[JR_index((void *)(imageData.data), index3 + 2)] & 0xFF);
                    if (rx != 0 || gx != 0 || bx != 0) {
                        imageData.data[JR_index((void *)(imageData.data), index3)] = ((char) r);
                        imageData.data[JR_index((void *)(imageData.data), index3 + 1)] = ((char) g);
                        imageData.data[JR_index((void *)(imageData.data), index3 + 2)] = ((char) b);
                    }
                } }
            } }
        }
   }
   virtual void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
      OpenGLFeatureFactory jtemp1;
        EclipseImage newBufferedImage;
        float MAX;
        float r;
        float g;
        float b;
        int rx;
        int gx;
        int bx;
        EclipseImageData imageData;
        jtemp1 = OpenGLFeatureFactory_getInstance();
        if (this.features.isFeature(jtemp1.OPENGL)) {
            if (image.getType_0() >= (OpenGLESImage_jclinit(), OpenGLESImage_TYPE)) {
                OpenGLESImage openGLESImage;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor_getInstance();
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent();
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent();
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent();
                return;
            }
        }
        newBufferedImage = null;
        if (image.isMutable_0()) {
            SwtMutableImage swtImage;
            swtImage = ((SwtMutableImage)(image));
            newBufferedImage = ((EclipseImage)(swtImage.getImage_0()));
        } else {
            SwtImmutableImage swtImage;
            swtImage = ((SwtImmutableImage)(image));
            newBufferedImage = ((EclipseImage)(swtImage.getImage_0()));
        }
        MAX = 255.0f;
        r = (((float) basicColor.red)) / MAX;
        g = (((float) basicColor.green)) / MAX;
        b = (((float) basicColor.blue)) / MAX;
        rx = 0;
        gx = 0;
        bx = 0;
        imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int size;
            size = JR_len(imageData.data);
            { int index; for (index = 0; index < size; index += 4) {
                rx = (imageData.data[JR_index((void *)(imageData.data), index)] & 0xFF) << 16;
                gx = (imageData.data[JR_index((void *)(imageData.data), index + 1)] & 0xFF) << 8;
                bx = (imageData.data[JR_index((void *)(imageData.data), index + 2)] & 0xFF);
                rx = ((int) (rx * r));
                gx = ((int) (gx * g));
                bx = ((int) (bx * b));
                imageData.data[JR_index((void *)(imageData.data), index)] = ((char) rx);
                imageData.data[JR_index((void *)(imageData.data), index + 1)] = ((char) gx);
                imageData.data[JR_index((void *)(imageData.data), index + 2)] = ((char) bx);
            } }
        }
   }
   virtual void setAlpha(Image unusedOriginalImage, Image image, int imageIndex, int alphaInt)
   {
      OpenGLFeatureFactory jtemp2;
        jtemp2 = OpenGLFeatureFactory_getInstance();
        if (this.features.isFeature(jtemp2.OPENGL)) {
            if (image.getType_0() >= (OpenGLESImage_jclinit(), OpenGLESImage_TYPE)) {
                OpenGLESImage openGLESImage;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor_getInstance();
                openGLESImage.openGLESImageProperties.alphaf = (((float) alphaInt)) / 255.0f;
                return;
            }
        }
        this.setAlphaSWT(image, alphaInt);
   }
   virtual void setAlphaSWT(Image image, int alphaInt)
   {
      EclipseImageData jtemp3;
        char alpha;
        EclipseImage newBufferedImage;
        alpha = ((char) alphaInt);
        newBufferedImage = null;
        if (image.isMutable_0()) {
            SwtMutableImage swtImage;
            swtImage = ((SwtMutableImage)(image));
            newBufferedImage = ((EclipseImage)(swtImage.getImage_0()));
        } else {
            SwtImmutableImage swtImage;
            swtImage = ((SwtImmutableImage)(image));
            newBufferedImage = ((EclipseImage)(swtImage.getImage_0()));
        }
        jtemp3 = newBufferedImage.getImageData();
        jtemp3.alpha = alpha;
   }
   virtual Image * getImageArray(Image * originalImageArray)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Image * newImageArray;
            int size;
            Image originalImage;
            newImageArray = ((Image *) JR_newArray(sizeof(Image), JR_len(originalImageArray)));
            size = JR_len(newImageArray);
            originalImage = null;
            { int index; for (index = 0; index < size; index++) {
                Image image;
                originalImage = originalImageArray[JR_index((void *)(originalImageArray), index)];
                image = this.imageCopyUtil.createImage(originalImage);
                newImageArray[JR_index((void *)(newImageArray), index)] = image;
            } }
            { Image * jreturnValue = newImageArray; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, JR_lit("getImageArray"), e);
            return originalImageArray;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void handleImage(Image * imageArray, int index, Image image)
   {
   }
   virtual void reset()
   {
   }
};

ImageModifierUtil ImageModifierUtil_instance;

void ImageModifierUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageModifierUtil_instance = (ImageModifierUtil { }).jinit_ImageModifierUtil_0();
}

ImageModifierUtil ImageModifierUtil_getInstanceOrCreate()
{
        return (ImageModifierUtil_jclinit(), ImageModifierUtil_instance);
}


