/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

public class OpenGLESImageDraw : JObject
{
public:

   OpenGLESImageDraw jinit_OpenGLESImageDraw_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void drawRegion(JObject gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
   {
   }
   virtual void draw(JObject gl, int x, int y, int z)
   {
   }
};

OpenGLESImageDraw OpenGLESImageDraw_instance;

void OpenGLESImageDraw_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESImageDraw_instance = (OpenGLESImageDraw { }).jinit_OpenGLESImageDraw_0();
}

OpenGLESImageDraw OpenGLESImageDraw_getInstance()
{
        return (OpenGLESImageDraw_jclinit(), OpenGLESImageDraw_instance);
}


