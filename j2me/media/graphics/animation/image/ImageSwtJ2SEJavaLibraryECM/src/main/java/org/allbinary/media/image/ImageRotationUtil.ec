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
import "ImageSwtRotationUtil"
import "Features"
import "Image"
import "OpenGLFeatureFactory"
import "OpenGLESImage"
import "PreLogUtil"
import "SwtOpenGLESImageBridge"
import "EclipseImage"
import "GC"
import "SwtMutableImage"

public class ImageRotationUtil : JObject
{
public:
   ImageSwtRotationUtil imageSwtRotationUtil;
   Features features;

   void jfields_ImageRotationUtil()
   {
    this.imageSwtRotationUtil = ImageSwtRotationUtil_getInstance();
    this.features = Features_getInstance();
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
      OpenGLFeatureFactory jtemp1;
        Image originalImage2;
        EclipseImage originalSwtImage;
        GC gc;
        EclipseImage copySwtImage;
        originalImage2 = originalImage;
        jtemp1 = OpenGLFeatureFactory_getInstance();
        if (this.features.isFeature(jtemp1.OPENGL)) {
            if (image.getType_0() >= (OpenGLESImage_jclinit(), OpenGLESImage_TYPE)) {
                OpenGLESImage openGLESImage;
                openGLESImage = SwtOpenGLESImageBridge_getOpenGLESImage(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            } else {
                PreLogUtil_put(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("OpenGL but image is: ")), JR_ofObject(image))), JR_ofString(JR_lit(" type: ")))), JR_ofInt(image.getType_0())), this, JR_lit("rotateImage"));
            }
        }
        originalSwtImage = (((EclipseImage)(originalImage2.getImage_0())));
        gc = null;
        copySwtImage = null;
        if (image.isMutable_0()) {
            SwtMutableImage swtImage;
            swtImage = ((SwtMutableImage)(image));
            copySwtImage = ((EclipseImage)(swtImage.getImage_0()));
            gc = swtImage.getGc();
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle);
        } else {
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("No rotation for: ")), JR_ofString(image.toString())), this, JR_lit("rotateImage"));
        }
   }
   virtual Image createRotatedImage(Image originalImage, int rotationInDegrees)
   {
        return originalImage;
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


