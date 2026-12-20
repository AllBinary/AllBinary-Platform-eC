/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SelectionHudPaintable"
import "BasicArrayListD"
import "BasicArrayList"
import "NullUtil"
import "StringUtil"
import "BasicColorFactory"
import "Font"
import "Graphics"
import "RTSLayer"
import "CommonSeps"
import "StringMaker"

public class MultiSelectPaintable : SelectionHudPaintable
{
public:
   BasicArrayList rootNameList;
   uint16 * totalCharArray;
   JString rootNamesString;
   JString TOTAL;
   int backgroundColor;
   int totalWidth;
   int textLine2Y;

   void jfields_MultiSelectPaintable()
   {
      NullUtil jtemp1;
      StringUtil jtemp2;
      BasicColorFactory jtemp3;
    this.rootNameList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    jtemp1 = NullUtil_getInstance();
    this.totalCharArray = jtemp1.NULL_CHAR_ARRAY;
    jtemp2 = StringUtil_getInstance();
    this.rootNamesString = jtemp2.EMPTY_STRING;
    this.TOTAL = JR_lit("Total Selected: ");
    jtemp3 = BasicColorFactory_getInstance();
    this.backgroundColor = jtemp3.GREY.intValue();
   }
   MultiSelectPaintable jinit_MultiSelectPaintable_0()
   {
      jinit_SelectionHudPaintable_0();
      jfields_MultiSelectPaintable();
      {
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        SelectionHudPaintable::updateMeasurement(graphics);
        font = graphics.getFont_0();
        this.totalWidth = font.stringWidth_1_String(this.TOTAL);
        this.textLine2Y = (this.y + font.getHeight_0());
   }
   virtual void update_1(BasicArrayList list)
   {
      PrimitiveLongUtil jtemp4;
      CommonSeps jtemp5;
        int size;
        JString COMMA_SEP;
        StringMaker stringBuffer;
        this.clear();
        size = list.size();
        jtemp4 = this.getPrimitiveLongUtil();
        this.totalCharArray = (void *)(jtemp4.getCharArray(size));
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer;
            rtsLayer = ((RTSLayer)(list.get_(index)));
            if (!this.rootNameList.contains(rtsLayer.getRootName())) {
                this.rootNameList.add(rtsLayer.getRootName());
            }
        } }
        jtemp5 = CommonSeps_getInstance();
        COMMA_SEP = jtemp5.COMMA_SEP;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = this.rootNameList.size() - 1; index >= 0; index--) {
            JString rootName;
            rootName = ((JString)(this.rootNameList.get_(index)));
            stringBuffer.append(rootName);
            if (index != 0) {
                stringBuffer.append(COMMA_SEP);
            }
        } }
        this.rootNamesString = stringBuffer.toString();
   }
   void clear()
   {
        this.rootNameList.clear();
   }
   virtual void paint(Graphics graphics)
   {
      PrimitiveLongUtil jtemp6;
        graphics.setColor_1_int(this.backgroundColor);
        graphics.drawRect_4_intintintint(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor_1_int(this.getColor());
        graphics.drawString_4_Stringintintint(this.TOTAL, this.textX, this.y, 0);
        jtemp6 = this.getPrimitiveLongUtil();
        graphics.drawChars_6_charAintintintintint((void *)(this.totalCharArray), 0, jtemp6.getCurrentTotalDigits(), this.textX + this.totalWidth, this.y, 0);
        graphics.drawString_4_Stringintintint(this.rootNamesString, this.textX, this.textLine2Y, 0);
   }
};


void MultiSelectPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


