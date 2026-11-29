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
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"
import "Graphics"

public class OpenGLESStrings : JObject
{
public:

   OpenGLESStrings jinit_OpenGLESStrings_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void set_(JObject gl)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void initFont(JObject gl, int width, int height)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void update(JObject gl, int width, int height)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void drawChar(JObject gl, Graphics graphics, uint16 character, int x, int y, int anchor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void drawChars(JObject gl, Graphics graphics, uint16 * data, int offset, int length, int x, int y, int anchor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void drawString(JObject gl, Graphics graphics, JString string, int x, int y, int anchor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void drawSubstring(JObject gl, Graphics graphics, JString string, int offset, int len, int x, int y, int anchor)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int charWidth(uint16 ch)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int charsWidth(uint16 * ch, int offset, int length)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int stringWidth_1(JString string)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int stringWidth_3(JString string, int offset, int len)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void OpenGLESStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


