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
import "ImageJ2SERotationUtil"
import "PreLogUtil"
import "J2SEMutableImage"
import "BufferedImage"
import "J2SEImmutableImage"
import "Image"
import "ImageCreationUtil"

public class ImageRotationUtil : JObject
{
public:
   ImageJ2SERotationUtil imageJ2SERotationUtil;

   void jfields_ImageRotationUtil()
   {
    this.imageJ2SERotationUtil = ImageJ2SERotationUtil_getInstance();
   }
   ImageRotationUtil jinit_ImageRotationUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageRotationUtil();
      {
      }
      return this;
   }
   virtual void rotateImage(Image originalImage, Image image, int totalAngle)
   {
        if (image.isMutable()) {
            J2SEMutableImage j2seImage;
            BufferedImage newBufferedImage;
            Image originalAwtImage;
            j2seImage = ((J2SEMutableImage)(image));
            newBufferedImage = ((BufferedImage)(j2seImage.getImage()));
            originalAwtImage = null;
            if (originalImage.isMutable()) {
                J2SEMutableImage originalJ2SEImage;
                originalJ2SEImage = ((J2SEMutableImage)(originalImage));
                originalAwtImage = ((Image)(originalJ2SEImage.getImage()));
            } else {
                J2SEImmutableImage originalJ2SEImage;
                originalJ2SEImage = ((J2SEImmutableImage)(originalImage));
                originalAwtImage = ((Image)(originalJ2SEImage.getImage()));
            }
            this.imageJ2SERotationUtil.rotateImage(originalAwtImage, newBufferedImage, totalAngle);
        } else {
            PreLogUtil_putOE(JR_lit("Not Mutable"), this, JR_lit("getRotatedImage"), (Exception { }).jinit_Exception_0());
        }
   }
   virtual Image createRotatedImage(Image originalImage, int rotationInDegrees)
   {
      ImageCreationUtil jtemp1;
        Image image;
        jtemp1 = ImageCreationUtil_getInstance();
        image = jtemp1.createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable()) {
            Image originalAwtImage;
            J2SEMutableImage j2seImage;
            BufferedImage newBufferedImage;
            BufferedImage bufferedImage;
            originalAwtImage = null;
            if (originalImage.isMutable()) {
                J2SEMutableImage originalJ2SEImage;
                originalJ2SEImage = ((J2SEMutableImage)(originalImage));
                originalAwtImage = ((Image)(originalJ2SEImage.getImage()));
            } else {
                J2SEImmutableImage originalJ2SEImage;
                originalJ2SEImage = ((J2SEImmutableImage)(originalImage));
                originalAwtImage = ((Image)(originalJ2SEImage.getImage()));
            }
            j2seImage = ((J2SEMutableImage)(image));
            newBufferedImage = ((BufferedImage)(j2seImage.getImage()));
            bufferedImage = this.imageJ2SERotationUtil.createRotatedImage(originalAwtImage, newBufferedImage, rotationInDegrees);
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


