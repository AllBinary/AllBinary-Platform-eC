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
import "ImageCreationUtil"
import "Image"
import "PlaynImmutableImage"
import "PlaynMutableImage"
import "CanvasImage"
import "CanvasSurface"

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
   virtual Image createRotatedImage(Image originalImage, int rotationInDegrees)
   {
      ImageCreationUtil jtemp1;
        Image image;
        jtemp1 = ImageCreationUtil_getInstance();
        image = jtemp1.getInstance2(originalImage.getWidth(), originalImage.getHeight());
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
            canvasSurface.translate(originalPlayNImage.width() / 2, originalPlayNImage.height() / 2);
            canvasSurface.rotate(((float) ((rotationInDegrees) * 3.14159265358979323846 / 180.0)));
            canvasSurface.drawImage(originalPlayNImage, -originalPlayNImage.width() / 2, -originalPlayNImage.height() / 2);
            return image;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Mutable")));
        }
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


