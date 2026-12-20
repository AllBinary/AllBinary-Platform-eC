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
import "LogUtil"
import "DisplayInfoSingleton"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "BasicColorFactory"
import "BasicColor"
import "Anchor"
import "Font"
import "Graphics"

//J2SEForJ2ME
public class OwnershipPaintable : Paintable
{
public:
   LogUtil logUtil;
   DisplayInfoSingleton displayInfo;
   MyFontProcessor myFontProcessor;
   JString COPYRIGHT;
   BasicColor basicColor;
   int color;
   int anchor;
   int COPYRIGHT_Y;
   int beginWidth;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_OwnershipPaintable()
   {
      BasicColorFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.COPYRIGHT = JR_lit("AllBinary Copyright (c) 2011");
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
    this.color = this.basicColor.intValue();
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   OwnershipPaintable jinit_OwnershipPaintable_0()
   {
      jinit_Paintable_0();
      jfields_OwnershipPaintable();
      {
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.COPYRIGHT_Y = 2 * font.getHeight_0();
        this.beginWidth = (font.stringWidth_1_String(this.COPYRIGHT) >> 1);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
        this.color = basicColor.intValue();
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void paint(Graphics graphics)
   {
        int halfWidth;
        int height;
        this.myFontProcessor.process(graphics);
        graphics.setColor_1_int(this.color);
        halfWidth = this.displayInfo.getLastHalfWidth();
        height = this.displayInfo.getLastHeight();
        graphics.drawString_4_Stringintintint(this.COPYRIGHT, halfWidth - this.beginWidth, height - this.COPYRIGHT_Y, this.anchor);
   }
};


void OwnershipPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

OwnershipPaintable OwnershipPaintable_getInstance()
{
        return (OwnershipPaintable { }).jinit_OwnershipPaintable_0();
}


