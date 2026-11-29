/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2023 AllBinary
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
import "Image"
import "CoreImage"
import "PlaynImmutableImage"
import "PlaynMutableImage"
import "ImageImpl"
import "PlayN"
import "HtmlGraphics"
import "HtmlImage"
import "Canvas"

public class ImageJ2MEScaleUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_ImageJ2MEScaleUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ImageJ2MEScaleUtil jinit_ImageJ2MEScaleUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageJ2MEScaleUtil();
      {
      }
      return this;
   }
   virtual Image * scaleArray(Image * images, int width, int height)
   {
      int jtemp1;
        Image * scaledImages;
        scaledImages = ((Image *) JR_newArray(sizeof(Image), JR_len(images)));
        index--; jtemp1 = index;
        { int index; for (index = JR_len(images); jtemp1 >= 0; ) {
            scaledImages[index] = this.scale(images[index], width, height);
        } }
        return scaledImages;
   }
   virtual Image scale(Image image, int width, int height)
   {
      PlayN jtemp2;
        CoreImage originalPlayNImage;
        Image scaledImage;
        PlaynMutableImage htmlImage;
        ImageImpl scaledPlayNImage;
        Canvas canvas;
        originalPlayNImage = null;
        if (image.isMutable()) {
            PlaynMutableImage originalHTMLImage;
            originalHTMLImage = ((PlaynMutableImage)(image));
            originalPlayNImage = ((CoreImage)(originalHTMLImage.getImage()));
        } else {
            PlaynImmutableImage originalHTMLImage;
            originalHTMLImage = ((PlaynImmutableImage)(image));
            originalPlayNImage = ((CoreImage)(originalHTMLImage.getImage()));
        }
        scaledImage = Image_createImageWH(width, height);
        htmlImage = ((PlaynMutableImage)(scaledImage));
        scaledPlayNImage = ((ImageImpl)(htmlImage.getImage()));
        jtemp2 = PlayN_getInstance();
        canvas = (((HtmlGraphics)(jtemp2.graphics()))).get_(((HtmlImage)(scaledPlayNImage)));
        canvas.drawScale(originalPlayNImage, 0, 0, scaledImage.getWidth(), scaledImage.getHeight(), 0, 0, image.getWidth(), image.getHeight());
        return scaledImage;
   }
};

ImageJ2MEScaleUtil ImageJ2MEScaleUtil_instance;

void ImageJ2MEScaleUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageJ2MEScaleUtil_instance = (ImageJ2MEScaleUtil { }).jinit_ImageJ2MEScaleUtil_0();
}

ImageJ2MEScaleUtil ImageJ2MEScaleUtil_getInstance()
{
        return (ImageJ2MEScaleUtil_jclinit(), ImageJ2MEScaleUtil_instance);
}


