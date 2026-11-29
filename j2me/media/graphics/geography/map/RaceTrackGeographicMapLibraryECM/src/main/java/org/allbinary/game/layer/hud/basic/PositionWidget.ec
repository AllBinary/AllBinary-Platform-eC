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
import "Graphics"
import "StringMaker"

//super.paint(graphics, positionString, currentPostString, offset2, offset);
public class PositionWidget : BasicHud
{
public:
   int position;
   JString positionString;

   void jfields_PositionWidget()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.positionString = jtemp1.EMPTY_STRING;
   }
   PositionWidget jinit_PositionWidget_4(int position, int location, int direction, BasicColor basicColor)
   {
      {
        jinit_BasicHud_4(location, direction, 2, basicColor);
        jfields_PositionWidget();
        this.updateMaxHeight = 10;
        this.updateMaxWidth = 40;
      }
      return this;
   }
   virtual int get_()
   {
        return this.position;
   }
   virtual void set_(int position)
   {
        this.position = position;
        this.positionString = PositionWidget_toString1(this.get_());
   }
   virtual void paint(Graphics graphics)
   {
        BasicHud::paintString(graphics, this.positionString);
   }
};


void PositionWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString PositionWidget_toString1(int position)
{
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_ofInt(position));
        if (position == 1) {
            stringBuffer.append(JR_lit("st"));
        } else if (position == 2) {
            stringBuffer.append(JR_lit("nd"));
        } else if (position == 3) {
            stringBuffer.append(JR_lit("rd"));
        } else {
            stringBuffer.append(JR_lit("th"));
        }
        return stringBuffer.toString();
}


