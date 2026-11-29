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
// package org.allbinary.emulator.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TrueTypeFontUtilBase"
import "OpenGLESImage"
import "Image"
import "BasicColor"
import "GL10"

public class TrueTypeFontUtil : TrueTypeFontUtilBase
{
public:
   OpenGLESImage fontImage;

   void jfields_TrueTypeFontUtil()
   {
    this.fontImage = (OpenGLESImage_jclinit(), OpenGLESImage_NULL_OPENGL_IMAGE);
   }
   TrueTypeFontUtil jinit_TrueTypeFontUtil_0()
   {
      {
        jinit_TrueTypeFontUtilBase_1(1);
        jfields_TrueTypeFontUtil();
      }
      return this;
   }
   virtual int getAsTextureSize(int textureSize)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getCellSize(int cellSize)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Image getFontBitmap(JString filename, int fontSize, int cellSize, BasicColor basicColor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void saveFontAtlasAsFile()
   {
   }
   virtual Image getFontBitmapGL(JObject gl, JString filename, int cellSize, BasicColor basicColor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int * getFontWidths(JString filename, int fontSize)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

TrueTypeFontUtil TrueTypeFontUtil_instance;

void TrueTypeFontUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TrueTypeFontUtil_instance = (TrueTypeFontUtil { }).jinit_TrueTypeFontUtil_0();
}

TrueTypeFontUtil TrueTypeFontUtil_getInstance()
{
        return (TrueTypeFontUtil_jclinit(), TrueTypeFontUtil_instance);
}


