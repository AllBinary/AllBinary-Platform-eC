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
import "Matrix"
import "Anchor"
import "ImageCreationUtil"
import "Image"
import "AndroidImageInterface"
import "Bitmap"
import "Canvas"

public class ImageRotationUtil : JObject
{
public:
   Matrix matrix;
   int anchor;

   void jfields_ImageRotationUtil()
   {
    this.matrix = (Matrix { }).jinit_Matrix_0();
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   ImageRotationUtil jinit_ImageRotationUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageRotationUtil();
      {
      }
      return this;
   }
   virtual Image createRotatedImage(Image originalImage, int rotationInDegrees)
   {
      ImageCreationUtil jtemp1;
        Image image;
        jtemp1 = ImageCreationUtil_getInstance();
        image = jtemp1.createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable()) {
            Bitmap bitmap;
            int width;
            int height;
            Canvas canvas;
            bitmap = ((Bitmap)((void * (*)(void *))JR_method((((JObject)(image))), "getBitmap"))((((JObject)(image)))));
            width = bitmap.getWidth();
            height = bitmap.getHeight();
            this.matrix.setRotate(((float) rotationInDegrees), ((float) (width >> 1)), ((float) (height >> 1)));
            canvas = ((Canvas)((void * (*)(void *))JR_method((((JObject)(image))), "getCanvas"))((((JObject)(image)))));
            canvas.concat(this.matrix);
            
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor);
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


