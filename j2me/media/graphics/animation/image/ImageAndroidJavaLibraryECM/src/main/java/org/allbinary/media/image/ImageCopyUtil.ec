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
import "ImageCreationUtil"
import "Anchor"
import "Image"
import "Graphics"

public class ImageCopyUtil : JObject
{
public:
   LogUtil logUtil;
   ImageCreationUtil imageCreationUtil;
   int anchor;

   void jfields_ImageCopyUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.imageCreationUtil = ImageCreationUtil_getInstance();
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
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
        return this.createImage(originalImage);
   }
   virtual Image createImage(Image originalImage)
   {
      Graphics jtemp1;
        Image image;
        image = this.imageCreationUtil.createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable()) {
            jtemp1 = image.getGraphics();
            jtemp1.drawImage(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
   }
   virtual Image createImageScale(Image originalImage, float canvasScale, bool resize)
   {
        int newWidth;
        int newHeight;
        Image image;
        newWidth = ((int) (((float) originalImage.getWidth()) * canvasScale));
        newHeight = ((int) (((float) originalImage.getHeight()) * canvasScale));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        image = this.imageCreationUtil.createImageWH(newWidth, newHeight);
        if (image.isMutable()) {
            int halfWidthDelta;
            int halfHeightDelta;
            Graphics graphics;
            halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            graphics = image.getGraphics();
            graphics.drawImage(originalImage, halfWidthDelta, halfHeightDelta, this.anchor);
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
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


