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
// package org.allbinary.game.ag.layer.hud.basic.time
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicHud"
import "BasicColor"
import "HudTimer"
import "PrimitiveLongSingleton"
import "Font"
import "MyFontProcessor"
import "Graphics"

public class TimeHudWidget : BasicHud
{
public:
   JString TIME_STRING;
   uint16 * TIME_CHAR_ARRAY;
   int offset;
   uint16 * string;
   int totalDigits;
   HudTimer timer;

   void jfields_TimeHudWidget()
   {
      PrimitiveLongSingleton jtemp1;
    this.TIME_STRING = JR_lit("Time ");
    this.TIME_CHAR_ARRAY = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 5, ((uint16) 'T'), ((uint16) 'i'), ((uint16) 'm'), ((uint16) 'e'), ((uint16) ' ')));
    jtemp1 = PrimitiveLongSingleton_getInstance();
    this.string = jtemp1.ZERO;
    this.totalDigits = 1;
   }
   TimeHudWidget jinit_TimeHudWidget_5(int location, int direction, int bufferZone, BasicColor basicColor, HudTimer timer)
   {
      {
        jinit_BasicHud_4(location, direction, bufferZone, basicColor);
        jfields_TimeHudWidget();
        this.timer = timer;
        this.set_();
        this.updateMaxHeight = 14;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.updateMaxWidth = font.getSize_0() * 5;
        this.offset = font.stringWidth_1_String(this.TIME_STRING) + MyFontProcessor_defaultStringWidth(font, 3);
        BasicHud::updateMeasurement(graphics);
   }
   virtual void update()
   {
        this.timer.update();
        this.set_();
   }
   void set_()
   {
        this.string = (void *)(this.timer.getTimeChars());
        this.totalDigits = this.timer.getCurrentTotalDigits();
   }
   virtual HudTimer getTimer()
   {
        return this.timer;
   }
   virtual void paint(Graphics graphics)
   {
        BasicHud::paintDX(graphics, (void *)(this.TIME_CHAR_ARRAY), 0, JR_len(this.TIME_CHAR_ARRAY), (void *)(this.string), 0, this.totalDigits, this.offset);
   }
};


void TimeHudWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TimeHudWidget TimeHudWidget_getInstance4(int location, int direction, BasicColor basicColor, HudTimer timer)
{
        return (TimeHudWidget { }).jinit_TimeHudWidget_5(location, direction, 2, basicColor, timer);
}


