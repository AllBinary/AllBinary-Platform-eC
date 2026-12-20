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
// package org.allbinary.graphics.draw
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UpdateMyFontInterface"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "CharArrayFactory"
import "Graphics"

public class KeyValueDrawCharArray : JObject
{
public:
   MyFontProcessor myFontProcessor;
   JString LABEL;
   int labelX;
   int valueX;
   uint16 * value;
   int len;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || JObject::jimplements(jname);
   }

   void jfields_KeyValueDrawCharArray()
   {
      CharArrayFactory jtemp1;
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    jtemp1 = CharArrayFactory_getInstance();
    this.value = (void *)(jtemp1.getZeroCharArray());
   }
   KeyValueDrawCharArray jinit_KeyValueDrawCharArray_2(JString label, int x)
   {
      jinit_JObject_0();
      jfields_KeyValueDrawCharArray();
      {
        this.LABEL = label;
        this.labelX = x;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      Font jtemp2;
        int labelWidth;
        jtemp2 = graphics.getFont_0();
        labelWidth = jtemp2.stringWidth_1_String(this.LABEL) - this.LABEL.length();
        this.valueX = labelWidth + this.labelX;
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics, int y)
   {
        this.myFontProcessor.process(graphics);
        graphics.drawString_4_Stringintintint(this.LABEL, this.labelX, y, 0);
        graphics.drawChars_6_charAintintintintint((void *)(this.value), 0, this.len, this.valueX, y, 0);
   }
   virtual void update(uint16 * value, int len)
   {
        this.value = value;
        this.len = len;
   }
};


void KeyValueDrawCharArray_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


