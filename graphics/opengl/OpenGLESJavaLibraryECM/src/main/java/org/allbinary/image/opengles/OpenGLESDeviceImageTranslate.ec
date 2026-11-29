/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLESImageTranslate"
import "GL10"
import "OpenGLESImage"

public class OpenGLESDeviceImageTranslate : OpenGLESImageTranslate
{
public:
   float translateX;
   float translateY;
   float translateX2;
   float translateY2;

   void jfields_OpenGLESDeviceImageTranslate()
   {
    this.translateX = 0.0f;
    this.translateY = 0.0f;
    this.translateX2 = 0.0f;
    this.translateY2 = 0.0f;
   }

   OpenGLESDeviceImageTranslate jinit_OpenGLESDeviceImageTranslate_0()
   {
      jinit_OpenGLESImageTranslate_0();
      jfields_OpenGLESDeviceImageTranslate();
      return this;
   }
   virtual void translate(JObject gl, OpenGLESImage openGLESImage, float x, float y)
   {
        openGLESImage.imageProcessor.translate(gl, this.translateX + (openGLESImage.openGLESImageProperties.scaleX * x), this.translateY + (openGLESImage.openGLESImageProperties.scaleY * y));
   }
   virtual void translate2(JObject gl, OpenGLESImage openGLESImage)
   {
        openGLESImage.imageProcessor.translate(gl, this.translateX2, this.translateY2);
   }
};


void OpenGLESDeviceImageTranslate_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


