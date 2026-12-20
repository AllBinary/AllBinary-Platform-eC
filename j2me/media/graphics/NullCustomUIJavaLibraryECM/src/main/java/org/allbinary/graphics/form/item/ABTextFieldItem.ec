// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABTextItem"
import "Font"
import "Canvas"
import "Visitor"
import "BasicColor"
import "StringUtil"

public class ABTextFieldItem : ABTextItem
{
public:
   Font font;
   ABTextFieldItem jinit_ABTextFieldItem_10(Canvas canvas, Visitor visitor, JString label, JString value, int maxSize, int layout, JString altText, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABTextItem_5(label, layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.font = font;
      }
      return this;
   }
   virtual JString getLabel()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual void setLabel(JString label)
   {
   }
   virtual JString getString()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual void setString(JString string)
   {
   }
   virtual void setFocus(bool state)
   {
   }
   virtual int getFontHeight()
   {
        return this.font.getHeight_0();
   }
   virtual void setBackgroundBasicColorP(BasicColor basicColor)
   {
   }
   virtual void setForegroundBasicColorP(BasicColor basicColor)
   {
   }
};


void ABTextFieldItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


