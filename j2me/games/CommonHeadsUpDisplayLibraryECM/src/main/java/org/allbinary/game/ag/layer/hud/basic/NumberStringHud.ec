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
// package org.allbinary.game.ag.layer.hud.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicHud"
import "PaintableInterface"
import "PrimitiveLongUtil"
import "PrimitiveLongSingleton"
import "BasicHudFactory"
import "BasicColor"
import "Font"
import "MyFontProcessor"
import "Graphics"

public class NumberStringHud : BasicHud
{
public:
   PrimitiveLongUtil primitiveLongUtil;
   JString prependString;
   uint16 * PREPEND_STRING;
   int value;
   int max;
   int offset;
   uint16 * valueString;
   int valueTotalDigits;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaintableInterface") || BasicHud::jimplements(jname);
   }
   NumberStringHud jinit_NumberStringHud_6(JString prependString, int max, int location, int direction, int bufferZone, BasicColor basicColor)
   {
      PrimitiveLongSingleton jtemp1;
      BasicHudFactory jtemp2;
      {
        jinit_BasicHud_4(location, direction, bufferZone, basicColor);
        this.prependString = prependString;
        this.PREPEND_STRING = (void *)(prependString.toCharArray());
        jtemp1 = PrimitiveLongSingleton_getInstance();
        this.valueString = jtemp1.NUMBER_CHAR_ARRAYS[JR_index((void *)(jtemp1.NUMBER_CHAR_ARRAYS), 0)];
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(max + 1);
        this.max = max;
        this.value = 0;
        if (direction == 0) {
            jtemp2 = BasicHudFactory_getInstance();
            JR_throw((RuntimeException { }).jinit_RuntimeException_1(jtemp2.DIRECTION_EXCEPTION));
        }
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.offset = font.stringWidth_1_String(this.prependString) + MyFontProcessor_defaultCharWidth(font);
        BasicHud::updateMeasurement(graphics);
   }
   virtual int get_()
   {
        return this.value;
   }
   virtual void add(int value)
   {
        this.set_(this.value + value);
   }
   virtual void set_(int value)
   {
        this.value = value;
        if (this.value > this.max) {
            this.value = 0;
        }
        this.valueString = (void *)(this.primitiveLongUtil.getCharArray(this.value));
        this.valueTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
   }
   virtual void reduce(int value)
   {
        this.set_(this.value - value);
   }
   virtual void paint(Graphics graphics)
   {
        BasicHud::paintDX(graphics, (void *)(this.PREPEND_STRING), 0, JR_len(this.PREPEND_STRING), (void *)(this.valueString), 0, this.valueTotalDigits, this.offset);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        uint16 * charArray;
        int len;
        uint16 * charArray2;
        int len2;
        this.myFontProcessor.process(graphics);
        charArray = this.PREPEND_STRING;
        len = JR_len(this.PREPEND_STRING);
        charArray2 = this.valueString;
        len2 = this.valueTotalDigits;
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        graphics.drawChars_6_charAintintintintint((void *)(charArray), 0, len, x, y, 0);
        graphics.drawChars_6_charAintintintintint((void *)(charArray2), 0, len2, x - this.offset, y, 0);
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};


void NumberStringHud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


