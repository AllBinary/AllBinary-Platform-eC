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
import "GL10"
import "OpenGLESImage"

public class OpenGLESImageTranslate : JObject
{
public:

   OpenGLESImageTranslate jinit_OpenGLESImageTranslate_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void translate(JObject gl, OpenGLESImage openGLESImage, float x, float y)
   {
        openGLESImage.imageProcessor.translate(gl, x, y);
   }
   virtual void translate2(JObject gl, OpenGLESImage openGLESImage)
   {
   }
};

OpenGLESImageTranslate OpenGLESImageTranslate_instance;

void OpenGLESImageTranslate_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESImageTranslate_instance = (OpenGLESImageTranslate { }).jinit_OpenGLESImageTranslate_0();
}

OpenGLESImageTranslate OpenGLESImageTranslate_getInstance()
{
        return (OpenGLESImageTranslate_jclinit(), OpenGLESImageTranslate_instance);
}


