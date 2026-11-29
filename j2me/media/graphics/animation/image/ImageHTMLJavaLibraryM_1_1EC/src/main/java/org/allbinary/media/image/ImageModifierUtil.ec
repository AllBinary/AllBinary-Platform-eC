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
import "CommonStrings"
import "ResourceCallbackStrings"
import "Image"
import "BasicColor"
import "PlaynImage"
import "CanvasImage"
import "Canvas"
import "Callback"
import "StringMaker"
import "Graphics"
import "Anchor"

public class ImageModifierUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ResourceCallbackStrings resourceCallbackStrings;
   bool * alphaArray;

   void jfields_ImageModifierUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.resourceCallbackStrings = ResourceCallbackStrings_getInstance();
   }

   ImageModifierUtil jinit_ImageModifierUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageModifierUtil();
      return this;
   }
   virtual void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
   }
   virtual void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
   {
   }
   virtual void setAlpha(Image originalImage, Image image, int imageIndex, int alpha)
   {
        float alphaF;
        float alphaFloat;
        alphaF = ((float) alpha);
        alphaFloat = alphaF / 255.0f;
        this.setAlphaF(originalImage, image, imageIndex, alphaFloat);
   }
   virtual void setAlphaF(Image originalImage, Image image, int imageIndex, float alpha)
   {
        if (this.alphaArray[imageIndex]) {
            this.alphaArray[imageIndex] = false;
            this.setAlpha2(originalImage, image, imageIndex, alpha);
        }
   }
   virtual void setAlpha2(Image originalImage, Image image, int imageIndex, float alpha)
   {
        PlaynImage htmlImage;
        CanvasImage canvasImage;
        Image originalPlaynImage;
        Canvas canvas;
        htmlImage = ((PlaynImage)(image));
        canvasImage = ((CanvasImage)(htmlImage.getImage()));
        originalPlaynImage = ((Image)((((PlaynImage)(originalImage))).getImage()));
        canvas = canvasImage.canvas();
        canvas.clear();
        canvas.setAlpha(alpha);
        canvas.drawImage(originalPlaynImage, 0, 0);
   }
   virtual void setAlpha3(Image image, float alpha)
   {
        float alphaF;
        float alphaFloat;
        PlaynImage htmlImage;
        CanvasImage canvasImage;
        Canvas canvas;
        alphaF = alpha;
        alphaFloat = alphaF / 255.0f;
        htmlImage = ((PlaynImage)(image));
        canvasImage = ((CanvasImage)(htmlImage.getImage()));
        canvas = canvasImage.canvas();
        canvas.setAlpha(alphaFloat);
   }
   virtual Image * getImageArray(Image * originalImageArray)
   {
        int size;
        Image * imageArray;
        size = JR_len(originalImageArray);
        this.alphaArray = ((bool *) JR_newArray(sizeof(bool), size));
        imageArray = ((Image *) JR_newArray(sizeof(Image), size));
        { int index; for (index = 0; index < size; index++) {
            imageArray[index] = originalImageArray[index];
            this.handleImage(imageArray, index, originalImageArray[index]);
        } }
        return imageArray;
   }
   virtual void handleImage(Image * imageArray, int index, Image image)
   {
        Image image3;
        image3 = ((Image)((((PlaynImage)(image))).getImage()));
        if (image3 != null) {
            if (image3.isReady() || image3.width() + image3.height() <= 0 || image.getName() == this.resourceCallbackStrings.FROM_DATA) {
                this.copy(imageArray, index, image, image3);
            } else {
                Callback callback;
                callback = null /* Java anonymous class of Callback: not converted */;
                image3.addCallback(callback);
            }
        } else {
            this.logUtil.putF(JR_concat(JR_ofString(this.resourceCallbackStrings.NULL), JR_ofBool(image.isMutable())), this, this.resourceCallbackStrings.HANDLE_IMAGE);
        }
   }
   virtual void copy(Image * imageArray, int index, Image image, Image image3)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Image image2;
            Graphics graphics;
            image2 = Image_createImage_2(image3.width(), image3.height());
            graphics = image2.getGraphics();
            graphics.drawImage(image, 0, 0, (Anchor_jclinit(), Anchor_TOP_LEFT));
            imageArray[index] = image2;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.putF(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(this.resourceCallbackStrings.DONE)), this, this.resourceCallbackStrings.HANDLE_IMAGE);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void reset()
   {
        int size;
        size = JR_len(this.alphaArray);
        { int index; for (index = 0; index < size; index++) {
            this.alphaArray[index] = true;
        } }
   }
};


void ImageModifierUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ImageModifierUtil ImageModifierUtil_getInstanceOrCreate()
{
        return (ImageModifierUtil { }).jinit_ImageModifierUtil_0();
}


