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
// package org.allbinary.game.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Anchor"
import "Font"
import "Graphics"

//SwtToJ2ME
public class FullScreenPaintable : Paintable
{
public:
   DisplayInfoSingleton displayInfo;
   MyFontProcessor myFontProcessor;
   JString FULLSCREEN_TEXT;
   int anchor;
   int Y;
   int beginWidth;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_FullScreenPaintable()
   {
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.FULLSCREEN_TEXT = JR_lit("F11 - Toggle Fullscreen");
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   FullScreenPaintable jinit_FullScreenPaintable_0()
   {
      jinit_Paintable_0();
      jfields_FullScreenPaintable();
      {
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.Y = 4 * font.getHeight_0();
        this.beginWidth = (font.stringWidth_1_String(this.FULLSCREEN_TEXT) >> 1);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics)
   {
        int halfWidth;
        int height;
        this.myFontProcessor.process(graphics);
        halfWidth = this.displayInfo.getLastHalfWidth();
        height = this.displayInfo.getLastHeight();
        graphics.drawString_4_Stringintintint(this.FULLSCREEN_TEXT, halfWidth - this.beginWidth, height - this.Y, this.anchor);
   }
};


void FullScreenPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

FullScreenPaintable FullScreenPaintable_getInstance()
{
        return (FullScreenPaintable { }).jinit_FullScreenPaintable_0();
}


