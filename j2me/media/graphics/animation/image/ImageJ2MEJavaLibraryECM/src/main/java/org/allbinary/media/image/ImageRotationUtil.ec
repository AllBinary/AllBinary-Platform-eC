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
import "Anchor"
import "Image"

public class ImageRotationUtil : JObject
{
public:
   int anchor;

   void jfields_ImageRotationUtil()
   {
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


