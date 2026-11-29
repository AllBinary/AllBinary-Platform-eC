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
import "PlaynMutableImage"
import "CanvasImage"
import "CanvasSurface"
import "Image"
import "PlaynImmutableImage"
import "ImageCreationUtil"

public class ImageRotationUtil : JObject
{
public:
   ImageRotationUtil jinit_ImageRotationUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Image rotateImage(Image originalImage, Image image, int totalAngle)
   {
        if (image.isMutable()) {
            PlaynMutableImage htmlImage;
            CanvasImage canvasImage;
            CanvasSurface canvasSurface;
            Image image2;
            htmlImage = ((PlaynMutableImage)(image));
            canvasImage = ((CanvasImage)(htmlImage.getImage()));
            canvasSurface = htmlImage.getCanvasSurface(canvasImage);
            canvasSurface.translate(originalImage.getWidth() / 2, originalImage.getHeight() / 2);
            image2 = this.rotateImageCanvasSurface(originalImage, image, canvasSurface, totalAngle);
            this.drawImage(originalImage, image, canvasSurface);
            return image2;
        } else {
            return null;
        }
   }
   virtual Image rotateImageCanvasSurfaceClear(Image originalImage, Image image, CanvasSurface canvasSurface, int totalAngle)
   {
        if (image.isMutable()) {
            canvasSurface.translate(-originalImage.getWidth() / 2, -originalImage.getHeight() / 2);
            canvasSurface.clear();
            canvasSurface.translate(originalImage.getWidth() / 2, originalImage.getHeight() / 2);
            return this.rotateImageCanvasSurface(originalImage, image, canvasSurface, totalAngle);
        } else {
            return null;
        }
   }
   virtual Image rotateImageCanvasSurface(Image originalImage, Image image, CanvasSurface canvasSurface, int totalAngle)
   {
        if (image.isMutable()) {
            canvasSurface.rotate(((float) ((totalAngle) * 3.14159265358979323846 / 180.0)));
            return image;
        } else {
            return null;
        }
   }
   virtual void drawImage(Image originalImage, Image image, CanvasSurface canvasSurface)
   {
        Image originalPlayNImage;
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
        canvasSurface.drawImage(originalPlayNImage, -originalImage.getWidth() / 2, -originalImage.getHeight() / 2);
   }
   virtual Image createRotatedImage(Image originalImage, int rotationInDegrees)
   {
      ImageCreationUtil jtemp1;
        Image image;
        Image rotatedImage;
        jtemp1 = ImageCreationUtil_getInstance();
        image = jtemp1.createImageWH(originalImage.getWidth(), originalImage.getHeight());
        rotatedImage = this.rotateImage(originalImage, image, rotationInDegrees);
        if (rotatedImage == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
        return rotatedImage;
   }
};

ImageRotationUtil ImageRotationUtil_instance;

void ImageRotationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageRotationUtil_instance = (ImageRotationUtil { }).jinit_ImageRotationUtil_0();
}

ImageRotationUtil ImageRotationUtil_getInstance()
{
        return (ImageRotationUtil_jclinit(), ImageRotationUtil_instance);
}


