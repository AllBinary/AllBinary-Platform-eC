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
// package org.allbinary.graphics.draw
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UpdateMyFontInterface"
import "DrawStringUtil"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Font"
import "Graphics"

public class CanvasDrawLineString : JObject
{
public:
   DrawStringUtil drawStringUtil;
   MyFontProcessor myFontProcessor;
   int x;
   int y;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || JObject::jimplements(jname);
   }

   void jfields_CanvasDrawLineString()
   {
    this.drawStringUtil = DrawStringUtil_getInstance();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.fontHeight = 0;
   }
   CanvasDrawLineString jinit_CanvasDrawLineString_2(int x, int y)
   {
      jinit_JObject_0();
      jfields_CanvasDrawLineString();
      {
        this.x = x;
        this.y = y;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics, JString string, int line)
   {
        this.myFontProcessor.process(graphics);
        this.drawStringUtil.drawCenterString(graphics, string, 0, string.length(), this.x, this.y + (line * this.fontHeight));
   }
};

CanvasDrawLineString CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRING;

void CanvasDrawLineString_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRING = (CanvasDrawLineString { }).jinit_CanvasDrawLineString_2(0, 0);
}


