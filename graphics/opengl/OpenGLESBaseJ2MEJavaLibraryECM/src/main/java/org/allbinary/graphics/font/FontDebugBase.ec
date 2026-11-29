// Generated Code Do Not Modify
// package org.allbinary.graphics.font
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Font"
import "StringMaker"

//OpenGLESBaseJ2MEJavaLibrary
public class FontDebugBase : JObject
{
public:
   JString SET_FONT;

   void jfields_FontDebugBase()
   {
    this.SET_FONT = JR_lit("setFont");
   }

   FontDebugBase jinit_FontDebugBase_0()
   {
      jinit_JObject_0();
      jfields_FontDebugBase();
      return this;
   }
   virtual void debugMetrics(Font currentFont, float convertedTextSize, JObject displayMetrics, StringMaker stringBuffer)
   {
   }
   virtual void debugDpi(int densityDpi, StringMaker stringBuffer)
   {
   }
   virtual void debugDimension(Font currentFont, float convertedTextSize, int longestDimensionTotalPixels, StringMaker stringBuffer)
   {
   }
};

FontDebugBase FontDebugBase_instanceBase;

void FontDebugBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FontDebugBase_instanceBase = (FontDebugBase { }).jinit_FontDebugBase_0();
}

FontDebugBase FontDebugBase_getInstance()
{
        return (FontDebugBase_jclinit(), FontDebugBase_instanceBase);
}


