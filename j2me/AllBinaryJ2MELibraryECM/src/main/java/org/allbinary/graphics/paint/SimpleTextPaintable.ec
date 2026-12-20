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
// package org.allbinary.graphics.paint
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
import "BasicColor"
import "Anchor"
import "Font"
import "Graphics"

public class SimpleTextPaintable : Paintable
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   JString text;
   BasicColor basicColor;
   int topScoresWidth;
   int fontHeight;
   int anchor;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_SimpleTextPaintable()
   {
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.topScoresWidth = 0;
    this.fontHeight = 0;
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   SimpleTextPaintable jinit_SimpleTextPaintable_2(JString text, BasicColor basicColor)
   {
      jinit_Paintable_0();
      jfields_SimpleTextPaintable();
      {
        this.text = text;
        this.basicColor = basicColor;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.topScoresWidth = (font.stringWidth_1_String(this.text) >> 1);
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics)
   {
      BasicColor jtemp1;
        int width;
        this.myFontProcessor.process(graphics);
        width = this.displayInfoSingleton.getLast()[this.displayInfoSingleton.WIDTH];
        jtemp1 = this.getBasicColorP();
        graphics.setColor_1_int(jtemp1.intValue());
        graphics.drawString_4_Stringintintint(this.text, (width >> 1) - this.topScoresWidth, this.fontHeight, this.anchor);
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void setText(JString text)
   {
        this.text = text;
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual JString getText()
   {
        return this.text;
   }
};


void SimpleTextPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


