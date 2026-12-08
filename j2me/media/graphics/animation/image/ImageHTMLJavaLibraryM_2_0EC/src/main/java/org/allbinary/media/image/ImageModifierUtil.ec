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
import "HTMLPlaynUtil"
import "Image"
import "BasicColor"
import "PlaynImage"
import "ImageImpl"
import "CoreImage"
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
   HTMLPlaynUtil playnUtil;
   bool * alphaArray;

   void jfields_ImageModifierUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.resourceCallbackStrings = ResourceCallbackStrings_getInstance();
    this.playnUtil = HTMLPlaynUtil_getInstance();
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
        ImageImpl canvasImage;
        CoreImage originalPlaynImage;
        Canvas canvas;
        htmlImage = ((PlaynImage)(image));
        canvasImage = ((ImageImpl)(htmlImage.getImage()));
        originalPlaynImage = ((CoreImage)((((PlaynImage)(originalImage))).getImage()));
        canvas = this.playnUtil.getCanvas(canvasImage);
        canvas.clear();
        canvas.setAlpha(alpha);
        canvas.draw(originalPlaynImage, 0, 0);
   }
   virtual void setAlpha3(Image image, float alpha)
   {
        float alphaF;
        float alphaFloat;
        PlaynImage htmlImage;
        ImageImpl canvasImage;
        Canvas canvas;
        alphaF = alpha;
        alphaFloat = alphaF / 255.0f;
        htmlImage = ((PlaynImage)(image));
        canvasImage = ((ImageImpl)(htmlImage.getImage()));
        canvas = this.playnUtil.getCanvas(canvasImage);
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
            this.handleImage((void *)(imageArray), index, originalImageArray[index]);
        } }
        return imageArray;
   }
   virtual void handleImage(Image * imageArray, int index, Image image)
   {
        CoreImage image3;
        image3 = ((CoreImage)((((PlaynImage)(image))).getImage()));
        if (image3 != null) {
            if (image3.isReady() || image3.width() + image3.height() <= 0 || image.getName() == this.resourceCallbackStrings.FROM_DATA) {
                this.copy((void *)(imageArray), index, image, image3);
            } else {
                Callback callback;
                callback = (ImageModifierUtil_ImageCopyCallback { }).jinit_ImageModifierUtil_ImageCopyCallback_5(this, (void *)(imageArray), index, image, image3);
                image3.addCallback(callback);
            }
        } else {
            this.logUtil.putF(this.resourceCallbackStrings.NULL_ + image.isMutable(), this, this.resourceCallbackStrings.HANDLE_IMAGE);
        }
   }
   virtual void copy(Image * imageArray, int index, Image image, CoreImage image3)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Image image2;
            Graphics graphics;
            image2 = Image_createImageWH(((int) image3.width()), ((int) image3.height()));
            graphics = image2.getGraphics();
            graphics.drawImage(image, 0, 0, (Anchor_jclinit(), Anchor_TOP_LEFT));
            imageArray[index] = image2;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.putF(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofObject(this.resourceCallbackStrings.DONE)), this, this.resourceCallbackStrings.HANDLE_IMAGE);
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

public class ImageModifierUtil_ImageCopyCallback : JObject
{
public:
   ImageModifierUtil imageModifierUtil;
   Image * imageArray;
   int index;
   Image image;
   CoreImage image3;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Callback") || JObject::jimplements(jname);
   }
   ImageModifierUtil_ImageCopyCallback jinit_ImageModifierUtil_ImageCopyCallback_5(ImageModifierUtil imageModifierUtil, Image * imageArray, int index, Image image, CoreImage image3)
   {
      jinit_JObject_0();
      {
            this.imageModifierUtil = imageModifierUtil;
            this.imageArray = imageArray;
            this.index = index;
            this.image = image;
            this.image3 = image3;
      }
      return this;
   }
   virtual void onSuccess(JObject resource)
   {
            LogUtil logUtil;
            ResourceCallbackStrings resourceCallbackStrings;
            logUtil = LogUtil_getInstance();
            resourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
            logUtil.putF(JR_concat(JR_ofObject(resourceCallbackStrings.DONE), JR_ofString(this.image.getName())), this, resourceCallbackStrings.HANDLE_IMAGE);
            this.imageModifierUtil.copy((void *)(this.imageArray), this.index, this.image, this.image3);
   }
   virtual void onFailure(Throwable e)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
            LogUtil logUtil;
            ResourceCallbackStrings resourceCallbackStrings;
            logUtil = LogUtil_getInstance();
            resourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(this.imageModifierUtil.commonStrings.EXCEPTION_LABEL);
            jtemp2 = jtemp3.append(resourceCallbackStrings.ERROR);
            jtemp1 = jtemp2.append(this.image.getName());
            logUtil.put(jtemp1.toString(), this, resourceCallbackStrings.HANDLE_IMAGE, e);
   }
};


void ImageModifierUtil_ImageCopyCallback_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


