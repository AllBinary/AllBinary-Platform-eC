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
import "Anchor"
import "BasicArrayListD"
import "BasicArrayList"
import "Image"
import "ImageCache"
import "AndroidImageInterface"
import "Bitmap"
import "NullImage"
import "Matrix"
import "Canvas"

public class ImageScaleUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   int anchor;
   BasicArrayList imageBasicArrayList;
   BasicArrayList scaledImageBasicArrayList;
   BasicArrayList scaleXBasicArrayList;
   BasicArrayList scaleYBasicArrayList;

   void jfields_ImageScaleUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    this.imageBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.scaledImageBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.scaleXBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.scaleYBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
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
        float scaleX;
        float scaleY;
        scaleX = scaleNominatorX / scaleDenominatorX;
        scaleY = scaleNominatorY / scaleDenominatorY;
        return this.createImage(imageCache, originalImage, scaleX, scaleY, cached);
   }
   virtual Image createImage(ImageCache imageCache, Image originalImage, float scaleX, float scaleY, bool cached)
   {
        JObject originalAndroidImage;
        Bitmap originalBitmap;
        int width;
        int height;
        int index;
        bool alreadyAvailable;
        originalAndroidImage = ((JObject)(originalImage));
        originalBitmap = ((Bitmap)((void * (*)(void *))JR_method(originalAndroidImage, "getBitmap"))(originalAndroidImage));
        width = ((int) (((float) originalBitmap.getWidth()) * scaleX));
        height = ((int) (((float) originalBitmap.getHeight()) * scaleY));
        index = this.imageBasicArrayList.indexOf(originalImage);
        alreadyAvailable = false;
        if (index >= 0) {
            Float scaleX2Float;
            float scaleX2;
            Float scaleY2Float;
            float scaleY2;
            scaleX2Float = ((Float)(this.scaleXBasicArrayList.get_(index)));
            scaleX2 = scaleX2Float.floatValue();
            scaleY2Float = ((Float)(this.scaleYBasicArrayList.get_(index)));
            scaleY2 = scaleY2Float.floatValue();
            if (scaleX2 == scaleX && scaleY2 == scaleY) {
                alreadyAvailable = true;
            }
        }
        if (alreadyAvailable) {
            return ((Image)(this.scaledImageBasicArrayList.get_(index)));
        } else {
            Image scaledImage;
            scaledImage = this.getScaledImage(imageCache, originalImage, scaleX, scaleY, width, height, cached);
            this.imageBasicArrayList.add(originalImage);
            this.scaledImageBasicArrayList.add(scaledImage);
            this.scaleXBasicArrayList.add(scaleX);
            this.scaleYBasicArrayList.add(scaleY);
            return scaledImage;
        }
   }
   Image getScaledImage(ImageCache imageCache, Image originalImage, float scaleX, float scaleY, int width, int height, bool cached)
   {
        Image image;
        image = (NullImage_jclinit(), NullImage_NULL_IMAGE);
        if (cached) {
            
            image = imageCache.get_(JR_getClass(this).getName(), width, height);
        } else {
            image = imageCache.get_(this.commonStrings.CREATE_IMAGE, width, height);
        }
        if (image.isMutable()) {
            Matrix matrix;
            matrix = (Matrix { }).jinit_Matrix_0();
            this.scale(image, matrix, scaleX, scaleY);
            
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
   }
   void scale(Image image, Matrix matrix, float scaleX, float scaleY)
   {
        Canvas canvas;
        matrix.setScale(scaleX, scaleY);
        canvas = ((Canvas)((void * (*)(void *))JR_method((((JObject)(image))), "getCanvas"))((((JObject)(image)))));
        canvas.concat(matrix);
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


