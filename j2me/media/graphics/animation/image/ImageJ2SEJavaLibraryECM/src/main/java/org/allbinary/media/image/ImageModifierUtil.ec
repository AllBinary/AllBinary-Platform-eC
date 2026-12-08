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
import "ImageUtil"
import "BasicColor"
import "BufferedImage"
import "ColorModel"
import "Image"
import "WritableRaster"
import "ImageCreationUtil"
import "Anchor"
import "CommonStrings"
import "PreLogUtil"

public class ImageModifierUtil : JObject
{
public:
   ImageUtil imageUtil;
   int * colorArray;

   void jfields_ImageModifierUtil()
   {
    this.imageUtil = ImageUtil_getInstance();
    this.colorArray = ((int *) JR_newArray(sizeof(int), 1));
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
        BufferedImage newBufferedImage;
        short r;
        short g;
        short b;
        int width;
        int height;
        ColorModel colorModel;
        JObject dataElements;
        int ax;
        int rx;
        int gx;
        int bx;
        newBufferedImage = this.imageUtil.getBufferedImage(image);
        r = basicColor.red;
        g = basicColor.green;
        b = basicColor.blue;
        width = image.getWidth();
        height = image.getHeight();
        colorModel = null;
        dataElements = null;
        ax = 0;
        rx = 0;
        gx = 0;
        bx = 0;
        { int index; for (index = 0; index < width; index++) {
            { int index2; for (index2 = 0; index2 < height; index2++) {
                colorModel = newBufferedImage.getColorModel();
                
                dataElements = newBufferedImage.getRaster().getDataElements(index, index2, null);
                ax = colorModel.getAlpha(dataElements);
                rx = colorModel.getRed(dataElements);
                gx = colorModel.getGreen(dataElements);
                bx = colorModel.getBlue(dataElements);
                if (rx != 0 || gx != 0 || bx != 0) {
                    newBufferedImage.setRGB(index, index2, (ax << 24) | (r << 16) | (g << 8) | ((int) (b)));
                }
            } }
        } }
   }
   virtual void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
        BufferedImage newBufferedImage;
        float MAX;
        float r;
        float g;
        float b;
        int width;
        int height;
        ColorModel colorModel;
        JObject dataElements;
        int ax;
        int rx;
        int gx;
        int bx;
        newBufferedImage = this.imageUtil.getBufferedImage(image);
        MAX = 255.0f;
        r = (((float) basicColor.red)) / MAX;
        g = (((float) basicColor.green)) / MAX;
        b = (((float) basicColor.blue)) / MAX;
        width = image.getWidth();
        height = image.getHeight();
        colorModel = null;
        dataElements = null;
        ax = 0;
        rx = 0;
        gx = 0;
        bx = 0;
        { int index; for (index = 0; index < width; index++) {
            { int index2; for (index2 = 0; index2 < height; index2++) {
                colorModel = newBufferedImage.getColorModel();
                
                dataElements = newBufferedImage.getRaster().getDataElements(index, index2, null);
                ax = colorModel.getAlpha(dataElements);
                rx = colorModel.getRed(dataElements);
                gx = colorModel.getGreen(dataElements);
                bx = colorModel.getBlue(dataElements);
                rx = ((int) (rx * r));
                gx = ((int) (gx * g));
                bx = ((int) (bx * b));
                newBufferedImage.setRGB(index, index2, (ax << 24) | (rx << 16) | (gx << 8) | (bx));
            } }
        } }
   }
   virtual void setAlpha(Image unusedOriginalImage, Image image, int imageIndex, int alphaInt)
   {
        char alpha;
        BufferedImage newBufferedImage;
        int width;
        int height;
        WritableRaster raster;
        alpha = ((char) alphaInt);
        newBufferedImage = this.imageUtil.getBufferedImage(image);
        width = image.getWidth();
        height = image.getHeight();
        raster = newBufferedImage.getAlphaRaster();
        { int index; for (index = 0; index < width; index++) {
            { int index2; for (index2 = 0; index2 < height; index2++) {
                raster.getPixel(index, index2, (void *)(this.colorArray));
                this.colorArray[0] = ((int) alpha) & this.colorArray[0];
                raster.setPixel(index, index2, (void *)(this.colorArray));
            } }
        } }
   }
   virtual Image * getImageArray(Image * originalImageArray)
   {
      ImageCreationUtil jtemp3;
      Graphics jtemp4;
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
                originalImage = originalImageArray[index];
                jtemp3 = ImageCreationUtil_getInstance();
                image = jtemp3.createImageWH(originalImage.getWidth(), originalImage.getHeight());
                jtemp4 = image.getGraphics();
                jtemp4.drawImage(originalImage, 0, 0, (Anchor_jclinit(), Anchor_TOP_LEFT));
                newImageArray[index] = image;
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


