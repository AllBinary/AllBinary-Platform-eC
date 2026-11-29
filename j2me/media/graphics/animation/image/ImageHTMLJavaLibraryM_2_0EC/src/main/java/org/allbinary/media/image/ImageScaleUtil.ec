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
import "HTMLPlaynUtil"
import "Image"
import "ImageCache"
import "ImageCreationUtil"
import "CoreImage"
import "PlaynImmutableImage"
import "PlaynMutableImage"
import "ImageImpl"
import "Canvas"

public class ImageScaleUtil : JObject
{
public:
   HTMLPlaynUtil playnUtil;

   void jfields_ImageScaleUtil()
   {
    this.playnUtil = HTMLPlaynUtil_getInstance();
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
        return this.createImageInternal(originalImage, scaleX, scaleY);
   }
   virtual Image createImageInternal(Image originalImage, float scaleX, float scaleY)
   {
      ImageCreationUtil jtemp1;
        Image image;
        jtemp1 = ImageCreationUtil_getInstance();
        image = jtemp1.createImageWH(((int) (((float) originalImage.getWidth()) * scaleX)), ((int) (((float) originalImage.getHeight()) * scaleY)));
        if (image.isMutable()) {
            CoreImage originalPlayNImage;
            PlaynMutableImage htmlImage;
            ImageImpl canvasImage;
            Canvas canvas;
            originalPlayNImage = null;
            if (originalImage.isMutable()) {
                PlaynMutableImage originalHTMLImage;
                originalHTMLImage = ((PlaynMutableImage)(originalImage));
                originalPlayNImage = ((CoreImage)(originalHTMLImage.getImage()));
            } else {
                PlaynImmutableImage originalHTMLImage;
                originalHTMLImage = ((PlaynImmutableImage)(originalImage));
                originalPlayNImage = ((CoreImage)(originalHTMLImage.getImage()));
            }
            htmlImage = ((PlaynMutableImage)(image));
            canvasImage = ((ImageImpl)(htmlImage.getImage()));
            canvas = this.playnUtil.getCanvas(canvasImage);
            canvas.drawScale(originalPlayNImage, 0, 0, image.getWidth(), image.getHeight(), 0, 0, originalImage.getWidth(), originalImage.getHeight());
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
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


