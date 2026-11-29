// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryCustomCustomItem"
import "ABCustomItemInterface"
import "BasicColor"
import "Graphics"
import "ABStringComponent"

public class ABTextItem : AllBinaryCustomCustomItem
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ABCustomItemInterface") || !strcmp(jname, "CustomItemInterface") || AllBinaryCustomCustomItem::jimplements(jname);
   }
   ABTextItem jinit_ABTextItem_5(JString label, int layout, JString altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_AllBinaryCustomCustomItem_3(label, backgroundBasicColor, foregroundBasicColor);
      }
      return this;
   }
   virtual void keyPressed(int keyCode)
   {
   }
   virtual void paintUnselected(Graphics graphics, int x, int y)
   {
   }
   virtual ABStringComponent getLabelStringComponent()
   {
        return (ABStringComponent_jclinit(), ABStringComponent_NULL_STRING_COMPONENT);
   }
   virtual int getMinimumWidth()
   {
        return AllBinaryCustomCustomItem::getMinimumWidth();
   }
   virtual int getMinimumHeight()
   {
        return AllBinaryCustomCustomItem::getMinimumHeight();
   }
   virtual JString getLabel()
   {
        return AllBinaryCustomCustomItem::getLabel();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        AllBinaryCustomCustomItem::paintXY(graphics, x, y);
   }
};


void ABTextItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


