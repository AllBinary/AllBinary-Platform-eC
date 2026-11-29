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
import "StringUtil"
import "BasicColor"
import "StringMaker"
import "LapInfo"
import "Graphics"

public class LapWidget : BasicHud
{
public:
   JString LAP_STR;
   JString OF_STR;
   JString string;

   void jfields_LapWidget()
   {
      StringUtil jtemp1;
    this.LAP_STR = JR_lit("Lap ");
    this.OF_STR = JR_lit(" of ");
    jtemp1 = StringUtil_getInstance();
    this.string = jtemp1.EMPTY_STRING;
   }
   LapWidget jinit_LapWidget_3(int location, int direction, BasicColor basicColor)
   {
      {
        jinit_BasicHud_4(location, direction, 2, basicColor);
        jfields_LapWidget();
        this.updateMaxHeight = 15;
        this.updateMaxWidth = 40;
      }
      return this;
   }
   virtual void update(LapInfo lapInfo)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.LAP_STR);
        stringBuffer.appendint(lapInfo.getCurrentLap());
        stringBuffer.append(this.OF_STR);
        stringBuffer.appendint(lapInfo.getTotalLaps());
        this.string = stringBuffer.toString();
   }
   virtual void paint(Graphics graphics)
   {
        BasicHud::paintString(graphics, this.string);
   }
};


void LapWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


