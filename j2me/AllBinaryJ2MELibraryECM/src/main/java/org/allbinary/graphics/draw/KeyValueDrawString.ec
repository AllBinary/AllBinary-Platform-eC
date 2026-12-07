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
import "StringUtil"
import "Graphics"

public class KeyValueDrawString : JObject
{
public:
   MyFontProcessor myFontProcessor;
   JString LABEL;
   int labelX;
   int valueX;
   JString value;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || JObject::jimplements(jname);
   }

   void jfields_KeyValueDrawString()
   {
      StringUtil jtemp1;
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    jtemp1 = StringUtil_getInstance();
    this.value = jtemp1.EMPTY_STRING;
   }
   KeyValueDrawString jinit_KeyValueDrawString_2(JString label, int x)
   {
      jinit_JObject_0();
      jfields_KeyValueDrawString();
      {
        this.LABEL = label;
        this.labelX = x;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      JObject jtemp2;
        int labelWidth;
        jtemp2 = graphics.getFont();
        labelWidth = ((int (*)(void *, void *))JR_method(jtemp2, "stringWidth"))(jtemp2, this.LABEL) - this.LABEL.length();
        this.valueX = labelWidth + this.labelX;
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics, int y)
   {
        this.myFontProcessor.process(graphics);
        graphics.drawString(this.LABEL, this.labelX, y, 0);
        graphics.drawString(this.value, this.valueX, y, 0);
   }
   virtual void update(JString value)
   {
        this.value = value;
   }
};


void KeyValueDrawString_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


