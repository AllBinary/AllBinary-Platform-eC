// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "StringUtil"
import "BasicColorFactory"
import "BasicColor"
import "Screen"
import "Graphics"

public class ABCustomItem : JObject
{
public:
   ABCustomItem jinit_ABCustomItem_3(JString label, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void setOwner(Screen owner)
   {
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
   }
   virtual void paintUnselected(Graphics graphics, int x, int y)
   {
   }
   virtual bool isFocusable()
   {
        return false;
   }
   virtual JString getLabel()
   {
      StringUtil jtemp6;
        jtemp6 = StringUtil_getInstance();
        return jtemp6.EMPTY_STRING;
   }
   virtual void setLabel(JString label)
   {
   }
   virtual int getHeight()
   {
        return 0;
   }
   virtual void setHeight(int height)
   {
   }
   virtual float getValue()
   {
        return 0.0f;
   }
   virtual void setValue(float value)
   {
   }
   virtual int getMinimumWidth()
   {
        return 0;
   }
   virtual int getMinimumHeight()
   {
        return 0;
   }
   virtual void preMeasurement(Graphics graphics)
   {
   }
};

JObject ABCustomItem_NULL_CUSTOM_ITEM;

void ABCustomItem_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   ABCustomItem_NULL_CUSTOM_ITEM = jtemp1.NULL_OBJECT;
}

ABCustomItem ABCustomItem_getNullInstance()
{
      NullUtil jtemp2;
      StringUtil jtemp3;
      BasicColorFactory jtemp4;
      BasicColorFactory jtemp5;
        jtemp2 = NullUtil_getInstance();
        if ((ABCustomItem_jclinit(), ABCustomItem_NULL_CUSTOM_ITEM) == jtemp2.NULL_OBJECT) {
            jtemp3 = StringUtil_getInstance();
            jtemp4 = BasicColorFactory_getInstance();
            jtemp5 = BasicColorFactory_getInstance();
            ABCustomItem_NULL_CUSTOM_ITEM = (ABCustomItem { }).jinit_ABCustomItem_3(jtemp3.EMPTY_STRING, jtemp4.BLACK, jtemp5.WHITE);
        }
        return ((ABCustomItem)((ABCustomItem_jclinit(), ABCustomItem_NULL_CUSTOM_ITEM)));
}


