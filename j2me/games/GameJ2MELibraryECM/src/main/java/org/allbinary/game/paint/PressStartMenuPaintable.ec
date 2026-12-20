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
import "StringUtil"
import "TimeDelayHelper"
import "TouchScreenFactory"
import "AppletUtil"
import "Anchor"
import "Font"
import "Graphics"

public class PressStartMenuPaintable : Paintable
{
public:
   DisplayInfoSingleton displayInfo;
   JString PRESS_START;
   JString KEY_START;
   JString MENU_START;
   MyFontProcessor myFontProcessor;
   JString startString;
   TimeDelayHelper timeDelayHelper;
   bool flash;
   int anchor;
   int beginWidth;
   int line;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_PressStartMenuPaintable()
   {
      StringUtil jtemp1;
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.PRESS_START = JR_lit("Press Screen To Start");
    this.KEY_START = JR_lit("Press or Click F2 To Begin");
    this.MENU_START = JR_lit("Press Start From The Menu To Begin");
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    jtemp1 = StringUtil_getInstance();
    this.startString = jtemp1.EMPTY_STRING;
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1100);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   PressStartMenuPaintable jinit_PressStartMenuPaintable_0()
   {
      TouchScreenFactory jtemp2;
      jinit_Paintable_0();
      jfields_PressStartMenuPaintable();
      {
        jtemp2 = TouchScreenFactory_getInstance();
        if (jtemp2.isTouch()) {
            this.startString = this.PRESS_START;
        } else if (AppletUtil_isAppletLoader(this)) {
            this.startString = this.KEY_START;
        } else {
            this.startString = this.MENU_START;
        }
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      Font jtemp3;
        Font font;
        font = graphics.getFont_0();
        jtemp3 = graphics.getFont_0();
        this.beginWidth = (jtemp3.stringWidth_1_String(this.startString) >> 1);
        this.line = (4 * MyFontProcessor_defaultCharWidth(font)) + (font.getHeight_0() >> 1);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics)
   {
        if (this.timeDelayHelper.isTimeTNT()) {
            if (this.isFlash()) {
                this.setFlash(false);
            } else {
                this.setFlash(true);
            }
        }
        if (this.isFlash()) {
            this.myFontProcessor.process(graphics);
            graphics.drawString_4_Stringintintint(this.startString, this.displayInfo.getLastHalfWidth() - this.beginWidth, this.displayInfo.getLastHeight() - this.line, this.anchor);
        }
   }
   void setFlash(bool flash)
   {
        this.flash = flash;
   }
   bool isFlash()
   {
        return this.flash;
   }
};


void PressStartMenuPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


