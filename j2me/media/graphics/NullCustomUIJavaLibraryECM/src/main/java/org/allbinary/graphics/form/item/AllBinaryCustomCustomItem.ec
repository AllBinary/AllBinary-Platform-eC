// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABCustomItem"
import "UpdateMyFontInterface"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "BasicColor"
import "Graphics"

public class AllBinaryCustomCustomItem : ABCustomItem
{
public:
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || ABCustomItem::jimplements(jname);
   }

   void jfields_AllBinaryCustomCustomItem()
   {
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
   }
   AllBinaryCustomCustomItem jinit_AllBinaryCustomCustomItem_3(JString label, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABCustomItem_3(label, backgroundBasicColor, foregroundBasicColor);
        jfields_AllBinaryCustomCustomItem();
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
   }
};


void AllBinaryCustomCustomItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


