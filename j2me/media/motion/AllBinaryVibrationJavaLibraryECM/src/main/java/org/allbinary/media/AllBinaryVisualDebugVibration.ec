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
// package org.allbinary.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryVibrationME"
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "TimeDelayHelper"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Anchor"
import "Font"
import "Graphics"

public class AllBinaryVisualDebugVibration : AllBinaryVibrationME
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   TimeDelayHelper timeDelayHelper;
   JString VIBRATING;
   MyFontProcessor myFontProcessor;
   int anchor;
   int width;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || AllBinaryVibrationME::jimplements(jname);
   }

   void jfields_AllBinaryVisualDebugVibration()
   {
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1((Integer_jclinit(), Integer_MAX_VALUE));
    this.VIBRATING = JR_lit("Vibrating");
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }

   AllBinaryVisualDebugVibration jinit_AllBinaryVisualDebugVibration_0()
   {
      jinit_AllBinaryVibrationME_0();
      jfields_AllBinaryVisualDebugVibration();
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont();
        this.width = font.stringWidth(this.VIBRATING);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void vibrate(int duration, int type, int volume)
   {
        this.timeDelayHelper.delay = duration;
   }
   virtual void paint(Graphics graphics)
   {
        if (this.timeDelayHelper.isTimeTNT()) {
            this.timeDelayHelper.delay = (Integer_jclinit(), Integer_MAX_VALUE);
            this.myFontProcessor.process(graphics);
            graphics.drawString(this.VIBRATING, this.displayInfoSingleton.getLastHalfWidth() - (this.width >> 1), 0, this.anchor);
        }
   }
};


void AllBinaryVisualDebugVibration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


