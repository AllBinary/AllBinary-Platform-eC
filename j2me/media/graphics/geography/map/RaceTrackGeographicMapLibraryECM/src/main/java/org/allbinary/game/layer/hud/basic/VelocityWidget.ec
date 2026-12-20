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
// package org.allbinary.game.layer.hud.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicHud"
import "PrimitiveLongSingleton"
import "PrimitiveLongUtil"
import "BasicColor"
import "Font"
import "MathUtil"
import "MyFontProcessor"
import "Graphics"
import "OpenGLFeatureUtil"

public class VelocityWidget : BasicHud
{
public:
   uint16 * KILOMETERS_PER_HOUR_STR;
   int totalChars;
   int velocity;
   int maxVelocity;
   uint16 * string;
   int totalDigits;
   int powerOfTenVelocity;
   PrimitiveLongUtil primitiveLongUtil;
   int offset;
   int offset2;

   void jfields_VelocityWidget()
   {
      PrimitiveLongSingleton jtemp1;
    this.KILOMETERS_PER_HOUR_STR = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 5, ((uint16) ' '), ((uint16) 'k'), ((uint16) 'm'), ((uint16) '/'), ((uint16) 'h')));
    this.totalChars = JR_len(this.KILOMETERS_PER_HOUR_STR);
    jtemp1 = PrimitiveLongSingleton_getInstance();
    this.string = jtemp1.ZERO;
    this.totalDigits = 1;
    this.offset = 0;
    this.offset2 = 0;
   }
   VelocityWidget jinit_VelocityWidget_4(int powerOfTenVelocity, int location, int direction, BasicColor basicColor)
   {
      {
        jinit_BasicHud_4(location, direction, 2, basicColor);
        jfields_VelocityWidget();
        this.powerOfTenVelocity = powerOfTenVelocity;
        this.maxVelocity = powerOfTenVelocity;
        this.velocity = 0;
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(powerOfTenVelocity);
        this.updateMaxHeight = 14;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      MathUtil jtemp2;
        Font font;
        font = graphics.getFont_0();
        jtemp2 = MathUtil_getInstance();
        this.updateMaxWidth = font.getSize_0() * (5 + jtemp2.getTotalDigits(this.powerOfTenVelocity) + 1);
        BasicHud::updateMeasurement(graphics);
        this.offset = MyFontProcessor_defaultStringWidth(font, this.primitiveLongUtil.getMaxDigits()) + MyFontProcessor_defaultStringWidth(font, 2);
        this.offset2 = this.offset - MyFontProcessor_defaultStringWidth(font, this.totalDigits) - MyFontProcessor_defaultStringWidth(font, 2);
   }
   virtual int get_()
   {
        return this.velocity;
   }
   virtual void add(int value)
   {
        this.set_(this.velocity + value);
   }
   virtual void set_(int value)
   {
      OpenGLFeatureUtil jtemp3;
        int lastVelocity;
        lastVelocity = this.velocity;
        this.velocity = value;
        if (this.velocity > this.maxVelocity) {
            this.velocity = 0;
        }
        if (lastVelocity != this.velocity) {
            this.string = (void *)(this.primitiveLongUtil.getCharArray(this.velocity * 18));
            jtemp3 = OpenGLFeatureUtil_getInstance();
            if (jtemp3.isAnyThreed()) {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits() + 1;
            } else {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
            }
            this.myFontProcessor = this.updateMyFontProcessor;
        }
   }
   virtual void reduce(int value)
   {
        this.set_(this.velocity - value);
   }
   virtual void paint(Graphics graphics)
   {
        BasicHud::paintDXY(graphics, (void *)(this.string), 0, this.totalDigits, (void *)(this.KILOMETERS_PER_HOUR_STR), 0, this.totalChars, this.offset2, this.offset);
   }
};


void VelocityWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


