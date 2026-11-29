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
import "Image"
import "ImageCache"
import "ImageCreationUtil"
import "PlaynImmutableImage"
import "PlaynMutableImage"
import "CanvasImage"
import "CanvasSurface"

public class ImageScaleUtil : JObject
{
public:
   ImageScaleUtil jinit_ImageScaleUtil_0()
   {
      jinit_JObject_0();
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
        image = jtemp1.getInstance2(((int) (((float) originalImage.getWidth()) * scaleX)), ((int) (((float) originalImage.getHeight()) * scaleY)));
        if (image.isMutable()) {
            Image originalPlayNImage;
            PlaynMutableImage htmlImage;
            CanvasImage canvasImage;
            CanvasSurface canvasSurface;
            originalPlayNImage = null;
            if (originalImage.isMutable()) {
                PlaynMutableImage originalHTMLImage;
                originalHTMLImage = ((PlaynMutableImage)(originalImage));
                originalPlayNImage = ((Image)(originalHTMLImage.getImage()));
            } else {
                PlaynImmutableImage originalHTMLImage;
                originalHTMLImage = ((PlaynImmutableImage)(originalImage));
                originalPlayNImage = ((Image)(originalHTMLImage.getImage()));
            }
            htmlImage = ((PlaynMutableImage)(image));
            canvasImage = ((CanvasImage)(htmlImage.getImage()));
            canvasSurface = htmlImage.getCanvasSurface(canvasImage);
            canvasSurface.drawImage(originalPlayNImage, 0, 0, image.getWidth(), image.getHeight(), 0, 0, originalPlayNImage.width(), originalPlayNImage.height());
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


