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
import "ImageUtil"
import "ImageJ2SEUtil"
import "ImageCreationUtil"
import "Image"
import "ImageCache"
import "BufferedImage"
import "AffineTransform"
import "Graphics2D"

public class ImageScaleUtil : JObject
{
public:
   ImageUtil imageUtil;
   ImageJ2SEUtil imageJ2SEUtil;
   ImageCreationUtil imageCreationUtil;

   void jfields_ImageScaleUtil()
   {
    this.imageUtil = ImageUtil_getInstance();
    this.imageJ2SEUtil = ImageJ2SEUtil_getInstance();
    this.imageCreationUtil = ImageCreationUtil_getInstance();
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
        Image image;
        width = originalImage.getWidth();
        height = originalImage.getHeight();
        scaleX = scaleNominatorX / scaleDenominatorX;
        scaleY = scaleNominatorY / scaleDenominatorY;
        image = null;
        if (cached) {
            
            image = imageCache.get_(JR_getClass(this).getName(), ((int) (((float) width) * scaleX)), ((int) (((float) height) * scaleY)));
        } else {
            image = imageCache.get_(JR_lit("createImage"), ((int) (((float) width) * scaleX)), ((int) (((float) height) * scaleY)));
        }
        this.scale(originalImage, image, scaleX, scaleY, true);
        return image;
   }
   virtual void scale2(Image originalImage, Image * originalImageArray, Image * ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
   {
      Image jtemp2;
      Image jtemp3;
        jtemp2 = originalImageArray[0];
        jtemp3 = originalImageArray[0];
        if (maxScaleX * ((float) originalImage.getWidth()) > ((float) jtemp2.getWidth()) || maxScaleY * ((float) originalImage.getHeight()) > ((float) jtemp3.getHeight())) {
            originalImageArray[0] = this.imageCreationUtil.createImage(originalImage.getWidth(), originalImage.getHeight(), maxScaleX, maxScaleY);
        }
        this.scale(originalImage, originalImageArray[0], scaleX, scaleY, false);
   }
   virtual void scale(Image originalImage, Image newMaxSizeImage, float scaleX, float scaleY, bool clear)
   {
        BufferedImage bufferedImage;
        BufferedImage newBufferedImage;
        AffineTransform at;
        Graphics2D g;
        bufferedImage = this.imageUtil.getBufferedImage(originalImage);
        newBufferedImage = this.imageUtil.getBufferedImage(newMaxSizeImage);
        at = AffineTransform_getScaleInstance(scaleX, scaleY);
        g = newBufferedImage.createGraphics();
        if (clear) {
            g.setBackground(this.imageJ2SEUtil.TRANSPARENT_COLOR);
            g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight());
        }
        g.drawRenderedImage(bufferedImage, at);
        g.dispose();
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


