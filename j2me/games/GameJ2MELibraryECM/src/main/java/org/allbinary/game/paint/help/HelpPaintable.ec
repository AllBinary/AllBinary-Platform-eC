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
// package org.allbinary.game.paint.help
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
import "Anchor"
import "StringUtil"
import "BasicColor"
import "NullUtil"
import "Font"
import "Graphics"

public class HelpPaintable : Paintable
{
public:
   DisplayInfoSingleton displayInfo;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   int anchor;
   JString title;
   JString * inputInfo;
   BasicColor basicColor;
   int titleBeginWidth;
   int * beginWidthArray;
   int charHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_HelpPaintable()
   {
      StringUtil jtemp1;
      NullUtil jtemp2;
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    jtemp1 = StringUtil_getInstance();
    this.inputInfo = (void *)(jtemp1.getArrayInstance());
    jtemp2 = NullUtil_getInstance();
    this.beginWidthArray = jtemp2.NULL_INT_ARRAY;
   }
   HelpPaintable jinit_HelpPaintable_3(JString title, BasicColor backgroundBasicColor, BasicColor basicColor)
   {
      jinit_Paintable_0();
      jfields_HelpPaintable();
      {
        this.title = title;
        this.basicColor = basicColor;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        int size;
        font = graphics.getFont_0();
        this.titleBeginWidth = (font.stringWidth_1_String(this.title) >> 1);
        this.charHeight = font.getHeight_0();
        size = JR_len(this.inputInfo);
        { int index; for (index = 0; index < size; index++) {
            this.beginWidthArray[JR_index((void *)(this.beginWidthArray), index)] = (font.stringWidth_1_String(this.inputInfo[JR_index((void *)(this.inputInfo), index)]) >> 1);
        } }
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void setInputInfoP(JString * inputInfo)
   {
        this.inputInfo = inputInfo;
        this.beginWidthArray = ((int *) JR_newArray(sizeof(int), JR_len(this.inputInfo)));
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void paint(Graphics graphics)
   {
        int halfWidth;
        int size;
        this.myFontProcessor.process(graphics);
        halfWidth = this.displayInfo.getLastHalfWidth();
        graphics.setColor_1_int(this.basicColor.intValue());
        graphics.drawString_4_Stringintintint(this.title, halfWidth - this.titleBeginWidth, this.charHeight, this.anchor);
        size = JR_len(this.inputInfo);
        { int index; for (index = 0; index < size; index++) {
            graphics.drawString_4_Stringintintint(this.inputInfo[JR_index((void *)(this.inputInfo), index)], halfWidth - this.beginWidthArray[JR_index((void *)(this.beginWidthArray), index)], (index + 3) * this.charHeight, this.anchor);
        } }
   }
};


void HelpPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


